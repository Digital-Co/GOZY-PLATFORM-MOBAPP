import 'dart:async';
import 'dart:io';

import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';

/// Records every call, answers what the test queued.
class FakeKycService implements KycService {
  final List<String> calls = [];
  final List<Map<String, Object?>> submitted = [];
  final List<Map<String, Object?>> replaced = [];
  KycCall<KycDocumentInfo> documentAnswer = const KycCall(kind: KycCallKind.success, data: KycDocumentInfo(id: 99, status: 'submitted'));
  KycCall<KycProfileInfo> profileAnswer = const KycCall(kind: KycCallKind.success, data: KycProfileInfo(accountType: 'company'));
  KycCall<KycOverview> submitKycAnswer = const KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'owner_company'));
  Object? profileCertified;
  String? submitKycAudience;
  Future<KycCall<KycOverview>> Function()? myKyc;

  @override
  Future<KycCall<KycOverview>> getMyKyc(String audience) async {
    calls.add('getMyKyc:$audience');
    if (myKyc != null) return myKyc!();
    return const KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'renter'));
  }

  @override
  Future<KycCall<KycOverview>> getListingDocuments(int listId) async {
    calls.add('getListingDocuments:$listId');
    return const KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'vehicle'));
  }

  @override
  Future<KycCall<KycDocumentInfo>> submitDocument({
    required String typeCode,
    required String fileName,
    int? listId,
    String? expiresAt,
    String? customLabel,
    String? documentNumber,
    String? birthDate,
  }) async {
    calls.add('submitDocument');
    submitted.add({
      'typeCode': typeCode,
      'fileName': fileName,
      'listId': listId,
      'expiresAt': expiresAt,
      'customLabel': customLabel,
      'documentNumber': documentNumber,
      'birthDate': birthDate,
    });
    return documentAnswer;
  }

  @override
  Future<KycCall<KycDocumentInfo>> replaceDocument({
    required int documentId,
    required String fileName,
    String? expiresAt,
    String? documentNumber,
    String? birthDate,
  }) async {
    calls.add('replaceDocument');
    replaced.add({'documentId': documentId, 'fileName': fileName, 'expiresAt': expiresAt, 'documentNumber': documentNumber, 'birthDate': birthDate});
    return documentAnswer;
  }

  /// Answers of the field-only saves (date of birth, licence number).
  KycCall<KycDocumentInfo> fieldAnswer = const KycCall(kind: KycCallKind.success, data: KycDocumentInfo(id: 41, status: 'approved'));

  @override
  Future<KycCall<KycDocumentInfo>> saveBirthDate(String birthDate) async {
    calls.add('saveBirthDate:$birthDate');
    return fieldAnswer;
  }

  @override
  Future<KycCall<KycDocumentInfo>> saveLicenseNumber(String documentNumber) async {
    calls.add('saveLicenseNumber:$documentNumber');
    return fieldAnswer;
  }

  @override
  Future<KycCall<KycProfileInfo>> saveProfile(KycProfileDraft draft, {bool? certified}) async {
    calls.add('saveProfile:${draft.accountType}');
    profileCertified = certified;
    return profileAnswer;
  }

  @override
  Future<KycCall<KycOverview>> submitKyc(String audience) async {
    calls.add('submitKyc:$audience');
    submitKycAudience = audience;
    return submitKycAnswer;
  }
}

class FakeKycFiles implements KycFileGateway {
  final List<String> uploads = [];
  KycUploadResult answer = const KycUploadResult.ok('9f2c0000000000000000000000000001.jpeg');

  @override
  Future<KycUploadResult> upload({required String path, required String name}) async {
    uploads.add(name);
    return answer;
  }

  @override
  Future<KycPreviewResult> preview(int documentId) async => const KycPreviewResult.failed(KycFailure('kyc_error_preview'));
}

/// Upload that waits for the test (to look at the "sending" state).
class SlowKycFiles implements KycFileGateway {
  SlowKycFiles(this.gate);
  final Completer<KycUploadResult> gate;
  @override
  Future<KycUploadResult> upload({required String path, required String name}) => gate.future;
  @override
  Future<KycPreviewResult> preview(int documentId) async => const KycPreviewResult.failed(KycFailure('kyc_error_preview'));
}

/// File chooser of the tests: answers a prepared file, or the refusal of one.
class FakeKycPicker implements KycFilePicker {
  FakeKycPicker({this.file, this.error});
  KycPickedFile? file;
  KycFileException? error;
  int calls = 0;
  KycPickSource? lastSource;
  final List<KycPickedFile> discarded = [];
  int clears = 0;

  @override
  Future<void> discard(KycPickedFile file) async => discarded.add(file);

  @override
  Future<void> clearTemporary() async => clears++;

  @override
  Future<KycPickedFile?> pick({KycPickSource source = KycPickSource.files}) async {
    calls++;
    lastSource = source;
    if (error != null) throw error!;
    return file;
  }
}

/// 1x1 PNG, enough for an image preview.
const List<int> kycTinyPng = [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
  0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0xDA, 0x63, 0xFC, 0xCF,
  0xC0, 0xF0, 0x1F, 0x00, 0x05, 0x05, 0x02, 0x00, 0x5F, 0xC8, 0xF1, 0xD2, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
];

/// Device file system of the tests: remembers what was deleted, can fail on demand.
class FakeKycFileSystem implements KycFileSystem {
  FakeKycFileSystem({this.roots = const ['/tmp/app'], this.failDelete = false});
  final List<String> roots;
  final bool failDelete;
  final List<String> deleted = [];
  int clears = 0;

  @override
  List<String> get temporaryRoots => roots;

  @override
  Future<void> delete(String path) async {
    if (failDelete) throw const FileSystemException('denied');
    deleted.add(path);
  }

  @override
  Future<void> clearPickerCache() async => clears++;
}
