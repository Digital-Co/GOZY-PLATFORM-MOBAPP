import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/owner_reporting/owner_reporting_logic.dart' show formatApiDay, parseApiDay;

/// Presentation and input checks of the KYC feature.
///
/// Nothing here decides a status or a block: statuses, the KYC state, the
/// requirements and the days left are shown as the server sent them. The checks
/// below only spare a round trip (the server stays the judge).

enum KycTone { success, warning, danger, info, neutral }

// ---------------------------------------------------------------- statuses

class KycBadgeInfo {
  const KycBadgeInfo(this.labelKey, this.tone, [this.params = const {}]);
  final String labelKey;
  final KycTone tone;
  final Map<String, String> params;
}

/// Badge of a requirement from its server `displayStatus`. [daysLeft] is the one
/// sent with the document (shown as is). [vehicle] uses "Valid" like the Web
/// does for the vehicle badges. A missing or unknown status is flagged, never guessed.
KycBadgeInfo kycBadge(String? displayStatus, {int? daysLeft, bool vehicle = false}) {
  switch (displayStatus) {
    case 'approved':
      return KycBadgeInfo(vehicle ? 'kyc_badge_valid' : 'kyc_status_approved', KycTone.success);
    case 'submitted':
      return const KycBadgeInfo('kyc_status_submitted', KycTone.info);
    case 'rejected':
      return const KycBadgeInfo('kyc_status_rejected', KycTone.danger);
    case 'expired':
      return const KycBadgeInfo('kyc_status_expired', KycTone.danger);
    case 'expiring_soon':
      return kycExpiringBadge(daysLeft);
    case 'requested':
      return const KycBadgeInfo('kyc_status_requested', KycTone.warning);
    case 'to_complete':
      return const KycBadgeInfo('kyc_status_to_complete', KycTone.warning);
    case 'not_provided':
      return const KycBadgeInfo('kyc_status_not_provided', KycTone.neutral);
    case 'superseded':
      return const KycBadgeInfo('kyc_status_superseded', KycTone.neutral);
    default:
      return const KycBadgeInfo('kyc_status_unknown', KycTone.neutral);
  }
}

/// "Expires in N days" with the server value, "today" at 0, a generic text when
/// the server sent no number.
KycBadgeInfo kycExpiringBadge(int? daysLeft) {
  if (daysLeft == null || daysLeft < 0) return const KycBadgeInfo('kyc_status_expiring_soon', KycTone.warning);
  if (daysLeft == 0) return const KycBadgeInfo('kyc_expires_today', KycTone.warning);
  return KycBadgeInfo(daysLeft == 1 ? 'kyc_expires_in_one' : 'kyc_expires_in_other', KycTone.warning, {'days': '$daysLeft'});
}

class KycStateView {
  const KycStateView(this.titleKey, this.textKey, this.tone);
  final String titleKey;
  final String textKey;
  final KycTone tone;
}

/// "My KYC status": the title and the text of the server state.
KycStateView kycStateView(String? state) {
  switch (state) {
    case 'validated':
      return const KycStateView('kyc_status_approved', 'kyc_state_validated_text', KycTone.success);
    case 'pending':
      return const KycStateView('kyc_status_in_review', 'kyc_state_pending_text', KycTone.info);
    case 'rejected':
      return const KycStateView('kyc_status_rejected', 'kyc_state_rejected_text', KycTone.danger);
    case 'incomplete':
      return const KycStateView('kyc_status_to_complete', 'kyc_state_incomplete_text', KycTone.warning);
    default:
      return const KycStateView('kyc_status_unknown', 'kyc_state_unknown_text', KycTone.neutral);
  }
}

/// Translation key of the label of a document type (`doc_type_<code>` of the contract).
String kycTypeKey(String? typeCode) {
  switch (typeCode) {
    case 'national_id':
      return 'kyc_type_national_id';
    case 'driving_licence':
      return 'kyc_type_driving_licence';
    case 'proof_of_address':
      return 'kyc_type_proof_of_address';
    case 'company_registration':
      return 'kyc_type_company_registration';
    case 'legal_rep_id':
      return 'kyc_type_legal_rep_id';
    case 'vehicle_registration':
      return 'kyc_type_vehicle_registration';
    case 'vehicle_insurance':
      return 'kyc_type_vehicle_insurance';
    case 'vehicle_inspection':
      return 'kyc_type_vehicle_inspection';
    default:
      return 'kyc_type_other';
  }
}

/// Short description under the title of a document slot.
String kycTypeHintKey(String? typeCode) {
  switch (typeCode) {
    case 'national_id':
      return 'kyc_hint_national_id';
    case 'driving_licence':
      return 'kyc_hint_driving_licence';
    case 'proof_of_address':
      return 'kyc_hint_proof_of_address';
    case 'company_registration':
      return 'kyc_hint_company_registration';
    case 'legal_rep_id':
      return 'kyc_hint_legal_rep_id';
    case 'vehicle_registration':
      return 'kyc_hint_vehicle_registration';
    case 'vehicle_insurance':
      return 'kyc_hint_vehicle_insurance';
    case 'vehicle_inspection':
      return 'kyc_hint_vehicle_inspection';
    default:
      return 'kyc_hint_other';
  }
}

/// Title of a slot: the nature typed by the owner for an "other" document.
String? kycCustomTitle(KycRequirementInfo item) {
  if (item.typeCode != 'other') return null;
  final label = item.document?.customLabel?.trim();
  return (label == null || label.isEmpty) ? null : label;
}

/// Text key of a refusal reason (`doc_reject_<code>`); unknown codes read "other".
String kycRejectionKey(String? code) {
  switch (code) {
    case 'unreadable':
      return 'kyc_reject_unreadable';
    case 'expired':
      return 'kyc_reject_expired';
    case 'mismatch':
      return 'kyc_reject_mismatch';
    case 'incomplete':
      return 'kyc_reject_incomplete';
    case 'wrong_type':
      return 'kyc_reject_wrong_type';
    case 'suspicious':
      return 'kyc_reject_suspicious';
    default:
      return 'kyc_reject_other';
  }
}

// ---------------------------------------------------------------- expiry

enum KycNoticeKind { expiring, expired }

class KycExpiryNotice {
  const KycExpiryNotice({
    required this.typeCode,
    required this.kind,
    this.customLabel,
    this.daysLeft,
    this.expiresAt,
  });

  final String typeCode;
  final String? customLabel;
  final KycNoticeKind kind;

  /// As sent by the server.
  final int? daysLeft;
  final String? expiresAt;
}

/// Notice of one document from its server `effectiveStatus`, or null.
KycExpiryNotice? kycExpiryNotice(String typeCode, KycDocumentInfo? document) {
  if (document == null) return null;
  final kind = switch (document.effectiveStatus) {
    'expired' => KycNoticeKind.expired,
    'expiring_soon' => KycNoticeKind.expiring,
    _ => null,
  };
  if (kind == null) return null;
  return KycExpiryNotice(
    typeCode: typeCode,
    customLabel: document.customLabel,
    kind: kind,
    daysLeft: document.daysLeft,
    expiresAt: document.expiresAt,
  );
}

/// One notice per document expired or expiring soon. Information only: this
/// never blocks anything (phase 1).
List<KycExpiryNotice> kycExpiryNotices(List<KycRequirementInfo> requirements) => [
      for (final item in requirements)
        if (kycExpiryNotice(item.typeCode, item.document) case final notice?) notice,
    ];

/// Text key and parameters of a notice ("Expired on {date}", "Expires in N days", "Expires today").
({String key, Map<String, String> params}) kycNoticeText(KycExpiryNotice notice, String locale) {
  if (notice.kind == KycNoticeKind.expired) {
    final date = formatApiDay(notice.expiresAt, locale);
    return date.isEmpty ? (key: 'kyc_status_expired', params: const {}) : (key: 'kyc_expired_on', params: {'date': date});
  }
  final badge = kycExpiringBadge(notice.daysLeft);
  return (key: badge.labelKey, params: badge.params);
}

/// A replacement sent for an approved document and still waiting: the old one stays valid.
bool kycHasPendingReplacement(KycRequirementInfo item) =>
    (item.document?.isApproved ?? false) && (item.replacement?.isSubmitted ?? false);

/// A replacement of an approved document that was refused (the reason is shown, the old one stays valid).
bool kycReplacementRefused(KycRequirementInfo item) =>
    (item.document?.isApproved ?? false) && (item.replacement?.isRejected ?? false);

/// First deposit or replacement (the old document stays valid until the new one is validated).
bool kycIsReplacement(KycRequirementInfo item) => item.document != null && item.document?.id != null;

/// The replace button is the main action only for a refused document.
bool kycReplaceIsPrimary(KycRequirementInfo item) =>
    (item.document?.isRejected ?? false) || kycReplacementRefused(item);

/// Dates sent by the server, shown in the language of the app.
String kycDisplayDate(String? value, String locale) => formatApiDay(value, locale);

// ---------------------------------------------------------------- input checks

const int kycMaxFileBytes = 5 * 1024 * 1024;
const int kycMaxFileMegabytes = kycMaxFileBytes ~/ (1024 * 1024);
const List<String> kycAllowedExtensions = ['jpg', 'jpeg', 'png', 'pdf'];

/// Pictures a phone can produce; HEIC and HEIF are converted to JPEG before the upload.
const List<String> kycPickableExtensions = ['jpg', 'jpeg', 'png', 'pdf', 'heic', 'heif'];

enum KycFileError { missing, type, empty, tooLarge }

String kycExtension(String? name) {
  final clean = (name ?? '').split(RegExp(r'[\\/]')).last;
  final dot = clean.lastIndexOf('.');
  if (dot < 0 || dot == clean.length - 1) return '';
  return clean.substring(dot + 1).toLowerCase();
}

/// MIME type announced to the server, from the extension (the server also reads the first bytes).
String kycMimeOf(String? name) {
  switch (kycExtension(name)) {
    case 'pdf':
      return 'application/pdf';
    case 'png':
      return 'image/png';
    default:
      return 'image/jpeg';
  }
}

KycFileError? validateKycFile({String? name, int? bytes}) {
  if (name == null || name.isEmpty) return KycFileError.missing;
  if (!kycAllowedExtensions.contains(kycExtension(name))) return KycFileError.type;
  if (bytes == null || bytes <= 0) return KycFileError.empty;
  if (bytes > kycMaxFileBytes) return KycFileError.tooLarge;
  return null;
}

String kycFileErrorKey(KycFileError error) => switch (error) {
      KycFileError.missing => 'kyc_error_file_required',
      KycFileError.type => 'kyc_error_file_type',
      KycFileError.empty => 'kyc_error_file_empty',
      KycFileError.tooLarge => 'kyc_error_file_size',
    };

enum KycExpiryError { required, invalid, past }

/// Mode `none` never asks a date, `optional` accepts none (RF-VEH-04), `required` needs one.
/// [value] is `YYYY-MM-DD`; [today] is the device calendar day (a hint only: the server decides).
KycExpiryError? validateKycExpiry({String? mode, String? value, DateTime? today}) {
  final resolved = const ['required', 'optional', 'none'].contains(mode) ? mode : 'optional';
  if (resolved == 'none') return null;
  final text = (value ?? '').trim();
  if (text.isEmpty) return resolved == 'required' ? KycExpiryError.required : null;
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(text)) return KycExpiryError.invalid;
  final day = parseApiDay(text);
  if (day == null) return KycExpiryError.invalid;
  if (today != null) {
    final start = DateTime(today.year, today.month, today.day);
    if (day.isBefore(start)) return KycExpiryError.past;
  }
  return null;
}

String kycExpiryErrorKey(KycExpiryError error) => switch (error) {
      KycExpiryError.required => 'kyc_error_expiry_required',
      KycExpiryError.invalid => 'kyc_error_expiry_invalid',
      KycExpiryError.past => 'kyc_error_expiry_past',
    };

/// Problems of one document form: text keys, null when fine.
class KycFormErrors {
  const KycFormErrors({this.file, this.expiry, this.label});
  final String? file;
  final String? expiry;
  final String? label;
  bool get isValid => file == null && expiry == null && label == null;
}

KycFormErrors validateKycDocumentForm({
  required String typeCode,
  String? expiryMode,
  String? fileName,
  int? fileBytes,
  String? expiresAt,
  String? customLabel,
  DateTime? today,
  bool askLabel = true,
}) {
  final fileError = validateKycFile(name: fileName, bytes: fileBytes);
  final expiryError = validateKycExpiry(mode: expiryMode, value: expiresAt, today: today);
  final needsLabel = askLabel && typeCode == 'other';
  final labelLength = (customLabel ?? '').trim().length;
  return KycFormErrors(
    file: fileError == null ? null : kycFileErrorKey(fileError),
    expiry: expiryError == null ? null : kycExpiryErrorKey(expiryError),
    label: (needsLabel && (labelLength < 2 || labelLength > 100)) ? 'kyc_error_label_required' : null,
  );
}

/// Owner profile fields as typed by the user.
class KycProfileDraft {
  const KycProfileDraft({
    this.accountType = 'individual',
    this.operatingCountry,
    this.companyName = '',
    this.registrationCountry = '',
    this.registrationNumber = '',
    this.legalRepName = '',
    this.legalRepRole = '',
    this.legalRepPhone = '',
    this.legalRepEmail = '',
    this.headquartersAddress = '',
  });

  final String accountType;
  final String? operatingCountry;
  final String companyName;
  final String registrationCountry;
  final String registrationNumber;
  final String legalRepName;
  final String legalRepRole;
  final String legalRepPhone;
  final String legalRepEmail;
  final String headquartersAddress;

  bool get isCompany => accountType == 'company';

  factory KycProfileDraft.fromProfile(KycProfileInfo? profile) => KycProfileDraft(
        accountType: profile?.accountType == 'company' ? 'company' : 'individual',
        operatingCountry: profile?.operatingCountry,
        companyName: profile?.companyName ?? '',
        registrationCountry: profile?.registrationCountry ?? '',
        registrationNumber: profile?.registrationNumber ?? '',
        legalRepName: profile?.legalRepName ?? '',
        legalRepRole: profile?.legalRepRole ?? '',
        legalRepPhone: profile?.legalRepPhone ?? '',
        legalRepEmail: profile?.legalRepEmail ?? '',
        headquartersAddress: profile?.headquartersAddress ?? '',
      );

  KycProfileDraft copyWith({
    String? accountType,
    String? operatingCountry,
    String? companyName,
    String? registrationCountry,
    String? registrationNumber,
    String? legalRepName,
    String? legalRepRole,
    String? legalRepPhone,
    String? legalRepEmail,
    String? headquartersAddress,
  }) =>
      KycProfileDraft(
        accountType: accountType ?? this.accountType,
        operatingCountry: operatingCountry ?? this.operatingCountry,
        companyName: companyName ?? this.companyName,
        registrationCountry: registrationCountry ?? this.registrationCountry,
        registrationNumber: registrationNumber ?? this.registrationNumber,
        legalRepName: legalRepName ?? this.legalRepName,
        legalRepRole: legalRepRole ?? this.legalRepRole,
        legalRepPhone: legalRepPhone ?? this.legalRepPhone,
        legalRepEmail: legalRepEmail ?? this.legalRepEmail,
        headquartersAddress: headquartersAddress ?? this.headquartersAddress,
      );
}

/// Company fields, mapped to a text key of the problem. An independent owner has no required field here.
Map<String, String> validateKycProfileDraft(KycProfileDraft draft) {
  final errors = <String, String>{};
  if (!draft.isCompany) return errors;
  if (draft.companyName.trim().isEmpty) errors['companyName'] = 'kyc_error_company_name';
  if (draft.registrationCountry.trim().isEmpty) errors['registrationCountry'] = 'kyc_error_registration_country';
  if (draft.registrationNumber.trim().isEmpty) errors['registrationNumber'] = 'kyc_error_registration_number';
  if (draft.legalRepName.trim().isEmpty) errors['legalRepName'] = 'kyc_error_legal_rep_name';
  final email = draft.legalRepEmail.trim();
  if (email.isNotEmpty && !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) {
    errors['legalRepEmail'] = 'kyc_error_legal_rep_email';
  }
  return errors;
}

// ---------------------------------------------------------------- failures

/// Server error codes of the contract and the text shown for each. A code that
/// is not listed falls back to the server message (when there is one).
const Map<String, String> kycErrorCodeKeys = {
  'unknownDocumentType': 'kyc_err_unknown_document_type',
  'documentListingRequired': 'kyc_err_document_listing_required',
  'invalidDocumentSubject': 'kyc_err_invalid_document_subject',
  'documentListingNotFound': 'kyc_err_document_listing_not_found',
  'invalidDocumentFile': 'kyc_err_invalid_document_file',
  'documentExpiryRequired': 'kyc_error_expiry_required',
  'invalidDocumentExpiry': 'kyc_error_expiry_invalid',
  'documentExpiryInPast': 'kyc_error_expiry_past',
  'documentLabelRequired': 'kyc_error_label_required',
  'invalidCountryCode': 'kyc_err_invalid_country_code',
  'loginError': 'kyc_error_login',
  'documentUserOnly': 'kyc_err_document_user_only',
  'checkUserStatus': 'kyc_err_account_unavailable',
  'findAccount': 'kyc_err_account_unavailable',
  'invalidKycAudience': 'kyc_err_invalid_kyc_audience',
  'documentNotFound': 'kyc_err_document_not_found',
  'documentNotReplaceable': 'kyc_err_document_not_replaceable',
  'invalidAccountType': 'kyc_err_invalid_account_type',
  'invalidKycEmail': 'kyc_error_legal_rep_email',
  'companyNameRequired': 'kyc_error_company_name',
  'kycIncomplete': 'kyc_err_kyc_incomplete',
  'kycNotCertified': 'kyc_error_certify',
};

/// Why an action did not succeed. [textKey] is the text to show; [serverMessage]
/// is only used when the code is unknown to the app.
class KycFailure {
  const KycFailure(this.textKey, {this.serverMessage, this.sessionExpired = false, this.field});

  final String textKey;
  final String? serverMessage;

  /// The user has to log in again (401, `notLoggedIn`).
  final bool sessionExpired;

  /// Form field the problem belongs to (file, expiry, label), when known.
  final String? field;

  /// Failure of a call that reached the server.
  factory KycFailure.fromCall(KycCall<dynamic> call) {
    switch (call.kind) {
      case KycCallKind.notLoggedIn:
        return const KycFailure('kyc_error_login', sessionExpired: true);
      case KycCallKind.network:
        return const KycFailure('kyc_error_offline');
      case KycCallKind.success:
      case KycCallKind.invalid:
      case KycCallKind.failed:
        final key = kycErrorCodeKeys[call.errorCode];
        if (key != null) return KycFailure(key, sessionExpired: call.errorCode == 'loginError');
        return KycFailure('kyc_error_upload', serverMessage: call.errorMessage);
    }
  }
}

/// Text key of a failed upload from the HTTP status of the documents route (contract §4).
KycFailure kycUploadFailureFor(int httpStatus) {
  switch (httpStatus) {
    case 401:
      return const KycFailure('kyc_error_login', sessionExpired: true);
    case 413:
      return const KycFailure('kyc_error_server_too_large', field: 'file');
    case 415:
      return const KycFailure('kyc_error_server_unsupported', field: 'file');
    case 400:
      return const KycFailure('kyc_error_upload_invalid', field: 'file');
    case 403:
      return const KycFailure('kyc_err_account_unavailable');
    case 500:
    case 503:
      return const KycFailure('kyc_error_server');
    default:
      return const KycFailure('kyc_error_upload');
  }
}
