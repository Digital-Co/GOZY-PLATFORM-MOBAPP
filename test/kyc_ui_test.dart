import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_document_card.dart';
import 'package:gozy/widgets/kyc/kyc_owner_form.dart';
import 'package:gozy/widgets/kyc/kyc_verification_view.dart';
import 'package:gozy/widgets/kyc/vehicle_documents_body.dart';
import 'package:gozy/widgets/kyc/vehicle_documents_view.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'support/kyc_fakes.dart';

class _Pref implements AppPreference {
  static String theme = 'light';

  @override
  String? get appTheme => theme;

  @override
  String? get preferredCurrency => 'XAF';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

Widget _host(Widget child, {double textScale = 1.0, double width = 375, Locale locale = const Locale('fr')}) => GetMaterialApp(
      locale: locale,
      home: MediaQuery(
        data: MediaQueryData(size: Size(width, 800), textScaler: TextScaler.linear(textScale)),
        // The width is really constrained: an overflow at 320 pt must show here.
        child: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: width, child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child)),
          ),
        ),
      ),
    );

Future<KycPreviewResult> _preview(int id) async => KycPreviewResult.ok(Uint8List.fromList(kycTinyPng), 'image/png');

const _picked = KycPickedFile(path: '/tmp/cni.jpg', name: 'cni.jpg', bytes: 4000);

KycDocumentInfo _doc(
  String status, {
  int id = 1,
  String? effective,
  int? days,
  String? expiresAt,
  String? reason,
  String? comment,
  String? type = 'image/jpeg',
}) =>
    KycDocumentInfo(
      id: id,
      status: status,
      effectiveStatus: effective ?? status,
      daysLeft: days,
      expiresAt: expiresAt,
      rejectionReasonCode: reason,
      rejectionComment: comment,
      fileType: type,
    );

KycRequirementInfo _req(
  String type,
  String displayStatus, {
  KycDocumentInfo? document,
  KycDocumentInfo? replacement,
  String requirement = 'required',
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

/// A renter screen wired to the fakes (the same model as the app uses).
class _Renter {
  _Renter({KycOverview? overview, this.picker}) {
    service = FakeKycService()
      ..myKyc = () async => KycCall(kind: KycCallKind.success, data: this.overview);
    this.overview = overview ?? const KycOverview(audience: 'renter');
    files = FakeKycFiles();
    model = KycScreenModel(
      fetch: () => service.getMyKyc('renter'),
      workflow: KycWorkflow(service: service, files: files, clock: () => DateTime(2026, 11, 7)),
    );
    picker ??= FakeKycPicker(file: _picked);
  }

  late FakeKycService service;
  late FakeKycFiles files;
  late KycScreenModel model;
  late KycOverview overview;
  FakeKycPicker? picker;

  Widget card(KycRequirementInfo item, {bool vehicle = false}) => KycDocumentCard(
        key: ValueKey('c-${item.typeCode}'),
        item: item,
        onSave: model.saveDocument,
        picker: picker!,
        previewLoader: _preview,
        datePicker: (context, first, last) async => DateTime(2030, 6, 15),
        birthDatePicker: (context, initial, first, last) async => DateTime(1990, 5, 1),
        sourceChooser: (context) async => KycPickSource.files,
        onSaveBirthDate: model.saveBirthDate,
        onSaveNumber: model.saveLicenseNumber,
        disabled: model.busy,
        vehicle: vehicle,
        clock: () => DateTime(2026, 11, 7),
      );

  Widget view({double scale = 1.0, double width = 375}) => _host(
        ListenableBuilder(
          listenable: model,
          builder: (context, _) => KycVerificationView(
            audience: 'renter',
            overview: model.overview ?? overview,
            isLoading: false,
            cardBuilder: card,
            onRetry: () {},
            onSaveProfile: model.saveProfile,
            onSubmitOwner: model.submitOwner,
          ),
        ),
        textScale: scale,
        width: width,
      );
}

KycOverview _renter({required String state, required List<KycRequirementInfo> items}) =>
    KycOverview(audience: 'renter', state: KycStateInfo(state: state), requirements: items);

/// Scrolls to the control (the forms are long) then taps it.
Future<void> _tap(WidgetTester tester, String key) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pumpAndSettle(const Duration(milliseconds: 100));
}

void main() {
  setUpAll(() async {
    Get.put<AppPreference>(_Pref());
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  setUp(() => _Pref.theme = 'light');

  group('renter screen states', () {
    testWidgets('loading: skeletons, no full screen loader', (tester) async {
      await tester.pumpWidget(_host(KycVerificationView(
        audience: 'renter',
        overview: null,
        isLoading: true,
        cardBuilder: (_) => const SizedBox(),
        onRetry: () {},
        onSaveProfile: (_) async => const KycActionResult.ok(),
        onSubmitOwner: (_, __) async => const KycActionResult.ok(),
      )));
      expect(find.byKey(const ValueKey('kyc-retry')), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('error: message and a working retry; lost session: log in button instead', (tester) async {
      var retried = 0;
      var login = 0;
      Widget view(KycFailure? failure) => _host(KycVerificationView(
            audience: 'renter',
            overview: null,
            isLoading: false,
            loadFailure: failure,
            cardBuilder: (_) => const SizedBox(),
            onRetry: () => retried++,
            onLogin: () => login++,
            onSaveProfile: (_) async => const KycActionResult.ok(),
            onSubmitOwner: (_, __) async => const KycActionResult.ok(),
          ));
      await tester.pumpWidget(view(const KycFailure('kyc_error_offline')));
      expect(find.text('Vous semblez hors ligne. Vérifiez votre connexion et réessayez.'), findsOneWidget);
      await _tap(tester, 'kyc-retry');
      expect(retried, 1);
      await tester.pumpWidget(view(const KycFailure('kyc_error_login', sessionExpired: true)));
      expect(find.text('Votre session a expiré. Veuillez vous reconnecter.'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-retry')), findsNothing);
      await _tap(tester, 'kyc-login');
      expect(login, 1);
    });

    testWidgets('to complete: two cards with their required stars, forms ready to fill', (tester) async {
      final r = _Renter(overview: _renter(state: 'incomplete', items: [_req('national_id', 'to_complete'), _req('driving_licence', 'to_complete')]));
      await tester.pumpWidget(r.view());
      expect(find.text('À compléter'), findsWidgets);
      expect(find.text("Pièce d'identité *", findRichText: true), findsOneWidget);
      expect(find.text('Permis de conduire *', findRichText: true), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-form-national_id')), findsOneWidget);
      expect(find.text('JPG, PNG ou PDF (max. 5 Mo)'), findsNWidgets(2));
      // an expiry date is asked for both documents
      expect(find.byKey(const ValueKey('kyc-date-national_id')), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-date-driving_licence')), findsOneWidget);
    });

    testWidgets('submitted: "Soumis" on the card and "En vérification" in My KYC status', (tester) async {
      final r = _Renter(overview: _renter(state: 'pending', items: [
        _req('national_id', 'submitted', document: _doc('submitted', expiresAt: '2030-06-15')),
        _req('driving_licence', 'submitted', document: _doc('submitted', id: 2, expiresAt: '2028-08-20')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.text('Soumis'), findsNWidgets(2));
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('En vérification')), findsOneWidget);
      expect(find.textContaining('24 à 48'), findsOneWidget);
      expect(find.text("Date d'expiration : 15 juin 2030"), findsOneWidget);
    });

    testWidgets('rejected: status, readable reason, comment and a main "Replace" button on that document only', (tester) async {
      final r = _Renter(overview: _renter(state: 'rejected', items: [
        _req('national_id', 'rejected', document: _doc('rejected', reason: 'unreadable', comment: 'La photo est floue')),
        _req('driving_licence', 'approved', document: _doc('approved', id: 2, expiresAt: '2028-08-20')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.text('Refusé'), findsWidgets);
      expect(find.byKey(const ValueKey('kyc-rejection-note')), findsOneWidget);
      expect(find.textContaining('Le document est illisible'), findsOneWidget);
      expect(find.textContaining('La photo est floue'), findsOneWidget);
      expect(find.text('Remplacer ce document'), findsOneWidget);
      expect(find.text('Remplacer'), findsOneWidget); // the validated one: secondary action
      expect(find.text('Un document a été refusé. Remplacez uniquement le document refusé : les autres sont conservés.'), findsOneWidget);
      // the form of the refused document opens on tap
      expect(find.byKey(const ValueKey('kyc-form-national_id')), findsNothing);
      await _tap(tester, 'kyc-action-national_id');
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-form-national_id')), findsOneWidget);
    });

    testWidgets('an unknown refusal code reads "Other reason"', (tester) async {
      final r = _Renter(overview: _renter(state: 'rejected', items: [
        _req('national_id', 'rejected', document: _doc('rejected', reason: 'brand_new_code')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.textContaining('Autre motif'), findsOneWidget);
    });

    testWidgets('validated: "Validé", no banner, nothing blocked', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('national_id', 'approved', document: _doc('approved', expiresAt: '2030-06-15')),
        _req('driving_licence', 'approved', document: _doc('approved', id: 2, expiresAt: '2028-08-20')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.text('Validé'), findsNWidgets(3));
      expect(find.text('Votre identité a été vérifiée par GOZY.'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-expiry-banner')), findsNothing);
    });

    testWidgets('expires soon: banner with the days sent by the server, account not blocked', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('national_id', 'expiring_soon', document: _doc('approved', effective: 'expiring_soon', days: 13, expiresAt: '2026-11-20')),
        _req('driving_licence', 'approved', document: _doc('approved', id: 2, expiresAt: '2028-08-20')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-expiry-banner')), findsOneWidget);
      expect(find.text('Un document expire bientôt'), findsOneWidget);
      expect(find.text("Pièce d'identité : Expire dans 13 jours"), findsOneWidget);
      expect(find.text("Déposez un nouveau document pour le remplacer. Votre compte n'est pas bloqué."), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-expiry-notice')), findsOneWidget);
      // the badge of the card carries the same days, and the global status stays "Validé"
      expect(find.text('Expire dans 13 jours'), findsNWidgets(2));
      expect(find.byKey(const ValueKey('kyc-state-badge')), findsOneWidget);
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('Validé')), findsOneWidget);
    });

    testWidgets('expired: banner and alert, the KYC status stays what the server says', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('driving_licence', 'expired', document: _doc('approved', effective: 'expired', days: -3, expiresAt: '2026-11-04')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.text('Un document est expiré'), findsOneWidget);
      expect(find.text('Permis de conduire : Expiré le 4 nov. 2026'), findsOneWidget);
      expect(find.text('Expiré'), findsWidgets);
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('Validé')), findsOneWidget);
    });

    testWidgets('replacing a validated document: "the old one stays valid until the new one is validated"', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('national_id', 'approved', document: _doc('approved', expiresAt: '2030-06-15')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-keeps-old')), findsNothing);
      await _tap(tester, 'kyc-action-national_id');
      await _settle(tester);
      expect(find.text("L'ancien document reste valable jusqu'à validation du nouveau."), findsOneWidget);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-cancel-national_id')));
      await _tap(tester, 'kyc-cancel-national_id');
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-form-national_id')), findsNothing);
    });

    testWidgets('replacement waiting for review: the old document stays valid', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('national_id', 'approved',
            document: _doc('approved', expiresAt: '2030-06-15'), replacement: _doc('submitted', id: 9)),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-replacement-pending')), findsOneWidget);
      expect(find.text('Validé'), findsWidgets);
    });

    testWidgets('replacement refused: the reason is visible and the old document stays valid', (tester) async {
      final r = _Renter(overview: _renter(state: 'validated', items: [
        _req('national_id', 'approved',
            document: _doc('approved', expiresAt: '2030-06-15'),
            replacement: _doc('rejected', id: 9, reason: 'mismatch', comment: 'Le nom diffère')),
      ]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-replacement-refused')), findsOneWidget);
      expect(find.textContaining('Les informations ne correspondent pas à votre profil'), findsOneWidget);
      expect(find.textContaining('Le nom diffère'), findsOneWidget);
      expect(find.text('Validé'), findsWidgets); // the old document is still valid
      expect(find.text('Remplacer ce document'), findsOneWidget);
    });

    testWidgets('refreshing after an action: a discreet line, the data stays, no skeleton', (tester) async {
      final overview = _renter(state: 'pending', items: [_req('national_id', 'submitted', document: _doc('submitted', expiresAt: '2030-06-15'))]);
      Widget view(bool loading) => _host(KycVerificationView(
            audience: 'renter',
            overview: overview,
            isLoading: loading,
            cardBuilder: (item) => _Renter().card(item),
            onRetry: () {},
            onSaveProfile: (_) async => const KycActionResult.ok(),
            onSubmitOwner: (_, __) async => const KycActionResult.ok(),
          ));
      await tester.pumpWidget(view(true));
      await tester.pump();
      expect(find.byKey(const ValueKey('kyc-refreshing')), findsOneWidget);
      expect(find.text('Actualisation...'), findsOneWidget);
      expect(find.text('Soumis'), findsWidgets);
      await tester.pumpWidget(view(false));
      await tester.pump();
      expect(find.byKey(const ValueKey('kyc-refreshing')), findsNothing);
    });

    testWidgets('a missing status is flagged, not guessed', (tester) async {
      final r = _Renter(overview: const KycOverview(audience: 'renter', requirements: [KycRequirementInfo(typeCode: 'national_id', requirement: 'required')]));
      await tester.pumpWidget(r.view());
      await _settle(tester);
      expect(find.text('Statut indisponible'), findsWidgets);
    });

    testWidgets('image preview is read through the loader (private route), a PDF is a tile', (tester) async {
      final ids = <int>[];
      Future<KycPreviewResult> loader(int id) {
        ids.add(id);
        return _preview(id);
      }

      await tester.pumpWidget(_host(Column(children: [
        KycDocumentPreview(document: _doc('approved', id: 41), loader: loader),
        KycDocumentPreview(document: _doc('approved', id: 42, type: 'application/pdf'), loader: loader),
      ])));
      await _settle(tester);
      expect(ids, [41]);
      expect(find.byKey(const ValueKey('kyc-preview-image')), findsOneWidget);
      expect(find.text('PDF'), findsOneWidget);
    });
  });

  group('deposit and replacement from the card', () {
    testWidgets('empty form: the file and the required date are asked, nothing is sent', (tester) async {
      final r = _Renter(overview: _renter(state: 'incomplete', items: [_req('national_id', 'to_complete')]));
      await tester.pumpWidget(r.view());
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-national_id')));
      await _tap(tester, 'kyc-save-national_id');
      await _settle(tester);
      expect(find.text('Choisissez un fichier.'), findsOneWidget);
      expect(find.text("Saisissez la date d'expiration du document."), findsOneWidget);
      expect(r.files.uploads, isEmpty);
      expect(r.service.calls.where((c) => c == 'submitDocument'), isEmpty);
    });

    testWidgets('file + date + save: uploaded, submitted, then the list is read again from the server', (tester) async {
      final r = _Renter(overview: _renter(state: 'incomplete', items: [_req('national_id', 'to_complete')]));
      await tester.pumpWidget(r.view());
      await _tap(tester, 'kyc-pick-national_id');
      await _settle(tester);
      expect(find.text('cni.jpg'), findsOneWidget);
      await _tap(tester, 'kyc-date-national_id');
      await _settle(tester);
      await _tap(tester, 'kyc-birth-national_id');
      await _settle(tester);
      expect(find.text('15 juin 2030'), findsOneWidget);
      r.overview = _renter(state: 'pending', items: [_req('national_id', 'submitted', document: _doc('submitted', expiresAt: '2030-06-15'))]);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-national_id')));
      await _tap(tester, 'kyc-save-national_id');
      await _settle(tester);
      expect(r.files.uploads, ['cni.jpg']);
      expect(r.service.submitted.single['expiresAt'], '2030-06-15');
      expect(r.service.calls, ['submitDocument', 'getMyKyc:renter']);
      expect(find.text('Soumis'), findsWidgets);
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('En vérification')), findsOneWidget);
    });

    testWidgets('the card is disabled while the file is being sent', (tester) async {
      final gate = Completer<KycUploadResult>();
      final r = _Renter(overview: _renter(state: 'incomplete', items: [
        _req('national_id', 'to_complete'),
        _req('driving_licence', 'approved', document: _doc('approved', id: 2, expiresAt: '2028-08-20')),
      ]));
      r.model = KycScreenModel(
        fetch: () => r.service.getMyKyc('renter'),
        workflow: KycWorkflow(service: r.service, files: SlowKycFiles(gate), clock: () => DateTime(2026, 11, 7)),
      );
      await tester.pumpWidget(r.view());
      await _tap(tester, 'kyc-pick-national_id');
      await _settle(tester);
      await _tap(tester, 'kyc-date-national_id');
      await _settle(tester);
      await _tap(tester, 'kyc-birth-national_id');
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-national_id')));
      await _tap(tester, 'kyc-save-national_id');
      await tester.pump();
      // sending: the save button shows it and nothing can be tapped
      expect(find.text('Envoi en cours...'), findsOneWidget);
      KycButton button(String key) => tester.widget<KycButton>(find.byKey(ValueKey(key)));
      expect(button('kyc-save-national_id').busy, isTrue);
      expect(button('kyc-pick-national_id').onTap, isNull);
      final picks = r.picker!.calls;
      await tester.tap(find.byKey(const ValueKey('kyc-pick-national_id')), warnIfMissed: false);
      expect(r.picker!.calls, picks);
      // the other card cannot start a replacement meanwhile
      expect(button('kyc-action-driving_licence').onTap, isNull);
      gate.complete(const KycUploadResult.ok('9f2c0000000000000000000000000001.jpeg'));
      await _settle(tester);
      expect(button('kyc-action-driving_licence').onTap, isNotNull);
    });

    testWidgets('a refused file (too large) is explained under the file and nothing is sent', (tester) async {
      final r = _Renter(
        overview: _renter(state: 'incomplete', items: [_req('national_id', 'to_complete')]),
        picker: FakeKycPicker(error: const KycFileException(KycFileError.tooLarge)),
      );
      await tester.pumpWidget(r.view());
      await _tap(tester, 'kyc-pick-national_id');
      await _settle(tester);
      expect(find.text('Le fichier est trop volumineux (max. 5 Mo).'), findsOneWidget);
      expect(r.files.uploads, isEmpty);
    });

    testWidgets('server refusals: 413 and 415 under the file, 500 and offline in the form', (tester) async {
      final expected = {
        413: 'Le fichier est trop volumineux (max. 5 Mo).',
        415: "Ce type de fichier n'est pas accepté. Utilisez JPG, PNG ou PDF.",
        500: "Le serveur n'a pas pu traiter votre document. Veuillez réessayer plus tard.",
      };
      for (final entry in expected.entries) {
        final r = _Renter(overview: _renter(state: 'incomplete', items: [_req('national_id', 'to_complete')]));
        r.files.answer = KycUploadResult.failed(kycUploadFailureFor(entry.key), httpStatus: entry.key);
        await tester.pumpWidget(r.view());
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        await _tap(tester, 'kyc-date-national_id');
        await _settle(tester);
        await _tap(tester, 'kyc-birth-national_id');
        await _settle(tester);
        await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-national_id')));
        await _tap(tester, 'kyc-save-national_id');
        await _settle(tester);
        expect(find.text(entry.value), findsOneWidget, reason: '${entry.key}');
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('replacing a refused document calls replaceDocument and keeps the list in sync', (tester) async {
      final r = _Renter(overview: _renter(state: 'rejected', items: [
        _req('national_id', 'rejected', document: _doc('rejected', id: 41, reason: 'unreadable')),
      ]));
      await tester.pumpWidget(r.view());
      await _tap(tester, 'kyc-action-national_id');
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-pick-national_id')));
      await _tap(tester, 'kyc-pick-national_id');
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-date-national_id')));
      await _tap(tester, 'kyc-date-national_id');
      await _settle(tester);
      await _tap(tester, 'kyc-birth-national_id');
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-national_id')));
      await _tap(tester, 'kyc-save-national_id');
      await _settle(tester);
      expect(r.service.replaced.single['documentId'], 41);
      expect(r.service.calls, ['replaceDocument', 'getMyKyc:renter']);
    });

    testWidgets('the file button asks where the document comes from: photo library or files', (tester) async {
      final r = _Renter();
      final picker = FakeKycPicker(file: _picked);
      await tester.pumpWidget(_host(KycDocumentCard(
        item: _req('national_id', 'to_complete'),
        onSave: r.model.saveDocument,
        picker: picker,
        previewLoader: _preview,
      )));
      await _tap(tester, 'kyc-pick-national_id');
      await _settle(tester);
      expect(find.text('Photothèque'), findsOneWidget);
      expect(find.text('Fichiers (PDF ou image)'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('kyc-source-photos')));
      await _settle(tester);
      expect(picker.lastSource, KycPickSource.photos);
      expect(find.text('cni.jpg'), findsOneWidget);
      // leaving the sheet without a choice picks nothing
      final other = FakeKycPicker(file: _picked);
      await tester.pumpWidget(_host(KycDocumentCard(
        item: _req('driving_licence', 'to_complete'),
        onSave: r.model.saveDocument,
        picker: other,
        previewLoader: _preview,
      )));
      await _tap(tester, 'kyc-pick-driving_licence');
      await _settle(tester);
      await tester.tapAt(const Offset(10, 10));
      await _settle(tester);
      expect(other.calls, 0);
    });

    group('identity files do not linger on the phone', () {
      Future<_Renter> open(WidgetTester tester, {bool replacing = false}) async {
        final r = _Renter(
          overview: _renter(state: 'incomplete', items: [
            replacing ? _req('national_id', 'rejected', document: _doc('rejected', id: 41, reason: 'unreadable')) : _req('national_id', 'to_complete'),
          ]),
        );
        await tester.pumpWidget(r.view());
        if (replacing) await _tap(tester, 'kyc-action-national_id');
        await _settle(tester);
        return r;
      }

      Future<void> fill(WidgetTester tester) async {
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        await _tap(tester, 'kyc-date-national_id');
        await _settle(tester);
        await _tap(tester, 'kyc-birth-national_id');
        await _settle(tester);
      }

      testWidgets('after a successful send: the file is removed and the chooser cache cleared', (tester) async {
        final r = await open(tester);
        await fill(tester);
        await _tap(tester, 'kyc-save-national_id');
        await _settle(tester);
        expect(r.picker!.discarded.map((f) => f.path), ['/tmp/cni.jpg']);
        expect(r.picker!.clears, greaterThanOrEqualTo(1));
      });

      testWidgets('after a failed send: removed too, the user chooses again', (tester) async {
        final r = await open(tester);
        r.files.answer = KycUploadResult.failed(kycUploadFailureFor(500), httpStatus: 500);
        await fill(tester);
        await _tap(tester, 'kyc-save-national_id');
        await _settle(tester);
        expect(r.picker!.discarded.length, 1);
        expect(r.picker!.clears, greaterThanOrEqualTo(1));
        expect(find.text('cni.jpg'), findsNothing);
      });

      testWidgets('a form refused before any send keeps its file', (tester) async {
        final r = await open(tester);
        await _tap(tester, 'kyc-pick-national_id'); // no date: nothing is sent
        await _settle(tester);
        await _tap(tester, 'kyc-save-national_id');
        await _settle(tester);
        expect(r.picker!.discarded, isEmpty);
        expect(find.text('cni.jpg'), findsOneWidget);
      });

      testWidgets('choosing another file removes the previous one', (tester) async {
        final r = await open(tester);
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        r.picker!.file = const KycPickedFile(path: '/tmp/second.jpg', name: 'second.jpg', bytes: 10);
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        expect(r.picker!.discarded.map((f) => f.path), ['/tmp/cni.jpg']);
      });

      testWidgets('cancelling a replacement removes the chosen file', (tester) async {
        final r = await open(tester, replacing: true);
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        await _tap(tester, 'kyc-cancel-national_id');
        await _settle(tester);
        expect(r.picker!.discarded.length, 1);
      });

      testWidgets('leaving the screen removes the chosen file and clears the cache', (tester) async {
        final r = await open(tester);
        await _tap(tester, 'kyc-pick-national_id');
        await _settle(tester);
        await tester.pumpWidget(const SizedBox());
        expect(r.picker!.discarded.length, 1);
        expect(r.picker!.clears, 1);
      });
    });

    testWidgets('optional date (vehicle): saved without a date; "Other" asks for its nature first', (tester) async {
      final r = _Renter(overview: const KycOverview(audience: 'vehicle'));
      final insurance = _req('vehicle_insurance', 'not_provided', requirement: 'optional', expiryMode: 'optional');
      final other = _req('other', 'not_provided', requirement: 'optional', expiryMode: 'optional');
      await tester.pumpWidget(_host(Column(children: [r.card(insurance, vehicle: true), r.card(other, vehicle: true)])));
      expect(find.text('Facultatif'), findsWidgets);
      expect(
          find.descendant(of: find.byKey(const ValueKey('kyc-card-vehicle_insurance')), matching: find.textContaining(' *', findRichText: true)),
          findsNothing);
      // "Other": the nature is asked and required
      expect(find.byKey(const ValueKey('kyc-label-other')), findsOneWidget);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-other')));
      await _tap(tester, 'kyc-pick-other');
      await _settle(tester);
      await _tap(tester, 'kyc-save-other');
      await _settle(tester);
      expect(find.text('Saisissez la nature du document.'), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('kyc-label-other')), 'Vignette 2026');
      await _tap(tester, 'kyc-save-other');
      await _settle(tester);
      expect(r.service.submitted.single['customLabel'], 'Vignette 2026');
      // insurance without any date
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-pick-vehicle_insurance')));
      await _tap(tester, 'kyc-pick-vehicle_insurance');
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-save-vehicle_insurance')));
      await _tap(tester, 'kyc-save-vehicle_insurance');
      await _settle(tester);
      expect(r.service.submitted.last['typeCode'], 'vehicle_insurance');
      expect(r.service.submitted.last['expiresAt'], isNull);
    });

    testWidgets('a document without expiry mode none shows no date field', (tester) async {
      final r = _Renter(overview: const KycOverview(audience: 'owner'));
      await tester.pumpWidget(_host(r.card(_req('proof_of_address', 'not_provided', requirement: 'optional', expiryMode: 'none'))));
      expect(find.byKey(const ValueKey('kyc-date-proof_of_address')), findsNothing);
      expect(find.text("Aucune date d'expiration n'est requise pour ce document."), findsOneWidget);
    });
  });

  group('owner form', () {
    const countries = [KycCountry('GA', 'Gabon'), KycCountry('FR', 'France')];

    Widget form(KycOverview overview, {List<KycProfileDraft>? saved, List<(KycProfileDraft, bool)>? submitted, double scale = 1.0, double width = 375}) {
      return _host(
        KycOwnerForm(
          overview: overview,
          countries: countries,
          onSaveProfile: (draft) async {
            saved?.add(draft);
            return const KycActionResult.ok();
          },
          onSubmit: (draft, certified) async {
            submitted?.add((draft, certified));
            return const KycActionResult.ok();
          },
          cardBuilder: (item) => Text('card:${item.typeCode}'),
        ),
        textScale: scale,
        width: width,
      );
    }

    KycOverview owner({String? accountType, String audience = 'owner_individual', List<KycRequirementInfo> items = const []}) => KycOverview(
          audience: audience,
          profile: accountType == null ? null : KycProfileInfo(accountType: accountType),
          requirements: items,
        );

    testWidgets('independent owner: no company fields, the identity document asked, no payment method', (tester) async {
      await tester.pumpWidget(form(owner(accountType: 'individual', items: [_req('national_id', 'to_complete'), _req('proof_of_address', 'not_provided', requirement: 'optional', expiryMode: 'none')])));
      expect(find.text('Propriétaire indépendant'), findsOneWidget);
      expect(find.text('Entreprise / agence'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-field-companyName')), findsNothing);
      expect(find.text("Une pièce d'identité est obligatoire. Un justificatif de domicile est facultatif."), findsOneWidget);
      expect(find.text('card:national_id'), findsOneWidget);
      expect(find.text('card:proof_of_address'), findsOneWidget);
      for (final word in ['IBAN', 'Mobile Money', 'PayPal', 'paiement', 'Compte bancaire']) {
        expect(find.textContaining(word), findsNothing, reason: word);
      }
    });

    testWidgets('company: legal fields and the documents the server asks (RCCM without date)', (tester) async {
      await tester.pumpWidget(form(owner(accountType: 'company', audience: 'owner_company', items: [
        _req('company_registration', 'to_complete', expiryMode: 'none'),
        _req('legal_rep_id', 'to_complete'),
      ])));
      await _tap(tester, 'kyc-account-company');
      await tester.pump();
      for (final key in ['companyName', 'registrationNumber', 'headquartersAddress', 'legalRepName', 'legalRepRole', 'legalRepPhone', 'legalRepEmail']) {
        expect(find.byKey(ValueKey('kyc-field-$key')), findsOneWidget, reason: key);
      }
      expect(find.byKey(const ValueKey('kyc-registration-country')), findsOneWidget);
      expect(find.text('card:company_registration'), findsOneWidget);
      expect(find.text('card:legal_rep_id'), findsOneWidget);
    });

    testWidgets('changing the type of account asks to save before showing its documents', (tester) async {
      await tester.pumpWidget(form(owner(accountType: 'individual', items: [_req('national_id', 'to_complete')])));
      await _tap(tester, 'kyc-account-company');
      await tester.pump();
      expect(find.byKey(const ValueKey('kyc-save-first')), findsOneWidget);
      expect(find.text('card:national_id'), findsNothing);
    });

    testWidgets('no profile yet: the type of account is asked first', (tester) async {
      await tester.pumpWidget(form(owner()));
      expect(find.byKey(const ValueKey('kyc-save-first')), findsOneWidget);
      final submit = tester.widget<KycButton>(find.byKey(const ValueKey('kyc-submit-account')));
      expect(submit.onTap, isNull);
    });

    testWidgets('submit: needs the certification, then the missing company fields, then goes through', (tester) async {
      final r = _Renter();
      await tester.pumpWidget(_host(KycOwnerForm(
        overview: owner(accountType: 'company', audience: 'owner_company', items: [_req('company_registration', 'to_complete', expiryMode: 'none')]),
        countries: countries,
        onSaveProfile: r.model.saveProfile,
        onSubmit: r.model.submitOwner,
        cardBuilder: (item) => Text('card:${item.typeCode}'),
      )));
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-submit-account')));
      // 1. not certified: the app asks, the server is not called
      await _tap(tester, 'kyc-submit-account');
      await _settle(tester);
      expect(find.text('Veuillez certifier que les informations sont exactes.'), findsOneWidget);
      expect(r.service.calls, isEmpty);
      // 2. certified but the company fields are empty
      await _tap(tester, 'kyc-certify');
      await tester.pump();
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-submit-account')));
      await _tap(tester, 'kyc-submit-account');
      await _settle(tester);
      expect(find.text('Saisissez la raison sociale.'), findsOneWidget);
      expect(find.text("Saisissez le numéro d'immatriculation."), findsOneWidget);
      expect(find.text("Sélectionnez le pays d'enregistrement."), findsOneWidget);
      expect(find.text('Saisissez le nom du représentant légal.'), findsOneWidget);
      expect(r.service.calls, isEmpty);
      // 3. everything filled: profile saved as certified, then the completeness check
      await tester.enterText(find.byKey(const ValueKey('kyc-field-companyName')), 'Gozy Motors SARL');
      await tester.enterText(find.byKey(const ValueKey('kyc-field-registrationNumber')), 'RC-1234');
      await tester.enterText(find.byKey(const ValueKey('kyc-field-legalRepName')), 'Jean Dupont');
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-registration-country')));
      await _tap(tester, 'kyc-registration-country');
      await _settle(tester);
      await tester.tap(find.text('Gabon').last);
      await _settle(tester);
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-submit-account')));
      await _tap(tester, 'kyc-submit-account');
      await _settle(tester);
      expect(r.service.calls.take(2), ['saveProfile:company', 'submitKyc:owner_company']);
      expect(r.service.profileCertified, true);
      expect(find.text('Votre compte a été soumis. Notre équipe va vérifier vos documents.'), findsOneWidget);
    });

    testWidgets('the certification error comes from the workflow when the box is unchecked', (tester) async {
      final r = _Renter();
      await tester.pumpWidget(_host(KycOwnerForm(
        overview: owner(accountType: 'individual', items: [_req('national_id', 'to_complete')]),
        countries: countries,
        onSaveProfile: r.model.saveProfile,
        onSubmit: r.model.submitOwner,
        cardBuilder: (item) => Text('card:${item.typeCode}'),
      )));
      await tester.ensureVisible(find.byKey(const ValueKey('kyc-submit-account')));
      await _tap(tester, 'kyc-submit-account');
      await _settle(tester);
      expect(find.text('Veuillez certifier que les informations sont exactes.'), findsOneWidget);
      expect(r.service.calls, isEmpty);
    });

    testWidgets('layout: 320 pt wide and text scaled to 200 %, no overflow', (tester) async {
      await tester.pumpWidget(form(
        owner(accountType: 'company', audience: 'owner_company', items: [_req('company_registration', 'to_complete', expiryMode: 'none')]),
        scale: 2.0,
        width: 320,
      ));
      await _tap(tester, 'kyc-account-company');
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });

  group('vehicle documents', () {
    final slots = [
      _req('vehicle_registration', 'approved', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 1, expiresAt: '2028-01-01')),
      _req('vehicle_insurance', 'expired', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 2, effective: 'expired', days: -2, expiresAt: '2026-11-05')),
      _req('vehicle_inspection', 'expiring_soon', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 3, effective: 'expiring_soon', days: 5, expiresAt: '2026-11-12')),
      _req('other', 'not_provided', requirement: 'optional', expiryMode: 'optional'),
    ];

    testWidgets('badges per document: Valid, Expires in N days, Expired, Not provided, with the alerts and the button', (tester) async {
      var managed = 0;
      await tester.pumpWidget(_host(VehicleDocumentBadgesView(requirements: slots, onManage: () => managed++)));
      expect(find.text('Valide'), findsOneWidget);
      expect(find.text('Expire dans 5 jours'), findsOneWidget);
      expect(find.text('Expiré'), findsOneWidget);
      expect(find.text('Non fourni'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-vehicle-alert-vehicle_insurance')), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-vehicle-alert-vehicle_inspection')), findsOneWidget);
      expect(find.text('Assurance du véhicule : Expiré le 5 nov. 2026'), findsOneWidget);
      // information only: nothing says the listing is unpublished
      expect(find.textContaining('dépubli'), findsNothing);
      expect(find.textContaining('unpublish'), findsNothing);
      expect(find.text('Remplacer ou ajouter'), findsOneWidget);
      await _tap(tester, 'kyc-vehicle-manage');
      expect(managed, 1);
    });

    testWidgets('no document at all: "Add documents" and four "Not provided" badges', (tester) async {
      final none = [
        for (final type in ['vehicle_registration', 'vehicle_insurance', 'vehicle_inspection', 'other'])
          _req(type, 'not_provided', requirement: 'optional', expiryMode: 'optional'),
      ];
      await tester.pumpWidget(_host(VehicleDocumentBadgesView(requirements: none, onManage: () {})));
      expect(find.text('Non fourni'), findsNWidgets(4));
      expect(find.text('Ajouter des documents'), findsOneWidget);
    });

    testWidgets('the creation block: optional, four slots, continue without any document', (tester) async {
      final none = KycOverview(audience: 'vehicle', requirements: [
        for (final type in ['vehicle_registration', 'vehicle_insurance', 'vehicle_inspection', 'other'])
          _req(type, 'not_provided', requirement: 'optional', expiryMode: 'optional'),
      ]);
      final r = _Renter(overview: none);
      await tester.pumpWidget(_host(VehicleDocumentsView(
        overview: none,
        isLoading: false,
        onRetry: () {},
        cardBuilder: (item) => r.card(item, vehicle: true),
      )));
      expect(find.text('Documents du véhicule (facultatif)'), findsOneWidget);
      expect(find.text('Carte grise', findRichText: true), findsOneWidget);
      expect(find.text('Assurance du véhicule', findRichText: true), findsOneWidget);
      expect(find.text('Visite technique', findRichText: true), findsOneWidget);
      expect(find.text('Autre document', findRichText: true), findsOneWidget);
      expect(find.text('Vous pouvez continuer sans aucun document et les ajouter plus tard depuis Mes véhicules.'), findsOneWidget);
      // the only required field is the nature of an "Other" document, never a document itself
      expect(find.textContaining(' *', findRichText: true), findsOneWidget);
      expect(find.textContaining('Nature du document', findRichText: true), findsOneWidget);
    });

    testWidgets('an expired document: badge and alert on the card, nothing is blocked or hidden', (tester) async {
      final overview = KycOverview(audience: 'vehicle', requirements: slots);
      final r = _Renter(overview: overview);
      await tester.pumpWidget(_host(VehicleDocumentsView(
        overview: overview,
        isLoading: false,
        onRetry: () {},
        cardBuilder: (item) => r.card(item, vehicle: true),
      )));
      await _settle(tester);
      expect(find.text('Un document est expiré'), findsOneWidget);
      expect(find.text('Valide'), findsOneWidget);
      expect(find.byKey(const ValueKey('kyc-replacement-refused')), findsNothing);
      // every slot can still be replaced
      expect(find.text('Remplacer'), findsNWidgets(3));
    });

    testWidgets('the badges of a list card come from the server and are cached; a failure hides them', (tester) async {
      VehicleDocumentBadgeCache.clear();
      final service = FakeKycService();
      await tester.pumpWidget(_host(VehicleDocumentBadges(listId: 7, service: _ListingService(slots))));
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-vehicle-badges')), findsOneWidget);
      expect(VehicleDocumentBadgeCache.read(7), isNotNull);
      // a second card for the same vehicle does not ask again
      final counting = _ListingService(slots);
      await tester.pumpWidget(_host(VehicleDocumentBadges(listId: 7, service: counting)));
      await _settle(tester);
      expect(counting.listingCalls, 0);
      // failure: nothing shown, no exception
      VehicleDocumentBadgeCache.clear();
      await tester.pumpWidget(_host(VehicleDocumentBadges(listId: 8, service: _ListingService(null))));
      await _settle(tester);
      expect(find.byKey(const ValueKey('kyc-vehicle-badges')), findsNothing);
      expect(service.calls, isEmpty);
    });
  });

  group('layout, scale and theme', () {
    KycOverview crowded() => _renter(state: 'rejected', items: [
          _req('national_id', 'rejected',
              document: _doc('rejected', reason: 'mismatch', comment: 'Le nom sur la pièce ne correspond pas au nom du compte, merci de renvoyer une photo complète et lisible.')),
          _req('driving_licence', 'expiring_soon',
              document: _doc('approved', id: 2, effective: 'expiring_soon', days: 13, expiresAt: '2026-11-20'),
              replacement: _doc('rejected', id: 3, reason: 'unreadable', comment: 'Photo floue')),
        ]);

    for (final entry in {'iPhone SE (320 pt)': 320.0, '375 pt': 375.0}.entries) {
      for (final scale in [1.0, 1.3, 2.0]) {
        testWidgets('${entry.key}, text x$scale: no overflow, no exception', (tester) async {
          final r = _Renter(overview: crowded());
          await tester.pumpWidget(r.view(scale: scale, width: entry.value));
          await _settle(tester);
          expect(tester.takeException(), isNull);
          // the page never scrolls sideways: every card fits in the width
          for (final type in ['national_id', 'driving_licence']) {
            final box = tester.getRect(find.byKey(ValueKey('kyc-card-$type')));
            expect(box.left, greaterThanOrEqualTo(0));
            expect(box.right, lessThanOrEqualTo(entry.value));
          }
          await _tap(tester, 'kyc-action-national_id');
          await _settle(tester);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('vehicle badges and documents: 320 pt, text x2.0, no overflow', (tester) async {
      final slots = [
        _req('vehicle_registration', 'approved', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 1, expiresAt: '2028-01-01')),
        _req('vehicle_insurance', 'expired', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 2, effective: 'expired', days: -2, expiresAt: '2026-11-05')),
        _req('vehicle_inspection', 'expiring_soon', requirement: 'optional', expiryMode: 'optional', document: _doc('approved', id: 3, effective: 'expiring_soon', days: 5, expiresAt: '2026-11-12')),
        _req('other', 'not_provided', requirement: 'optional', expiryMode: 'optional'),
      ];
      await tester.pumpWidget(_host(VehicleDocumentBadgesView(requirements: slots, onManage: () {}), textScale: 2.0, width: 320));
      expect(tester.takeException(), isNull);
      final r = _Renter();
      final overview = KycOverview(audience: 'vehicle', requirements: slots);
      await tester.pumpWidget(_host(
        VehicleDocumentsView(overview: overview, isLoading: false, onRetry: () {}, cardBuilder: (item) => r.card(item, vehicle: true)),
        textScale: 2.0,
        width: 320,
      ));
      await _settle(tester);
      expect(tester.takeException(), isNull);
    });

    testWidgets('touch targets are at least 44 pt', (tester) async {
      final r = _Renter(overview: crowded());
      await tester.pumpWidget(r.view());
      await _settle(tester);
      for (final key in ['kyc-action-national_id', 'kyc-action-driving_licence']) {
        final size = tester.getSize(find.byKey(ValueKey(key)));
        expect(size.height, greaterThanOrEqualTo(44), reason: key);
        expect(size.width, greaterThanOrEqualTo(44), reason: key);
      }
    });

    testWidgets('dark mode: the screen renders and the tone colors change', (tester) async {
      final r = _Renter(overview: crowded());
      _Pref.theme = 'light';
      await tester.pumpWidget(r.view());
      await _settle(tester);
      final light = [for (final t in KycTone.values) kycToneColor(t)];
      _Pref.theme = 'dark';
      await tester.pumpWidget(r.view());
      await _settle(tester);
      final dark = [for (final t in KycTone.values) kycToneColor(t)];
      expect(tester.takeException(), isNull);
      expect(find.text('Refusé'), findsWidgets);
      expect(dark, isNot(light));
    });

    testWidgets('English fallback texts when the language is English', (tester) async {
      final r = _Renter(overview: _renter(state: 'pending', items: [_req('national_id', 'submitted', document: _doc('submitted', expiresAt: '2030-06-15'))]));
      await tester.pumpWidget(_host(
        ListenableBuilder(
          listenable: r.model,
          builder: (context, _) => KycVerificationView(
            audience: 'renter',
            overview: r.overview,
            isLoading: false,
            cardBuilder: r.card,
            onRetry: () {},
            onSaveProfile: r.model.saveProfile,
            onSubmitOwner: r.model.submitOwner,
          ),
        ),
        locale: const Locale('en'),
      ));
      await _settle(tester);
      expect(find.descendant(of: find.byKey(const ValueKey('kyc-state-badge')), matching: find.text('Under review')), findsOneWidget);
      expect(find.text('Submitted'), findsOneWidget);
      expect(kycText('kyc_retry'), 'Try again');
    });
  });
}

class _ListingService extends FakeKycService {
  _ListingService(this.requirements);
  final List<KycRequirementInfo>? requirements;
  int listingCalls = 0;

  @override
  Future<KycCall<KycOverview>> getListingDocuments(int listId) async {
    listingCalls++;
    final list = requirements;
    if (list == null) return const KycCall.network();
    return KycCall(kind: KycCallKind.success, data: KycOverview(audience: 'vehicle', requirements: list));
  }
}
