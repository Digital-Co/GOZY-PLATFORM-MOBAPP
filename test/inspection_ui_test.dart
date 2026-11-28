import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/resources/app_lang.dart' as lang;
import 'package:gozy/screens/views/inspection/inspection_dialogs.dart';
import 'package:gozy/screens/views/inspection/inspection_dispute_view.dart';
import 'package:gozy/screens/views/inspection/inspection_hub_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_views.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_texts.dart';
import 'package:gozy/utils/inspection/inspection_texts_h1.dart';
import 'package:intl/date_symbol_data_local.dart';

class _Pref implements AppPreference {
  @override
  String? get appTheme => 'light';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

Widget _host(Widget child, {String locale = 'fr'}) => GetMaterialApp(
      locale: Locale(locale),
      home: Scaffold(body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child)),
    );

InspectionRecord _record(Map<String, dynamic> extra) => InspectionRecord.fromJson({
      'id': 7,
      'reservationId': 42,
      'type': 'checkin',
      'status': 'to_validate',
      'version': 2,
      ...extra,
    })!;

DisputeRecord _dispute(Map<String, dynamic> extra) => DisputeRecord.fromJson({
      'id': 5,
      'reservationId': 42,
      'status': 'open',
      'version': 3,
      'openedByRole': 'host',
      'reasonCode': 'damage',
      'motive': 'Rayure sur le pare-choc',
      'isActive': true,
      'hasDeposit': false,
      'claimAmount': 25000,
      'currency': 'XAF',
      'createdAt': '2026-11-20T10:00:00Z',
      'timeline': [
        {'status': 'open', 'at': '2026-11-20T10:00:00Z'},
        {'status': 'in_review', 'at': null},
        {'status': 'closed', 'at': null},
      ],
      'statements': [],
      'decisions': [],
      ...extra,
    })!;

/// Docs/flutter-i18n-h1.json, from the repository or from a worktree.
File? _docsFile(String name) {
  for (final prefix in ['../Docs', '../../../../Docs']) {
    final file = File('$prefix/$name');
    if (file.existsSync()) return file;
  }
  return null;
}

Future<void> _tapKey(WidgetTester tester, String key) async {
  final finder = find.byKey(ValueKey(key));
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    Get.put<AppPreference>(_Pref());
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  group('texts', () {
    final param = RegExp(r'@[a-z]+');

    test('English and French have the same keys and the same parameters', () {
      expect(edlTextFr.keys.toSet(), edlTextEn.keys.toSet());
      for (final key in edlTextEn.keys) {
        expect(param.allMatches(edlTextFr[key]!).map((m) => m.group(0)).toSet(),
            param.allMatches(edlTextEn[key]!).map((m) => m.group(0)).toSet(),
            reason: key);
      }
    });

    test('every key used in the code has a text', () {
      final edl = <String>{};
      final insp = <String>{};
      for (final entity in Directory('lib').listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart') || entity.path.contains('__generated__')) continue;
        if (entity.path.endsWith('app_lang.dart') || entity.path.contains('inspection_texts')) continue;
        final source = entity.readAsStringSync();
        edl.addAll(RegExp(r"'(edl_[a-z0-9_]+)'").allMatches(source).map((m) => m.group(1)!));
        insp.addAll(RegExp(r"'(insp_[a-z0-9_]+)'").allMatches(source).map((m) => m.group(1)!));
      }
      expect(edl, isNotEmpty);
      for (final key in edl) {
        expect(edlTextEn.containsKey(key), isTrue, reason: 'missing text $key');
      }
      for (final key in insp) {
        expect(inspectionTextEn.containsKey(key), isTrue, reason: 'missing text $key');
      }
      // Every text (former insp_* and lot H edl_*) has its constant in app_lang.dart (lot H8).
      final constants = RegExp(r"const String (insp_[a-z0-9_]+) =\s*'\1';")
          .allMatches(File('lib/resources/app_lang.dart').readAsStringSync())
          .map((m) => m.group(1)!)
          .toSet();
      expect(constants, inspectionTextEn.keys.toSet());
      expect(lang.insp_close, 'insp_close');
      final edlConstants = RegExp(r"const String (edl_[a-z0-9_]+) =\s*'\1';")
          .allMatches(File('lib/resources/app_lang.dart').readAsStringSync())
          .map((m) => m.group(1)!)
          .toSet();
      expect(edlConstants, edlTextEn.keys.toSet());
    });

    test('vocabulary: never "check-in / check-out", never "Dossier en lecture seule"', () {
      final shown = <String, String>{...edlTextEn.map((k, v) => MapEntry('en:$k', v)), ...edlTextFr.map((k, v) => MapEntry('fr:$k', v))};
      // Former keys still displayed by the screens (photos, camera, uploads).
      for (final entity in Directory('lib/screens/views/inspection').listSync()) {
        if (entity is! File) continue;
        for (final m in RegExp(r"'(insp_[a-z0-9_]+)'").allMatches(entity.readAsStringSync())) {
          final key = m.group(1)!;
          shown['en:$key'] = inspectionTextEn[key] ?? '';
          shown['fr:$key'] = inspectionTextFr[key] ?? '';
        }
      }
      for (final entry in shown.entries) {
        expect(RegExp(r'check-?\s?(in|out)', caseSensitive: false).hasMatch(entry.value), isFalse, reason: entry.key);
        expect(entry.value.toLowerCase().contains('lecture seule'), isFalse, reason: entry.key);
        expect(entry.value.toLowerCase().contains('read only'), isFalse, reason: entry.key);
      }
    });

    test('the Docs i18n file is in sync with the fallback texts', () {
      final file = _docsFile('flutter-i18n-h1.json');
      if (file == null) return;
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      expect(Map<String, String>.from(json['en'] as Map), edlTextEn);
      expect(Map<String, String>.from(json['fr'] as Map), edlTextFr);
    });

    test('a missing translation shows the French or English fallback, never the raw key', () {
      expect(inspFallbackText('edl_yes_i_validate', languageCode: 'fr'), 'Oui, je valide');
      expect(inspFallbackText('edl_yes_i_validate', languageCode: 'de'), 'Yes, I validate');
      expect(inspFallbackText('edl_validated_on', languageCode: 'fr', params: {'date': '20 nov.'}), 'Validé le 20 nov.');
      expect(inspFallbackText('edl_disp_confirm_amicable', languageCode: 'fr'), "Confirmer l'accord amiable");
      expect(inspFallbackText('edl_banner_no_damage_title', languageCode: 'fr'), "Aucun dommage n'a été déclaré.");
      // former keys still resolve
      expect(inspFallbackText('insp_close', languageCode: 'fr'), inspectionTextFr['insp_close']);
    });
  });

  group('blocks', () {
    testWidgets('return without damage: no photo, "no damage", both validations with names and dates', (tester) async {
      await tester.pumpWidget(_host(InspectionBlockCard(
        type: inspectionTypeCheckout,
        guestName: 'Awa',
        hostName: 'Paul',
        record: _record({
          'type': 'checkout',
          'status': 'validated',
          'authorRole': 'host',
          'hasDamage': false,
          'comment': 'RAS',
          'validations': [
            {'role': 'guest', 'name': 'Awa', 'validatedAt': '2026-11-20T08:10:00Z'},
            {'role': 'host', 'name': 'Paul', 'validatedAt': '2026-11-20T08:00:00Z'},
          ],
        }),
      )));
      expect(find.text('Aucun dommage déclaré'), findsOneWidget);
      expect(find.text('Paul (Propriétaire)'), findsOneWidget);
      expect(find.textContaining('Photos ('), findsNothing);
      expect(find.text('Locataire : Awa'), findsOneWidget);
      expect(find.text('Propriétaire : Paul'), findsOneWidget);
      expect(find.textContaining('Validé le'), findsNWidgets(2));
      expect(find.text('Validé'), findsOneWidget);
    });

    testWidgets('pending validation is said, not hidden', (tester) async {
      await tester.pumpWidget(_host(InspectionBlockCard(
        type: inspectionTypeCheckin,
        guestName: 'Awa',
        hostName: 'Paul',
        record: _record({
          'comment': 'Rayure ancienne',
          'validations': [
            {'role': 'guest', 'name': 'Awa', 'validatedAt': '2026-11-20T08:10:00Z'},
          ],
        }),
      )));
      expect(find.text('Validation en attente'), findsOneWidget);
      expect(find.text('Rayure ancienne'), findsOneWidget);
      expect(find.text('Awa (Locataire)'), findsOneWidget);
    });

    testWidgets('an older return declared by the renter keeps its author', (tester) async {
      await tester.pumpWidget(_host(InspectionBlockCard(
        type: inspectionTypeCheckout,
        guestName: 'Awa',
        hostName: 'Paul',
        record: _record({'type': 'checkout', 'authorRole': 'guest', 'hasDamage': false}),
      )));
      expect(find.text('Awa (Locataire)'), findsOneWidget);
    });
  });

  group('departure', () {
    testWidgets('renter: one photo at least, then the comment is sent', (tester) async {
      String? sent;
      var count = 0;
      await tester.pumpWidget(_host(StatefulBuilder(
        builder: (context, setState) => CheckinDeclareForm(
          photos: TextButton(onPressed: () => setState(() => count++), child: const Text('add')),
          photoCount: count,
          onSubmit: (comment) => sent = comment,
        ),
      )));
      expect(find.text("Valider l'état des lieux aller"), findsOneWidget);
      await _tapKey(tester, 'edl-checkin-submit');
      expect(find.text('Ajoutez au moins une photo du véhicule.'), findsOneWidget);
      expect(sent, isNull);
      await tester.tap(find.text('add'));
      await tester.enterText(find.byKey(const ValueKey('edl-checkin-comment')).first, 'Rayure ancienne');
      await _tapKey(tester, 'edl-checkin-submit');
      expect(sent, 'Rayure ancienne');
    });

    testWidgets('renter: the correction asked by the owner is shown', (tester) async {
      await tester.pumpWidget(_host(CheckinDeclareForm(
        record: _record({
          'status': 'changes_requested',
          'changeRequest': {'comment': 'Ajoutez une photo du coffre'},
        }),
        photos: const SizedBox(),
        photoCount: 1,
        onSubmit: (_) {},
      )));
      expect(find.text('Correction demandée par le propriétaire'), findsOneWidget);
      expect(find.text('Ajoutez une photo du coffre'), findsOneWidget);
    });

    testWidgets('owner: each button only with its flag', (tester) async {
      var validated = false;
      await tester.pumpWidget(_host(CheckinReviewCard(
        record: _record({'canValidate': true, 'canRequestChanges': false, 'comment': 'RAS'}),
        onValidate: () => validated = true,
      )));
      expect(find.text('Oui, je valide'), findsOneWidget);
      expect(find.text('Demander une modification'), findsNothing);
      await _tapKey(tester, 'edl-validate');
      expect(validated, isTrue);

      await tester.pumpWidget(_host(CheckinReviewCard(record: _record({'canRequestChanges': true}))));
      await tester.pumpAndSettle();
      expect(find.text('Oui, je valide'), findsNothing);
      expect(find.text('Demander une modification'), findsOneWidget);
    });

    testWidgets('correction request: the comment is optional', (tester) async {
      String? result = 'unset';
      await tester.pumpWidget(_host(Builder(
        builder: (context) => TextButton(onPressed: () async => result = await askChangeRequest(context), child: const Text('open')),
      )));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Correction attendue (facultatif)'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('edl-change-request-send')));
      await tester.pumpAndSettle();
      expect(result, '');
    });
  });

  group('return', () {
    testWidgets('owner: the damage question must be answered', (tester) async {
      bool? answer;
      await tester.pumpWidget(_host(CheckoutQuestionCard(onContinue: (value) => answer = value)));
      expect(find.text('Y a-t-il des dommages à déclarer sur le véhicule ?'), findsOneWidget);
      await _tapKey(tester, 'edl-continue');
      expect(find.text('Répondez à la question sur les dommages.'), findsOneWidget);
      expect(answer, isNull);
      await _tapKey(tester, 'edl-damage-no');
      await _tapKey(tester, 'edl-continue');
      expect(answer, isFalse);
    });

    testWidgets('owner, no damage: no photo grid, optional comment', (tester) async {
      String? sent;
      await tester.pumpWidget(_host(CheckoutNoDamageForm(onSubmit: (c) => sent = c, onChangeAnswer: () {})));
      expect(find.byKey(const ValueKey('edl-claim')), findsNothing);
      await _tapKey(tester, 'edl-submit-no-damage');
      expect(sent, '');
      expect(find.text('Valider le retour sans dommage'), findsOneWidget);
    });

    testWidgets('owner, damage: mandatory description, valid optional amount', (tester) async {
      DamageDeclaration? sent;
      await tester.pumpWidget(_host(CheckoutDamageForm(
        photos: const SizedBox(),
        photoCount: 1,
        currency: 'XAF',
        onSubmit: (d) => sent = d,
        onChangeAnswer: () {},
      )));
      expect(find.text('Montant réclamé (facultatif)'), findsOneWidget);
      await _tapKey(tester, 'edl-declare-damage');
      expect(find.text('Décrivez le dommage.'), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('edl-damage-description')).first, 'Rayure arrière');
      await tester.enterText(find.byKey(const ValueKey('edl-claim')).first, '-3');
      await _tapKey(tester, 'edl-declare-damage');
      expect(find.text('Veuillez saisir un montant valide (0 ou plus).'), findsOneWidget);
      expect(sent, isNull);
      await tester.enterText(find.byKey(const ValueKey('edl-claim')).first, '25 000');
      await _tapKey(tester, 'edl-declare-damage');
      expect(sent!.description, 'Rayure arrière');
      expect(sent!.claim, '25 000');
    });

    testWidgets('renter: validate or contest, each with its flag, never an amount', (tester) async {
      var contested = false;
      await tester.pumpWidget(_host(CheckoutReviewCard(
        record: _record({
          'type': 'checkout',
          'authorRole': 'host',
          'hasDamage': true,
          'damageDescription': 'Rayure arrière',
          'canValidate': true,
          'canContest': true,
        }),
        disputeActive: true,
        onContest: () => contested = true,
      )));
      expect(find.text('État des lieux retour déclaré par le propriétaire'), findsOneWidget);
      expect(find.text('Le propriétaire déclare un dommage au retour.'), findsOneWidget);
      expect(find.text('Oui, je valide'), findsOneWidget);
      expect(find.text('Contester le retour'), findsOneWidget);
      expect(find.byKey(const ValueKey('edl-claim')), findsNothing);
      await _tapKey(tester, 'edl-contest');
      expect(contested, isTrue);

      await tester.pumpWidget(_host(CheckoutReviewCard(
        record: _record({'type': 'checkout', 'authorRole': 'host', 'hasDamage': false, 'canValidate': true}),
      )));
      await tester.pumpAndSettle();
      expect(find.text("Aucun dommage n'a été déclaré."), findsOneWidget);
      expect(find.text('Contester le retour'), findsNothing);
    });

    testWidgets('contest: the motive is mandatory, no amount field', (tester) async {
      String? motive;
      await tester.pumpWidget(_host(ContestForm(
        record: _record({'type': 'checkout', 'authorRole': 'host', 'hasDamage': true}),
        photos: const Text('evidence grid'),
        onSubmit: (m) => motive = m,
        onBack: () {},
      )));
      expect(find.text('Vous contestez le dommage déclaré par le propriétaire.'), findsOneWidget);
      expect(find.text('Les photos sont facultatives.'), findsOneWidget);
      expect(find.byKey(const ValueKey('edl-claim')), findsNothing);
      await _tapKey(tester, 'edl-send-contest');
      expect(find.text('Le motif de la contestation est obligatoire.'), findsOneWidget);
      expect(motive, isNull);
      await tester.enterText(find.byKey(const ValueKey('edl-contest-motive')).first, 'Rayure déjà présente au départ');
      await _tapKey(tester, 'edl-send-contest');
      expect(motive, 'Rayure déjà présente au départ');
    });
  });

  group('dispute', () {
    testWidgets('open file without deposit: chronology, details, claimed amount, single confirm button for the renter',
        (tester) async {
      var confirmed = 0;
      await tester.pumpWidget(_host(DisputeView(
        dispute: _dispute({
          'canConfirmAmicable': true,
          'canRequestIntervention': true,
          'amicableAgreement': {'pending': true, 'hostName': 'Paul', 'hostConfirmedAt': '2026-11-21T09:00:00Z'},
        }),
        viewerRole: 'guest',
        hostName: 'Paul',
        guestName: 'Awa',
        onConfirm: () async => confirmed++,
        onIntervention: (_) async {},
      )));
      for (final status in ['Ouvert', "En cours d'examen", 'Clôturé']) {
        expect(find.text(status), findsWidgets, reason: status);
      }
      expect(find.text('Absence de caution'), findsWidgets);
      expect(find.text('Rayure sur le pare-choc'), findsOneWidget);
      expect(find.byKey(const ValueKey('edl-disp-claim')), findsOneWidget);
      expect(find.textContaining('25'), findsWidgets);
      expect(find.text("Confirmer l'accord amiable"), findsOneWidget);
      expect(find.text('Accord amiable trouvé'), findsNothing);
      expect(find.byKey(const ValueKey('edl-disp-confirm-mention')), findsOneWidget);
      expect(find.text("Demander l'intervention de GOZY"), findsOneWidget);
      await _tapKey(tester, 'edl-disp-confirm');
      expect(find.byKey(const ValueKey('edl-disp-amicable-dialog')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('edl-disp-amicable-dialog-confirm')));
      await tester.pumpAndSettle();
      expect(confirmed, 1);
    });

    testWidgets('owner: "Accord amiable trouvé" with its flag only, no button without flags', (tester) async {
      await tester.pumpWidget(_host(DisputeView(
        dispute: _dispute({'canProposeAmicable': true, 'hasDeposit': true, 'depositAmount': 50000}),
        viewerRole: 'host',
        onPropose: () async {},
      )));
      expect(find.text('Accord amiable trouvé'), findsOneWidget);
      expect(find.text("Confirmer l'accord amiable"), findsNothing);
      expect(find.text("Demander l'intervention de GOZY"), findsNothing);
      expect(find.byKey(const ValueKey('edl-disp-deposit')), findsOneWidget);
      expect(find.text('Absence de caution'), findsNothing);
    });

    testWidgets('intervention: the renter never types an amount, the owner may', (tester) async {
      InterventionRequest? sent;
      Future<void> open(String role) async {
        await tester.pumpWidget(_host(DisputeView(
          dispute: _dispute({'canRequestIntervention': true}),
          viewerRole: role,
          onIntervention: (r) async => sent = r,
        )));
        await tester.pumpAndSettle();
        await _tapKey(tester, 'edl-disp-intervention');
      }

      await open('guest');
      expect(find.byKey(const ValueKey('edl-disp-intervention-claim')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('edl-disp-intervention-send')));
      await tester.pumpAndSettle();
      expect(sent!.claimAmount, isNull);

      await open('host');
      expect(find.byKey(const ValueKey('edl-disp-intervention-claim')), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('edl-disp-intervention-claim')).first, '30000');
      await tester.tap(find.byKey(const ValueKey('edl-disp-intervention-send')));
      await tester.pumpAndSettle();
      expect(sent!.claimAmount, 30000);
    });

    testWidgets('closed file: decision, no action, no "read only" mention', (tester) async {
      await tester.pumpWidget(_host(DisputeView(
        dispute: _dispute({
          'status': 'closed',
          'isActive': false,
          'readOnly': true,
          'outcome': 'amicable',
          'closedByRole': 'guest',
          'canConfirmAmicable': true,
          'amicableAgreement': {
            'hostName': 'Paul',
            'hostConfirmedAt': '2026-11-21T09:00:00Z',
            'guestName': 'Awa',
            'guestConfirmedAt': '2026-11-21T10:00:00Z',
          },
          'timeline': [
            {'status': 'open', 'at': '2026-11-20T10:00:00Z'},
            {'status': 'closed', 'at': '2026-11-21T10:00:00Z'},
          ],
        }),
        viewerRole: 'guest',
        onConfirm: () async {},
      )));
      expect(find.byKey(const ValueKey('edl-disp-decision')), findsOneWidget);
      expect(find.text("Résolu à l'amiable"), findsWidgets);
      expect(find.text('Sans examen (accord amiable)'), findsOneWidget);
      expect(find.byKey(const ValueKey('edl-disp-resolve')), findsNothing);
      expect(find.text("Confirmer l'accord amiable"), findsNothing);
      expect(find.textContaining('lecture seule'), findsNothing);
    });
  });

  group('inspections screen', () {
    InspectionOutcome outcome(Map<String, dynamic>? inspection, {bool open = false}) => InspectionOutcome.fromJson({
          'status': 200,
          'viewerRole': 'host',
          'windowOpen': open,
          'inspection': inspection,
        });

    testWidgets('owner: departure to validate, return to declare, history', (tester) async {
      String? opened;
      await tester.pumpWidget(_host(ReservationInspectionsView(
        viewerRole: 'host',
        checkin: outcome({'id': 1, 'reservationId': 42, 'type': 'checkin', 'status': 'to_validate', 'version': 2, 'canValidate': true}),
        checkout: outcome(null, open: true),
        history: const [InspectionHistoryEntry(id: 1, action: 'submitted', inspectionType: 'checkin', actorRole: 'guest', actorName: 'Awa')],
        onOpenStep: (type) => opened = type,
        onOpenDispute: () {},
      )));
      expect(find.text("Valider l'état des lieux aller"), findsOneWidget);
      expect(find.text("Faire l'état des lieux retour"), findsOneWidget);
      expect(find.text('Historique'), findsOneWidget);
      await _tapKey(tester, 'edl-open-checkout');
      expect(opened, inspectionTypeCheckout);
    });

    testWidgets('a dispute adds its link; no form for a step without flags', (tester) async {
      var disputeOpened = false;
      await tester.pumpWidget(_host(ReservationInspectionsView(
        viewerRole: 'guest',
        checkin: outcome({'id': 1, 'reservationId': 42, 'type': 'checkin', 'status': 'validated', 'version': 3}),
        checkout: outcome({
          'id': 2,
          'reservationId': 42,
          'type': 'checkout',
          'status': 'contested',
          'version': 2,
          'hasDamage': true,
          'authorRole': 'host',
        }),
        dispute: _dispute({}),
        onOpenStep: (_) {},
        onOpenDispute: () => disputeOpened = true,
      )));
      expect(find.byKey(const ValueKey('edl-open-checkin')), findsNothing);
      expect(find.byKey(const ValueKey('edl-open-checkout')), findsNothing);
      expect(find.text('Un litige est ouvert.'), findsOneWidget);
      await _tapKey(tester, 'edl-open-dispute');
      expect(disputeOpened, isTrue);
    });
  });
}
