import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:intl/date_symbol_data_local.dart';

KycRequirementInfo _item({
  String type = 'national_id',
  String? displayStatus,
  KycDocumentInfo? document,
  KycDocumentInfo? replacement,
  String? requirement = 'required',
  String? expiryMode = 'required',
}) =>
    KycRequirementInfo(
      typeCode: type,
      requirement: requirement,
      expiryMode: expiryMode,
      displayStatus: displayStatus,
      document: document,
      replacement: replacement,
    );

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  group('statuses: label and tone come from the server value', () {
    test('every server display status has its own label and tone', () {
      final expected = {
        'approved': ('kyc_status_approved', KycTone.success),
        'submitted': ('kyc_status_submitted', KycTone.info),
        'rejected': ('kyc_status_rejected', KycTone.danger),
        'expired': ('kyc_status_expired', KycTone.danger),
        'requested': ('kyc_status_requested', KycTone.warning),
        'to_complete': ('kyc_status_to_complete', KycTone.warning),
        'not_provided': ('kyc_status_not_provided', KycTone.neutral),
        'superseded': ('kyc_status_superseded', KycTone.neutral),
      };
      expected.forEach((status, pair) {
        final badge = kycBadge(status);
        expect(badge.labelKey, pair.$1, reason: status);
        expect(badge.tone, pair.$2, reason: status);
      });
    });

    test('a missing or unknown status is flagged, never guessed', () {
      expect(kycBadge(null).labelKey, 'kyc_status_unknown');
      expect(kycBadge('something_new').labelKey, 'kyc_status_unknown');
      expect(kycBadge(null).tone, KycTone.neutral);
    });

    test('the vehicle badges say "Valid" for an approved document', () {
      expect(kycBadge('approved', vehicle: true).labelKey, 'kyc_badge_valid');
      expect(kycBadge('approved').labelKey, 'kyc_status_approved');
    });

    test('days left are shown as the server sent them', () {
      expect(kycBadge('expiring_soon', daysLeft: 13).params, {'days': '13'});
      expect(kycBadge('expiring_soon', daysLeft: 13).labelKey, 'kyc_expires_in_other');
      expect(kycBadge('expiring_soon', daysLeft: 1).labelKey, 'kyc_expires_in_one');
      expect(kycBadge('expiring_soon', daysLeft: 0).labelKey, 'kyc_expires_today');
      expect(kycBadge('expiring_soon').labelKey, 'kyc_status_expiring_soon');
      expect(kycBadge('expiring_soon', daysLeft: 13).tone, KycTone.warning);
    });

    test('global state: validated, pending (under review), rejected, to complete, unknown', () {
      expect(kycStateView('validated').titleKey, 'kyc_status_approved');
      expect(kycStateView('pending').titleKey, 'kyc_status_in_review');
      expect(kycStateView('rejected').titleKey, 'kyc_status_rejected');
      expect(kycStateView('incomplete').titleKey, 'kyc_status_to_complete');
      expect(kycStateView(null).titleKey, 'kyc_status_unknown');
      expect(kycStateView('validated').tone, KycTone.success);
      expect(kycStateView('rejected').tone, KycTone.danger);
    });

    test('types, hints and refusal reasons map to keys, unknown ones fall back to "other"', () {
      expect(kycTypeKey('driving_licence'), 'kyc_type_driving_licence');
      expect(kycTypeKey('mystery'), 'kyc_type_other');
      expect(kycTypeHintKey('vehicle_insurance'), 'kyc_hint_vehicle_insurance');
      expect(kycRejectionKey('mismatch'), 'kyc_reject_mismatch');
      expect(kycRejectionKey(null), 'kyc_reject_other');
      expect(kycRejectionKey('new_code'), 'kyc_reject_other');
    });

    test('the nature typed for an "other" document is its title', () {
      final other = _item(type: 'other', document: const KycDocumentInfo(id: 1, customLabel: ' Vignette '));
      expect(kycCustomTitle(other), 'Vignette');
      expect(kycCustomTitle(_item()), isNull);
    });
  });

  group('expiry notices (information only)', () {
    test('expired and expiring soon documents produce a notice, others none', () {
      final notices = kycExpiryNotices([
        _item(type: 'national_id', document: const KycDocumentInfo(id: 1, status: 'approved', effectiveStatus: 'expiring_soon', daysLeft: 13, expiresAt: '2026-11-20')),
        _item(type: 'driving_licence', document: const KycDocumentInfo(id: 2, status: 'approved', effectiveStatus: 'expired', daysLeft: -3, expiresAt: '2026-11-04')),
        _item(type: 'proof_of_address', document: const KycDocumentInfo(id: 3, status: 'approved', effectiveStatus: 'approved')),
        _item(type: 'legal_rep_id'),
      ]);
      expect(notices.map((n) => n.typeCode), ['national_id', 'driving_licence']);
      expect(notices[0].kind, KycNoticeKind.expiring);
      expect(notices[0].daysLeft, 13);
      expect(notices[1].kind, KycNoticeKind.expired);
    });

    test('text of a notice: server days, expiry date of the document, "today"', () {
      const soon = KycExpiryNotice(typeCode: 'national_id', kind: KycNoticeKind.expiring, daysLeft: 13);
      expect(kycNoticeText(soon, 'fr').key, 'kyc_expires_in_other');
      expect(kycNoticeText(soon, 'fr').params, {'days': '13'});
      const today = KycExpiryNotice(typeCode: 'national_id', kind: KycNoticeKind.expiring, daysLeft: 0);
      expect(kycNoticeText(today, 'fr').key, 'kyc_expires_today');
      const gone = KycExpiryNotice(typeCode: 'national_id', kind: KycNoticeKind.expired, daysLeft: -3, expiresAt: '2026-11-04');
      final text = kycNoticeText(gone, 'fr');
      expect(text.key, 'kyc_expired_on');
      expect(text.params['date'], contains('2026'));
      const noDate = KycExpiryNotice(typeCode: 'national_id', kind: KycNoticeKind.expired);
      expect(kycNoticeText(noDate, 'fr').key, 'kyc_status_expired');
    });
  });

  group('replacement of a document', () {
    test('first deposit versus replacement', () {
      expect(kycIsReplacement(_item()), isFalse);
      expect(kycIsReplacement(_item(document: const KycDocumentInfo(id: 4, status: 'submitted'))), isTrue);
    });

    test('a pending replacement keeps the approved document valid', () {
      final item = _item(
        document: const KycDocumentInfo(id: 1, status: 'approved'),
        replacement: const KycDocumentInfo(id: 2, status: 'submitted'),
      );
      expect(kycHasPendingReplacement(item), isTrue);
      expect(kycReplacementRefused(item), isFalse);
    });

    test('a refused replacement of an approved document is flagged (reason shown, old one valid)', () {
      final item = _item(
        document: const KycDocumentInfo(id: 1, status: 'approved'),
        replacement: const KycDocumentInfo(id: 2, status: 'rejected', rejectionReasonCode: 'mismatch'),
      );
      expect(kycReplacementRefused(item), isTrue);
      expect(kycReplaceIsPrimary(item), isTrue);
    });

    test('the replace button is the main action only for a refused document', () {
      expect(kycReplaceIsPrimary(_item(document: const KycDocumentInfo(id: 1, status: 'rejected'))), isTrue);
      expect(kycReplaceIsPrimary(_item(document: const KycDocumentInfo(id: 1, status: 'approved'))), isFalse);
      expect(kycReplaceIsPrimary(_item(document: const KycDocumentInfo(id: 1, status: 'submitted'))), isFalse);
    });
  });

  group('file checks (the server rechecks everything)', () {
    test('accepts JPG, JPEG, PNG and PDF whatever the case', () {
      for (final name in ['a.jpg', 'a.JPEG', 'a.png', 'cni.PDF']) {
        expect(validateKycFile(name: name, bytes: 1000), isNull, reason: name);
      }
    });

    test('refuses other types, with or without extension', () {
      expect(validateKycFile(name: 'a.gif', bytes: 1000), KycFileError.type);
      expect(validateKycFile(name: 'a.heic', bytes: 1000), KycFileError.type);
      expect(validateKycFile(name: 'noextension', bytes: 1000), KycFileError.type);
      expect(validateKycFile(name: 'a.docx', bytes: 1000), KycFileError.type);
    });

    test('limit of 5 MB: the limit is accepted, one byte more is refused', () {
      expect(kycMaxFileBytes, 5 * 1024 * 1024);
      expect(kycMaxFileMegabytes, 5);
      expect(validateKycFile(name: 'a.pdf', bytes: kycMaxFileBytes), isNull);
      expect(validateKycFile(name: 'a.pdf', bytes: kycMaxFileBytes + 1), KycFileError.tooLarge);
    });

    test('empty and missing files', () {
      expect(validateKycFile(name: 'a.pdf', bytes: 0), KycFileError.empty);
      expect(validateKycFile(name: 'a.pdf', bytes: null), KycFileError.empty);
      expect(validateKycFile(name: null, bytes: 10), KycFileError.missing);
      expect(validateKycFile(name: '', bytes: 10), KycFileError.missing);
    });

    test('extension and announced type', () {
      expect(kycExtension('dir/My.File.PNG'), 'png');
      expect(kycExtension('x'), '');
      expect(kycMimeOf('a.pdf'), 'application/pdf');
      expect(kycMimeOf('a.png'), 'image/png');
      expect(kycMimeOf('a.jpg'), 'image/jpeg');
    });
  });

  group('expiry date checks', () {
    final today = DateTime(2026, 11, 7);

    test('required: needs a date; optional: none is fine; none: never asked', () {
      expect(validateKycExpiry(mode: 'required', value: null), KycExpiryError.required);
      expect(validateKycExpiry(mode: 'required', value: '  '), KycExpiryError.required);
      expect(validateKycExpiry(mode: 'optional', value: ''), isNull);
      expect(validateKycExpiry(mode: 'none', value: ''), isNull);
      expect(validateKycExpiry(mode: 'none', value: 'garbage'), isNull);
    });

    test('an unknown mode behaves as optional (never imposed)', () {
      expect(validateKycExpiry(mode: null, value: ''), isNull);
      expect(validateKycExpiry(mode: 'weird', value: ''), isNull);
    });

    test('format: only a real calendar day YYYY-MM-DD', () {
      expect(validateKycExpiry(mode: 'required', value: '2028-05-30'), isNull);
      expect(validateKycExpiry(mode: 'required', value: '30/05/2028'), KycExpiryError.invalid);
      expect(validateKycExpiry(mode: 'required', value: '2028-02-30'), KycExpiryError.invalid);
      expect(validateKycExpiry(mode: 'required', value: '2028-13-01'), KycExpiryError.invalid);
    });

    test('a past day is refused, today is accepted', () {
      expect(validateKycExpiry(mode: 'required', value: '2026-11-06', today: today), KycExpiryError.past);
      expect(validateKycExpiry(mode: 'required', value: '2026-11-07', today: today), isNull);
      expect(validateKycExpiry(mode: 'required', value: '2026-11-08', today: today), isNull);
    });

    test('whole form: file, date and nature of an "other" document', () {
      final ok = validateKycDocumentForm(
          typeCode: 'national_id', expiryMode: 'required', fileName: 'a.jpg', fileBytes: 10, expiresAt: '2028-01-01', birthDate: '1990-05-01', today: today);
      expect(ok.isValid, isTrue);
      final bad = validateKycDocumentForm(typeCode: 'national_id', expiryMode: 'required', today: today);
      expect(bad.file, 'kyc_error_file_required');
      expect(bad.expiry, 'kyc_error_expiry_required');
      final other = validateKycDocumentForm(typeCode: 'other', expiryMode: 'optional', fileName: 'a.pdf', fileBytes: 10, customLabel: ' x ');
      expect(other.label, 'kyc_error_label_required');
      final otherOk = validateKycDocumentForm(typeCode: 'other', expiryMode: 'optional', fileName: 'a.pdf', fileBytes: 10, customLabel: 'Vignette');
      expect(otherOk.isValid, isTrue);
      // a replacement reuses the nature of the old document
      final replacing = validateKycDocumentForm(
          typeCode: 'other', expiryMode: 'optional', fileName: 'a.pdf', fileBytes: 10, askLabel: false);
      expect(replacing.isValid, isTrue);
    });
  });

  group('owner profile', () {
    test('an independent owner has nothing required here', () {
      expect(validateKycProfileDraft(const KycProfileDraft()), isEmpty);
    });

    test('a company needs name, country, number and representative; the e-mail is checked when given', () {
      final errors = validateKycProfileDraft(const KycProfileDraft(accountType: 'company'));
      expect(errors.keys.toSet(), {'companyName', 'registrationCountry', 'registrationNumber', 'legalRepName'});
      final bad = validateKycProfileDraft(const KycProfileDraft(
          accountType: 'company',
          companyName: 'A',
          registrationCountry: 'GA',
          registrationNumber: '1',
          legalRepName: 'B',
          legalRepEmail: 'not-an-email'));
      expect(bad.keys, ['legalRepEmail']);
      final ok = validateKycProfileDraft(const KycProfileDraft(
          accountType: 'company',
          companyName: 'A',
          registrationCountry: 'GA',
          registrationNumber: '1',
          legalRepName: 'B',
          legalRepEmail: 'b@example.test'));
      expect(ok, isEmpty);
    });

    test('draft from a saved profile', () {
      final draft = KycProfileDraft.fromProfile(const KycProfileInfo(accountType: 'company', companyName: 'Gozy Motors'));
      expect(draft.isCompany, isTrue);
      expect(draft.companyName, 'Gozy Motors');
      expect(KycProfileDraft.fromProfile(null).accountType, 'individual');
    });
  });

  group('failures', () {
    test('known codes map to a text, the unknown one keeps the server message', () {
      final known = KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.invalid, errorCode: 'documentExpiryInPast'));
      expect(known.textKey, 'kyc_error_expiry_past');
      final unknown = KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.failed, errorCode: 'brandNew', errorMessage: 'Nope'));
      expect(unknown.textKey, 'kyc_error_upload');
      expect(unknown.serverMessage, 'Nope');
    });

    test('session and network', () {
      expect(KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.notLoggedIn)).sessionExpired, isTrue);
      expect(const KycFailure('x').sessionExpired, isFalse);
      expect(KycFailure.fromCall(const KycCall<void>.network()).textKey, 'kyc_error_offline');
      expect(KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.invalid, errorCode: 'loginError')).sessionExpired, isTrue);
    });

    test('upload failures by HTTP status (contract §4)', () {
      expect(kycUploadFailureFor(401).sessionExpired, isTrue);
      expect(kycUploadFailureFor(413).textKey, 'kyc_error_server_too_large');
      expect(kycUploadFailureFor(413).field, 'file');
      expect(kycUploadFailureFor(415).textKey, 'kyc_error_server_unsupported');
      expect(kycUploadFailureFor(400).textKey, 'kyc_error_upload_invalid');
      expect(kycUploadFailureFor(500).textKey, 'kyc_error_server');
      expect(kycUploadFailureFor(503).textKey, 'kyc_error_server');
      expect(kycUploadFailureFor(403).textKey, 'kyc_err_account_unavailable');
      expect(kycUploadFailureFor(418).textKey, 'kyc_error_upload');
    });
  });

  group('models read the contract answer tolerantly', () {
    final sample = {
      'status': 'success',
      'audience': 'renter',
      'countryCode': null,
      'state': {'state': 'incomplete', 'missingTypeCodes': ['driving_licence']},
      'requirements': [
        {
          'typeCode': 'national_id',
          'requirement': 'required',
          'expiryMode': 'required',
          'displayStatus': 'approved',
          'document': {'id': 41, 'status': 'approved', 'effectiveStatus': 'expiring_soon', 'expiresAt': '2026-11-20', 'daysLeft': 13, 'rejectionReasonCode': null},
          'replacement': {'id': 57, 'status': 'rejected', 'effectiveStatus': 'rejected', 'rejectionReasonCode': 'mismatch', 'rejectionComment': 'Le nom diffère'},
        },
        {'typeCode': 'driving_licence', 'requirement': 'required', 'displayStatus': 'to_complete', 'document': null, 'replacement': null},
        {'requirement': 'optional'}, // no type code: ignored
      ],
      'profile': null,
    };

    test('the contract example', () {
      final overview = KycOverview.fromJson(sample);
      expect(overview.audience, 'renter');
      expect(overview.state?.state, 'incomplete');
      expect(overview.state?.missingTypeCodes, ['driving_licence']);
      expect(overview.requirements.length, 2);
      final id = overview.requirements.first;
      expect(id.document?.daysLeft, 13);
      expect(id.document?.effectiveStatus, 'expiring_soon');
      expect(id.replacement?.rejectionComment, 'Le nom diffère');
      expect(overview.requirements.last.document, isNull);
      expect(overview.profile, isNull);
    });

    test('an empty or odd answer does not throw', () {
      final overview = KycOverview.fromJson({'requirements': 'nope', 'state': 3});
      expect(overview.requirements, isEmpty);
      expect(overview.state, isNull);
      final doc = KycDocumentInfo.fromJson({'id': '7', 'daysLeft': '5'});
      expect(doc?.id, 7);
      expect(doc?.daysLeft, 5);
      expect(KycDocumentInfo.fromJson(null), isNull);
    });

    test('status is a string; integers are tolerated', () {
      expect(kycKindOfStatus('success'), KycCallKind.success);
      expect(kycKindOfStatus('400'), KycCallKind.invalid);
      expect(kycKindOfStatus('failed'), KycCallKind.failed);
      expect(kycKindOfStatus('notLoggedIn'), KycCallKind.notLoggedIn);
      expect(kycKindOfStatus(200), KycCallKind.success);
      expect(kycKindOfStatus(400), KycCallKind.invalid);
      expect(kycKindOfStatus(500), KycCallKind.notLoggedIn);
      expect(kycKindOfStatus(null), KycCallKind.failed);
    });

    test('a success without the expected data is not usable', () {
      final call = kycCallFromJson<KycOverview>({'status': 'success'}, (_) => null);
      expect(call.isOk, isFalse);
      expect(call.kind, KycCallKind.failed);
      expect(kycCallFromJson<KycOverview>(null, KycOverview.fromJson).kind, KycCallKind.network);
    });

    test('profile and certification', () {
      final profile = KycProfileInfo.fromJson({'accountType': 'company', 'certifiedAt': '2026-11-01T10:00:00.000Z'});
      expect(profile?.isCertified, isTrue);
      expect(KycProfileInfo.fromJson({'accountType': 'individual'})?.isCertified, isFalse);
    });
  });
}
