// Lot H, block H4: licence number, date of birth, expired state, steps, help, owner hint,
// return to the booking and KYC blocks (Docs/api-kyc-contract.md lots L / L2, FINAL-I6).
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/screens/views/kyc/kyc_navigation.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_document_card.dart';
import 'package:gozy/widgets/kyc/kyc_screen_bits.dart';
import 'package:gozy/widgets/kyc/kyc_verification_view.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'support/kyc_fakes.dart';

class _Pref implements AppPreference {
  @override
  String? get appTheme => 'light';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

final DateTime _today = DateTime(2026, 11, 23);
const _picked = KycPickedFile(path: '/tmp/doc.jpg', name: 'doc.jpg', bytes: 4000);

Widget _host(Widget child, {Locale locale = const Locale('fr')}) => GetMaterialApp(
      locale: locale,
      home: Scaffold(body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child)),
    );

KycRequirementInfo _req(String type, String displayStatus, {KycDocumentInfo? document, String expiryMode = 'required'}) =>
    KycRequirementInfo(typeCode: type, requirement: 'required', expiryMode: expiryMode, displayStatus: displayStatus, document: document);

class _Screen {
  _Screen(List<KycRequirementInfo> items, {String state = 'incomplete'}) {
    overview = KycOverview(audience: 'renter', state: KycStateInfo(state: state), requirements: items);
    service = FakeKycService()..myKyc = () async => KycCall(kind: KycCallKind.success, data: overview);
    files = FakeKycFiles();
    model = KycScreenModel(
      fetch: () => service.getMyKyc('renter'),
      workflow: KycWorkflow(service: service, files: files, clock: () => _today),
    );
  }

  late KycOverview overview;
  late FakeKycService service;
  late FakeKycFiles files;
  late KycScreenModel model;
  DateTime birth = DateTime(1990, 5, 1);

  Widget card(KycRequirementInfo item) => KycDocumentCard(
        key: ValueKey('c-${item.typeCode}'),
        item: item,
        onSave: model.saveDocument,
        onSaveBirthDate: model.saveBirthDate,
        onSaveNumber: model.saveLicenseNumber,
        picker: FakeKycPicker(file: _picked),
        previewLoader: (id) async => KycPreviewResult.ok(Uint8List.fromList(kycTinyPng), 'image/png'),
        datePicker: (context, first, last) async => DateTime(2030, 6, 15),
        birthDatePicker: (context, initial, first, last) async => birth,
        sourceChooser: (context) async => KycPickSource.files,
        clock: () => _today,
      );

  Widget view({String audience = 'renter', KycOverview? data}) => _host(ListenableBuilder(
        listenable: model,
        builder: (context, _) => KycVerificationView(
          audience: audience,
          overview: data ?? model.overview ?? overview,
          isLoading: false,
          cardBuilder: card,
          onRetry: () {},
          onSaveProfile: model.saveProfile,
          onSubmitOwner: model.submitOwner,
        ),
      ));
}

Future<void> _tap(WidgetTester tester, String key) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pumpAndSettle(const Duration(milliseconds: 100));
}

void main() {
  setUpAll(() async {
    Get.put<AppPreference>(_Pref());
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  group('checks (the server rechecks everything)', () {
    test('licence number: 4 to 30 letters, digits, space, dot, slash, dash', () {
      for (final ok in ['AB12', 'GA-2024/001.5', 'ab 12 cd', '  X123  ', 'A' * 30]) {
        expect(validateKycLicenceNumber(ok), isNull, reason: ok);
      }
      for (final bad in [null, '', 'AB1', '-AB12', 'AB#12', 'A' * 31, 'éé12']) {
        expect(validateKycLicenceNumber(bad), 'kyc_error_licence_number', reason: '$bad');
      }
      expect(kycCleanLicenceNumber('  ab   12  '), 'ab 12');
    });

    test('date of birth: real YYYY-MM-DD day, not before 1900, not in the future', () {
      expect(validateKycBirthDate('1990-05-01', today: _today), isNull);
      expect(validateKycBirthDate('2026-11-23', today: _today), isNull);
      expect(validateKycBirthDate('2026-11-24', today: _today), 'kyc_error_birth_date_future');
      for (final bad in [null, '', '01/05/1990', '1990-02-30', '1990-13-01', '1899-12-31', '1990-5-1']) {
        expect(validateKycBirthDate(bad, today: _today), 'kyc_error_birth_date', reason: '$bad');
      }
    });

    test('the identity document needs its date of birth, the licence its number, the others neither', () {
      KycFormErrors form(String type, {String? number, String? birth}) => validateKycDocumentForm(
            typeCode: type,
            expiryMode: 'required',
            fileName: 'a.jpg',
            fileBytes: 10,
            expiresAt: '2030-01-01',
            documentNumber: number,
            birthDate: birth,
            today: _today,
          );
      expect(form('national_id').birthDate, 'kyc_error_birth_date');
      expect(form('national_id', birth: '1990-05-01').isValid, isTrue);
      expect(form('driving_licence').number, 'kyc_error_licence_number');
      expect(form('driving_licence', number: 'AB123456').isValid, isTrue);
      expect(form('legal_rep_id').isValid, isTrue);
    });

    test('expiry date follows the mode of the country: required, optional, none', () {
      expect(validateKycExpiry(mode: 'required', value: ''), KycExpiryError.required);
      expect(validateKycExpiry(mode: 'optional', value: ''), isNull);
      expect(validateKycExpiry(mode: 'none', value: 'garbage'), isNull);
    });
  });

  group('states and steps', () {
    test('expired is its own state, shown as "Expired" in red', () {
      final view = kycStateView('expired');
      expect(view.titleKey, 'kyc_status_expired');
      expect(view.textKey, 'kyc_state_expired_text');
      expect(view.tone, KycTone.danger);
      expect(KycOverview.fromJson({'state': {'state': 'expired', 'missingTypeCodes': ['national_id']}}).state?.state, 'expired');
    });

    test('steps: validated 4, pending 3, anything else 2 (like the Web)', () {
      expect(kycStepIndex('validated'), 4);
      expect(kycStepIndex('pending'), 3);
      for (final state in ['incomplete', 'rejected', 'expired', null]) {
        expect(kycStepIndex(state), 2, reason: '$state');
      }
    });

    test('owner hint: choose the type first, then submit, nothing once certified', () {
      expect(kycOwnerHintKey(null), 'kyc_owner_choose_type');
      expect(kycOwnerHintKey(const KycProfileInfo(accountType: 'individual')), 'kyc_owner_submit_first');
      expect(kycOwnerHintKey(const KycProfileInfo(accountType: 'company', certifiedAt: '2026-11-20T10:00:00Z')), isNull);
    });

    test('the document reads number, date of birth and the "needs" flags of the server', () {
      final doc = KycDocumentInfo.fromJson({
        'id': 3,
        'documentNumber': 'AB123',
        'birthDate': '1990-05-01',
        'needsNumber': true,
        'needsBirthDate': false,
      })!;
      expect(doc.documentNumber, 'AB123');
      expect(doc.birthDate, '1990-05-01');
      expect(doc.needsNumber, isTrue);
      expect(doc.needsBirthDate, isFalse);
      expect(KycDocumentInfo.fromJson({'id': 4})!.needsNumber, isFalse);
    });
  });

  group('server messages', () {
    test('a KYC block is shown with the server message as is, the app text only without one', () {
      const message = 'Vous devez avoir au moins 18 ans pour réserver un véhicule.';
      final failure = KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.invalid, errorCode: 'renterUnderage', errorMessage: message));
      expect(failure.preferServerMessage, isTrue);
      expect(kycFailureText(failure), message);
      expect(kycBlockText(errorCode: 'kycExpiredRenter', errorMessage: ' Texte du serveur '), 'Texte du serveur');
      expect(kycBlockOf(errorCode: 'kycBirthDateRequired', errorMessage: null)?.key, 'kyc_block_birth_date');
      expect(kycBlockOf(errorCode: 'kycRequiredOwner')?.key, 'kyc_block_required_owner');
      expect(kycBlockOf(errorCode: 'somethingElse'), isNull);
    });

    test('number and date refusals of the server land under their field', () {
      final number = KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.invalid, errorCode: 'invalidLicenseNumber'));
      expect(number.textKey, 'kyc_error_licence_number');
      expect(number.field, 'number');
      final birth = KycFailure.fromCall(const KycCall<void>(kind: KycCallKind.invalid, errorCode: 'birthDateInFuture'));
      expect(birth.textKey, 'kyc_error_birth_date_future');
      expect(birth.field, 'birthDate');
    });
  });

  group('workflow', () {
    test('identity document: the date of birth is sent with the file', () async {
      final s = _Screen(const []);
      final result = await s.model.workflow.saveDocument(item: _req('national_id', 'to_complete'), file: _picked, expiresAt: '2030-01-01', birthDate: '1990-05-01');
      expect(result.ok, isTrue);
      expect(s.service.submitted.single['birthDate'], '1990-05-01');
      expect(s.service.submitted.single['documentNumber'], isNull);
    });

    test('identity document without a date: nothing is uploaded', () async {
      final s = _Screen(const []);
      final result = await s.model.workflow.saveDocument(item: _req('national_id', 'to_complete'), file: _picked, expiresAt: '2030-01-01');
      expect(result.formErrors?.birthDate, 'kyc_error_birth_date');
      expect(s.files.uploads, isEmpty);
    });

    test('licence: the number is cleaned and sent; a replacement keeps the date of birth on file', () async {
      final s = _Screen(const []);
      await s.model.workflow.saveDocument(item: _req('driving_licence', 'to_complete'), file: _picked, expiresAt: '2030-01-01', documentNumber: ' ga  123456 ');
      expect(s.service.submitted.single['documentNumber'], 'ga 123456');
      final identity = _req('national_id', 'rejected', document: const KycDocumentInfo(id: 9, status: 'rejected', birthDate: '1985-02-03'));
      await s.model.workflow.saveDocument(item: identity, file: _picked, expiresAt: '2031-01-01');
      expect(s.service.replaced.single['birthDate'], '1985-02-03');
    });

    test('the date or the number alone: checked, then saveBirthDate / saveLicenseNumber', () async {
      final s = _Screen(const []);
      expect((await s.model.workflow.saveBirthDate('2030-01-01')).formErrors?.birthDate, 'kyc_error_birth_date_future');
      expect((await s.model.workflow.saveLicenseNumber('x')).formErrors?.number, 'kyc_error_licence_number');
      expect(s.service.calls, isEmpty);
      expect((await s.model.workflow.saveBirthDate('1990-05-01')).ok, isTrue);
      expect((await s.model.workflow.saveLicenseNumber(' ab 123 ')).ok, isTrue);
      expect(s.service.calls, ['saveBirthDate:1990-05-01', 'saveLicenseNumber:ab 123']);
    });

    test('the expiry date is never sent when the mode is "none"', () async {
      final s = _Screen(const []);
      await s.model.workflow.saveDocument(item: _req('proof_of_address', 'not_provided', expiryMode: 'none'), file: _picked, expiresAt: '2030-01-01');
      expect(s.service.submitted.single['expiresAt'], isNull);
    });
  });

  group('cards', () {
    testWidgets('first deposit of the identity document asks the date of birth and sends it', (tester) async {
      final s = _Screen([_req('national_id', 'to_complete')]);
      await tester.pumpWidget(s.view());
      expect(find.text('Date de naissance *', findRichText: true), findsOneWidget);
      await _tap(tester, 'kyc-pick-national_id');
      await _tap(tester, 'kyc-date-national_id');
      await _tap(tester, 'kyc-save-national_id');
      expect(find.byKey(const ValueKey('kyc-birth-error')), findsOneWidget);
      expect(s.files.uploads, isEmpty);
      await _tap(tester, 'kyc-birth-national_id');
      expect(find.text(kycDisplayDate('1990-05-01', 'fr')), findsOneWidget);
      await _tap(tester, 'kyc-save-national_id');
      expect(s.service.submitted.single['birthDate'], '1990-05-01');
    });

    testWidgets('the licence asks its number; a refused number from the server shows under the field', (tester) async {
      final s = _Screen([_req('driving_licence', 'to_complete')]);
      s.service.documentAnswer = const KycCall(kind: KycCallKind.invalid, errorCode: 'invalidLicenseNumber');
      await tester.pumpWidget(s.view());
      expect(find.text('Numéro de permis de conduire *', findRichText: true), findsOneWidget);
      await _tap(tester, 'kyc-pick-driving_licence');
      await _tap(tester, 'kyc-date-driving_licence');
      await tester.enterText(find.byKey(const ValueKey('kyc-number-driving_licence')), 'AB123456');
      await _tap(tester, 'kyc-save-driving_licence');
      expect(s.service.submitted.single['documentNumber'], 'AB123456');
      expect(find.byKey(const ValueKey('kyc-number-error')), findsOneWidget);
    });

    testWidgets('a licence on file without number: the number alone, the document untouched', (tester) async {
      final s = _Screen([
        _req('driving_licence', 'approved', document: const KycDocumentInfo(id: 5, status: 'approved', effectiveStatus: 'approved', needsNumber: true)),
      ]);
      await tester.pumpWidget(s.view());
      expect(find.byKey(const ValueKey('kyc-save-number-note')), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-form-driving_licence')), findsNothing);
      await tester.enterText(find.byKey(const ValueKey('kyc-number-driving_licence')), ' GA 2024 ');
      await _tap(tester, 'kyc-save-number');
      expect(s.service.calls.first, 'saveLicenseNumber:GA 2024');
      expect(s.files.uploads, isEmpty);
      expect(find.text('Votre information a été enregistrée.'), findsOneWidget);
    });

    testWidgets('an identity document on file without date: the date alone', (tester) async {
      final s = _Screen([
        _req('national_id', 'approved', document: const KycDocumentInfo(id: 6, status: 'approved', effectiveStatus: 'approved', needsBirthDate: true)),
      ]);
      await tester.pumpWidget(s.view());
      expect(find.byKey(const ValueKey('kyc-save-birth-note')), findsOneWidget);
      await _tap(tester, 'kyc-save-birth');
      expect(find.byKey(const ValueKey('kyc-birth-error')), findsOneWidget);
      await _tap(tester, 'kyc-birth-national_id');
      await _tap(tester, 'kyc-save-birth');
      expect(s.service.calls.first, 'saveBirthDate:1990-05-01');
    });

    testWidgets('number and date of birth on file are shown on the card', (tester) async {
      final s = _Screen([
        _req('national_id', 'approved', document: const KycDocumentInfo(id: 6, status: 'approved', birthDate: '1990-05-01')),
        _req('driving_licence', 'approved', document: const KycDocumentInfo(id: 7, status: 'approved', documentNumber: 'GA-778')),
      ]);
      await tester.pumpWidget(s.view());
      expect(find.text('Date de naissance : ${kycDisplayDate('1990-05-01', 'fr')}'), findsOneWidget);
      expect(find.text('Numéro de permis de conduire : GA-778'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-save-birth-note')), findsNothing);
    });

    testWidgets('expiry not applicable for the country: no date field', (tester) async {
      final s = _Screen([_req('legal_rep_id', 'to_complete', expiryMode: 'none')]);
      await tester.pumpWidget(s.view());
      expect(find.byKey(const ValueKey('kyc-date-legal_rep_id')), findsNothing);
      expect(find.text("Aucune date d'expiration n'est requise pour ce document."), findsOneWidget);
    });
  });

  group('screen', () {
    testWidgets('renter: four steps, expired state, booking block and folded help', (tester) async {
      final s = _Screen([_req('national_id', 'expired')], state: 'expired');
      await tester.pumpWidget(s.view());
      expect(find.byKey(const ValueKey('kyc-steps')), findsOneWidget);
      for (final label in ['Informations', 'Documents', 'En vérification', 'Validation']) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('Expiré')), findsOneWidget);
      expect(find.textContaining('Un document obligatoire a expiré'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-booking-blocked')), findsOneWidget);
      expect(find.text('Garantir la sécurité de tous les utilisateurs'), findsNothing);
      await _tap(tester, 'kyc-fold-why');
      expect(find.text('Garantir la sécurité de tous les utilisateurs'), findsOneWidget);
    });

    testWidgets('validated: no booking block; owner: hint to choose the type, no booking block', (tester) async {
      final s = _Screen(const [], state: 'validated');
      await tester.pumpWidget(s.view());
      expect(find.byKey(const ValueKey('kyc-booking-blocked')), findsNothing);
      await tester.pumpWidget(s.view(audience: 'owner', data: const KycOverview(audience: 'owner_individual', state: KycStateInfo(state: 'incomplete'))));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('kyc-owner-hint')), findsOneWidget);
      expect(find.textContaining('Choisissez votre type de compte'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-booking-blocked')), findsNothing);
    });

    testWidgets('return to the booking: banner and button', (tester) async {
      var back = 0;
      await tester.pumpWidget(_host(KycReturnBanner(onReturn: () => back++)));
      expect(find.text('Une fois vos documents envoyés, retournez à votre réservation en cours.'), findsOneWidget);
      await _tap(tester, 'kyc-return-booking');
      expect(back, 1);
    });

    test('the exit of the booking entry point tells whether the KYC was validated', () {
      expect(const KycExit(state: 'validated').isValidated, isTrue);
      expect(const KycExit(state: 'pending', backToBooking: true).isValidated, isFalse);
      expect(const KycExit().state, isNull);
    });
  });
}
