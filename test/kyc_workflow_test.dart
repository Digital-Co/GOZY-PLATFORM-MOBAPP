import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';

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
  }) async {
    calls.add('submitDocument');
    submitted.add({'typeCode': typeCode, 'fileName': fileName, 'listId': listId, 'expiresAt': expiresAt, 'customLabel': customLabel});
    return documentAnswer;
  }

  @override
  Future<KycCall<KycDocumentInfo>> replaceDocument({required int documentId, required String fileName, String? expiresAt}) async {
    calls.add('replaceDocument');
    replaced.add({'documentId': documentId, 'fileName': fileName, 'expiresAt': expiresAt});
    return documentAnswer;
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

class FakeFiles implements KycFileGateway {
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

const _file = KycPickedFile(path: '/tmp/cni.jpg', name: 'cni.jpg', bytes: 5000);

KycRequirementInfo _item(String type, {String? expiryMode = 'required', KycDocumentInfo? document, String requirement = 'required'}) =>
    KycRequirementInfo(typeCode: type, expiryMode: expiryMode, requirement: requirement, document: document);

void main() {
  late FakeKycService service;
  late FakeFiles files;
  late KycWorkflow workflow;

  setUp(() {
    service = FakeKycService();
    files = FakeFiles();
    workflow = KycWorkflow(service: service, files: files, clock: () => DateTime(2026, 11, 7));
  });

  group('first deposit', () {
    test('uploads the file, then submits the document with the name the server generated', () async {
      final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2030-06-15');
      expect(result.ok, isTrue);
      expect(files.uploads, ['cni.jpg']);
      expect(service.calls, ['submitDocument']);
      expect(service.submitted.single, {
        'typeCode': 'national_id',
        'fileName': '9f2c0000000000000000000000000001.jpeg',
        'listId': null,
        'expiresAt': '2030-06-15',
        'customLabel': null,
      });
    });

    test('the expiry date is required when the type asks for it: nothing is sent without it', () async {
      final result = await workflow.saveDocument(item: _item('driving_licence'), file: _file);
      expect(result.ok, isFalse);
      expect(result.formErrors?.expiry, 'kyc_error_expiry_required');
      expect(files.uploads, isEmpty);
      expect(service.calls, isEmpty);
    });

    test('a past date is refused before any upload', () async {
      final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2026-11-06');
      expect(result.formErrors?.expiry, 'kyc_error_expiry_past');
      expect(files.uploads, isEmpty);
    });

    test('no file: nothing is sent', () async {
      final result = await workflow.saveDocument(item: _item('national_id'), file: null, expiresAt: '2030-01-01');
      expect(result.formErrors?.file, 'kyc_error_file_required');
      expect(service.calls, isEmpty);
    });

    test('a date that does not apply (expiry mode none) is never sent', () async {
      await workflow.saveDocument(item: _item('proof_of_address', expiryMode: 'none', requirement: 'optional'), file: _file, expiresAt: '2030-01-01');
      expect(service.submitted.single['expiresAt'], isNull);
    });

    test('an optional date left empty is not imposed (vehicle documents)', () async {
      final vehicle = KycWorkflow(service: service, files: files, listId: 12, clock: () => DateTime(2026, 11, 7));
      final result = await vehicle.saveDocument(item: _item('vehicle_insurance', expiryMode: 'optional', requirement: 'optional'), file: _file);
      expect(result.ok, isTrue);
      expect(service.submitted.single['expiresAt'], isNull);
      expect(service.submitted.single['listId'], 12);
    });

    test('"other" needs its nature, and the typed nature is sent trimmed', () async {
      final vehicle = KycWorkflow(service: service, files: files, listId: 12, clock: () => DateTime(2026, 11, 7));
      final other = _item('other', expiryMode: 'optional', requirement: 'optional');
      final missing = await vehicle.saveDocument(item: other, file: _file, customLabel: ' ');
      expect(missing.formErrors?.label, 'kyc_error_label_required');
      expect(files.uploads, isEmpty);
      await vehicle.saveDocument(item: other, file: _file, customLabel: '  Vignette 2026 ');
      expect(service.submitted.single['customLabel'], 'Vignette 2026');
    });
  });

  group('replacement', () {
    test('a slot with a document is replaced by id; the nature is not asked again', () async {
      final item = _item('other', expiryMode: 'optional', requirement: 'optional', document: const KycDocumentInfo(id: 41, status: 'rejected', customLabel: 'Vignette'));
      final result = await workflow.saveDocument(item: item, file: _file);
      expect(result.ok, isTrue);
      expect(service.calls, ['replaceDocument']);
      expect(service.replaced.single['documentId'], 41);
      expect(service.replaced.single['fileName'], '9f2c0000000000000000000000000001.jpeg');
    });

    test('replacing an approved document is allowed and keeps the same route', () async {
      final item = _item('national_id', document: const KycDocumentInfo(id: 7, status: 'approved'));
      await workflow.saveDocument(item: item, file: _file, expiresAt: '2031-01-01');
      expect(service.replaced.single, {'documentId': 7, 'fileName': '9f2c0000000000000000000000000001.jpeg', 'expiresAt': '2031-01-01'});
    });
  });

  group('refusals', () {
    test('the server refuses the file (413): the form shows it under the file, GraphQL is not called', () async {
      files.answer = KycUploadResult.failed(kycUploadFailureFor(413), httpStatus: 413);
      final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2030-01-01');
      expect(result.failure?.textKey, 'kyc_error_server_too_large');
      expect(result.failure?.field, 'file');
      expect(service.calls, isEmpty);
    });

    test('415, 500 and a lost session are told apart', () async {
      for (final entry in {415: 'kyc_error_server_unsupported', 500: 'kyc_error_server', 401: 'kyc_error_login'}.entries) {
        files.answer = KycUploadResult.failed(kycUploadFailureFor(entry.key), httpStatus: entry.key);
        final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2030-01-01');
        expect(result.failure?.textKey, entry.value);
        expect(result.failure?.sessionExpired, entry.key == 401);
      }
    });

    test('a business refusal of the mutation uses its code', () async {
      service.documentAnswer = const KycCall(kind: KycCallKind.invalid, errorCode: 'invalidDocumentFile');
      final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2030-01-01');
      expect(result.ok, isFalse);
      expect(result.failure?.textKey, 'kyc_err_invalid_document_file');
    });

    test('an answer lost on the network is "offline"', () async {
      service.documentAnswer = const KycCall.network();
      final result = await workflow.saveDocument(item: _item('national_id'), file: _file, expiresAt: '2030-01-01');
      expect(result.failure?.textKey, 'kyc_error_offline');
    });
  });

  group('owner profile and submission', () {
    const company = KycProfileDraft(
      accountType: 'company',
      companyName: 'Gozy Motors',
      registrationCountry: 'GA',
      registrationNumber: 'RC-1',
      legalRepName: 'Jean',
    );

    test('saving checks the company fields first', () async {
      final result = await workflow.saveProfile(const KycProfileDraft(accountType: 'company'));
      expect(result.ok, isFalse);
      expect(result.profileErrors.keys, contains('companyName'));
      expect(service.calls, isEmpty);
    });

    test('saving an independent owner needs nothing else', () async {
      final result = await workflow.saveProfile(const KycProfileDraft());
      expect(result.ok, isTrue);
      expect(service.calls, ['saveProfile:individual']);
    });

    test('submitting needs the certification box', () async {
      final result = await workflow.submitOwner(company, certified: false);
      expect(result.profileErrors['certified'], 'kyc_error_certify');
      expect(service.calls, isEmpty);
    });

    test('submitting saves the profile as certified then asks the server for the check', () async {
      final result = await workflow.submitOwner(company, certified: true);
      expect(result.ok, isTrue);
      expect(service.calls, ['saveProfile:company', 'submitKyc:owner_company']);
      expect(service.profileCertified, true);
      final individual = await workflow.submitOwner(const KycProfileDraft(), certified: true);
      expect(individual.ok, isTrue);
      expect(service.submitKycAudience, 'owner_individual');
    });

    test('an incomplete file is explained by the server code', () async {
      service.submitKycAnswer = const KycCall(kind: KycCallKind.invalid, errorCode: 'kycIncomplete');
      final result = await workflow.submitOwner(company, certified: true);
      expect(result.failure?.textKey, 'kyc_err_kyc_incomplete');
    });

    test('a failed save stops the submission', () async {
      service.profileAnswer = const KycCall(kind: KycCallKind.invalid, errorCode: 'invalidKycEmail');
      final result = await workflow.submitOwner(company, certified: true);
      expect(result.failure?.textKey, 'kyc_error_legal_rep_email');
      expect(service.calls, ['saveProfile:company']);
    });
  });

  group('screen model (controller logic)', () {
    KycScreenModel model() => KycScreenModel(fetch: () => service.getMyKyc('renter'), workflow: workflow);

    test('loads the overview and keeps what the server sent', () async {
      service.myKyc = () async => const KycCall(
          kind: KycCallKind.success,
          data: KycOverview(audience: 'renter', state: KycStateInfo(state: 'pending'), requirements: [KycRequirementInfo(typeCode: 'national_id', displayStatus: 'submitted')]));
      final m = model();
      await m.load();
      expect(m.overview?.state?.state, 'pending');
      expect(m.overview?.requirements.single.displayStatus, 'submitted');
      expect(m.isFetching, isFalse);
      expect(m.loadFailure, isNull);
    });

    test('a failed reload keeps the previous data on screen and reports the failure', () async {
      final m = model();
      await m.load();
      service.myKyc = () async => const KycCall.network();
      await m.load();
      expect(m.overview, isNotNull);
      expect(m.loadFailure?.textKey, 'kyc_error_offline');
    });

    test('the first load failing leaves no data and a failure to retry', () async {
      service.myKyc = () async => const KycCall(kind: KycCallKind.failed, errorCode: 'invalidKycAudience');
      final m = model();
      await m.load();
      expect(m.overview, isNull);
      expect(m.loadFailure?.textKey, 'kyc_err_invalid_kyc_audience');
    });

    test('a lost session is remembered', () async {
      service.myKyc = () async => const KycCall(kind: KycCallKind.notLoggedIn);
      final m = model();
      await m.load();
      expect(m.sessionExpired, isTrue);
    });

    test('a late answer of an older load is dropped', () async {
      final first = Completer<KycCall<KycOverview>>();
      final second = Completer<KycCall<KycOverview>>();
      final queue = [first, second];
      service.myKyc = () => queue.removeAt(0).future;
      final m = model();
      final loadA = m.load();
      final loadB = m.load();
      second.complete(const KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'new')));
      await loadB;
      first.complete(const KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'old')));
      await loadA;
      expect(m.overview?.audience, 'new');
    });

    test('a successful deposit disables the cards while it runs, then reloads the server state', () async {
      final m = model();
      await m.load();
      service.calls.clear();
      final seenBusy = <bool>[];
      m.addListener(() => seenBusy.add(m.busy));
      final result = await m.saveDocument(_item('national_id'), _file, '2030-01-01', null);
      expect(result.ok, isTrue);
      expect(seenBusy.first, isTrue);
      expect(m.busy, isFalse);
      expect(service.calls, ['submitDocument', 'getMyKyc:renter']);
    });

    test('a refused deposit does not reload and does not stay busy', () async {
      final m = model();
      await m.load();
      service.calls.clear();
      final result = await m.saveDocument(_item('national_id'), null, null, null);
      expect(result.ok, isFalse);
      expect(m.busy, isFalse);
      expect(service.calls, isEmpty);
    });

    test('a second action while one runs is ignored', () async {
      final gate = Completer<KycUploadResult>();
      final slow = _SlowFiles(gate);
      final m = KycScreenModel(fetch: () => service.getMyKyc('renter'), workflow: KycWorkflow(service: service, files: slow, clock: () => DateTime(2026, 11, 7)));
      final first = m.saveDocument(_item('national_id'), _file, '2030-01-01', null);
      final second = await m.saveDocument(_item('driving_licence'), _file, '2030-01-01', null);
      expect(second.ok, isFalse);
      gate.complete(const KycUploadResult.ok('9f2c0000000000000000000000000001.jpeg'));
      await first;
      expect(service.submitted.length, 1);
    });

    test('a session lost during a deposit is flagged', () async {
      files.answer = KycUploadResult.failed(kycUploadFailureFor(401), httpStatus: 401);
      final m = model();
      await m.saveDocument(_item('national_id'), _file, '2030-01-01', null);
      expect(m.sessionExpired, isTrue);
    });

    test('after saving the owner profile the list is read again (the audience may change)', () async {
      final m = KycScreenModel(fetch: () => service.getMyKyc('owner'), workflow: workflow);
      await m.saveProfile(const KycProfileDraft(accountType: 'company', companyName: 'A', registrationCountry: 'GA', registrationNumber: '1', legalRepName: 'B'));
      expect(service.calls, ['saveProfile:company', 'getMyKyc:owner']);
    });

    test('a disposed model ignores a late answer', () async {
      final late = Completer<KycCall<KycOverview>>();
      service.myKyc = () => late.future;
      final m = model();
      final loading = m.load();
      m.dispose();
      late.complete(const KycCall(kind: KycCallKind.success, data: KycOverview()));
      await loading;
      expect(m.overview, isNull);
    });
  });
}

class _SlowFiles implements KycFileGateway {
  _SlowFiles(this.gate);
  final Completer<KycUploadResult> gate;
  @override
  Future<KycUploadResult> upload({required String path, required String name}) => gate.future;
  @override
  Future<KycPreviewResult> preview(int documentId) async => const KycPreviewResult.failed(KycFailure('kyc_error_preview'));
}
