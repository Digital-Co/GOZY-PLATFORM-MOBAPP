import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';

/// Result of a user action (deposit, replacement, profile, submission).
class KycActionResult {
  const KycActionResult.ok({this.document}) : failure = null, formErrors = null, profileErrors = const {};
  const KycActionResult.failed(this.failure) : document = null, formErrors = null, profileErrors = const {};
  const KycActionResult.invalidForm(this.formErrors) : document = null, failure = null, profileErrors = const {};
  const KycActionResult.invalidProfile(this.profileErrors) : document = null, failure = null, formErrors = null;

  final KycDocumentInfo? document;
  final KycFailure? failure;
  final KycFormErrors? formErrors;
  final Map<String, String> profileErrors;

  bool get ok => failure == null && formErrors == null && profileErrors.isEmpty;
}

/// The steps of the KYC screens, without any widget: check the form, send the
/// file to `POST /documents`, then call `submitDocument` or `replaceDocument`
/// with the name the server generated. It decides no status and no block.
class KycWorkflow {
  KycWorkflow({
    required this.service,
    required this.files,
    this.listId,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final KycService service;
  final KycFileGateway files;

  /// Set for the documents of a vehicle.
  final int? listId;
  final DateTime Function() _clock;

  /// Sends one document (first deposit, or replacement when the slot has a document).
  Future<KycActionResult> saveDocument({
    required KycRequirementInfo item,
    required KycPickedFile? file,
    String? expiresAt,
    String? customLabel,
    String? documentNumber,
    String? birthDate,
  }) async {
    final replacing = kycIsReplacement(item);
    final isLicence = item.typeCode == kycLicenceTypeCode;
    final isIdentity = item.typeCode == kycIdentityTypeCode;
    // A replacement starts from the date already on file (the holder does not change); the server rechecks it.
    final birth = (birthDate ?? '').trim().isNotEmpty ? birthDate!.trim() : (isIdentity ? item.document?.birthDate : null);
    final errors = validateKycDocumentForm(
      typeCode: item.typeCode,
      expiryMode: item.expiryMode,
      fileName: file?.name,
      fileBytes: file?.bytes,
      expiresAt: expiresAt,
      customLabel: customLabel,
      today: _clock(),
      askLabel: !replacing,
      documentNumber: documentNumber,
      birthDate: birth,
    );
    if (!errors.isValid || file == null) return KycActionResult.invalidForm(errors);

    final upload = await files.upload(path: file.path, name: file.name);
    if (!upload.isOk) return KycActionResult.failed(upload.failure ?? const KycFailure('kyc_error_upload'));

    // A date that does not apply (expiry mode none) is never sent.
    final date = item.expiryMode == 'none' || (expiresAt ?? '').trim().isEmpty ? null : expiresAt!.trim();
    final number = isLicence ? kycCleanLicenceNumber(documentNumber ?? '') : null;
    final birthDay = isIdentity ? birth : null;
    final KycCall<KycDocumentInfo> call;
    if (replacing) {
      call = await service.replaceDocument(
        documentId: item.document!.id!,
        fileName: upload.fileName!,
        expiresAt: date,
        documentNumber: number,
        birthDate: birthDay,
      );
    } else {
      final label = (customLabel ?? '').trim();
      call = await service.submitDocument(
        typeCode: item.typeCode,
        fileName: upload.fileName!,
        listId: listId,
        expiresAt: date,
        customLabel: label.isEmpty ? null : label,
        documentNumber: number,
        birthDate: birthDay,
      );
    }
    if (!call.isOk) return KycActionResult.failed(KycFailure.fromCall(call));
    return KycActionResult.ok(document: call.data);
  }

  /// Identity document already on file without a date of birth (`needsBirthDate`): only the date is sent.
  Future<KycActionResult> saveBirthDate(String? birthDate) async {
    final problem = validateKycBirthDate(birthDate, today: _clock());
    if (problem != null) return KycActionResult.invalidForm(KycFormErrors(birthDate: problem));
    final call = await service.saveBirthDate(birthDate!.trim());
    if (!call.isOk) return KycActionResult.failed(KycFailure.fromCall(call));
    return KycActionResult.ok(document: call.data);
  }

  /// Licence already on file without its number (`needsNumber`): only the number is sent.
  Future<KycActionResult> saveLicenseNumber(String? documentNumber) async {
    final problem = validateKycLicenceNumber(documentNumber);
    if (problem != null) return KycActionResult.invalidForm(KycFormErrors(number: problem));
    final call = await service.saveLicenseNumber(kycCleanLicenceNumber(documentNumber!));
    if (!call.isOk) return KycActionResult.failed(KycFailure.fromCall(call));
    return KycActionResult.ok(document: call.data);
  }

  /// Saves the owner profile (type of account, company, representative).
  Future<KycActionResult> saveProfile(KycProfileDraft draft, {bool? certified}) async {
    final errors = validateKycProfileDraft(draft);
    if (errors.isNotEmpty) return KycActionResult.invalidProfile(errors);
    final call = await service.saveProfile(draft, certified: certified);
    if (!call.isOk) return KycActionResult.failed(KycFailure.fromCall(call));
    return const KycActionResult.ok();
  }

  /// "Submit my account": certification required, profile saved, then the
  /// completeness check of the server (`submitKyc`).
  Future<KycActionResult> submitOwner(KycProfileDraft draft, {required bool certified}) async {
    if (!certified) return const KycActionResult.invalidProfile({'certified': 'kyc_error_certify'});
    final saved = await saveProfile(draft, certified: true);
    if (!saved.ok) return saved;
    final audience = draft.isCompany ? 'owner_company' : 'owner_individual';
    final call = await service.submitKyc(audience);
    if (!call.isOk) return KycActionResult.failed(KycFailure.fromCall(call));
    return const KycActionResult.ok();
  }
}

/// The default workflow of a screen, wired to the real services.
KycWorkflow defaultKycWorkflow(KycService service, {int? listId, String? Function()? accessToken}) {
  return KycWorkflow(
    service: service,
    files: HttpKycFiles(accessToken: accessToken ?? () => null),
    listId: listId,
  );
}
