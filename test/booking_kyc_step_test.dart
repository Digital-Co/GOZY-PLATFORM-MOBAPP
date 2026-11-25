import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_logic.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_service.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_page.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_view.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_texts.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';

class _Pref implements AppPreference {
  @override
  String? get appTheme => 'light';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

KycRequirementInfo _req(String type, {String? status, String? display, int? id, String requirement = 'required'}) =>
    KycRequirementInfo(
      typeCode: type,
      requirement: requirement,
      displayStatus: display ?? status ?? 'to_complete',
      document: status == null
          ? null
          : KycDocumentInfo(id: id, typeCode: type, status: status, effectiveStatus: display ?? status),
    );

BookingKycModel _model(String state, {String? licence, String? identity, String? licenceDisplay}) =>
    BookingKycModel.fromOverview(KycOverview(
      state: KycStateInfo(state: state),
      requirements: [
        _req('driving_licence', status: licence, display: licenceDisplay, id: licence == null ? null : 11),
        _req('national_id', status: identity, id: identity == null ? null : 22),
      ],
    ));

class _MemoryStore implements PendingBookingStore {
  String? value;

  @override
  void clear() => value = null;

  @override
  String? read() => value;

  @override
  void write(String v) => value = v;
}

class _Gateway implements BookingKycGateway {
  _Gateway(this.next);

  BookingKycModel? next;
  final List<List<Object?>> notices = [];
  bool failNotify = false;

  @override
  Future<BookingKycModel?> loadRenterKyc() async => next;

  @override
  Future<void> notifyPendingBooking(int listId, String? startDate, String? endDate) async {
    notices.add([listId, startDate, endDate]);
    if (failNotify) throw Exception('network');
  }
}

Widget _host(Widget child, {Locale locale = const Locale('fr')}) => GetMaterialApp(
      locale: locale,
      home: Scaffold(body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: child)),
    );

void main() {
  setUpAll(() => Get.put<AppPreference>(_Pref()));

  group('order of the steps', () {
    test('photo → e-mail → KYC → information → payment', () {
      expect(nextBookingStep(hasProfilePhoto: false, emailConfirmed: false, kycPassed: false), BookingStep.profilePhoto);
      expect(nextBookingStep(hasProfilePhoto: true, emailConfirmed: false, kycPassed: false), BookingStep.emailVerification);
      expect(nextBookingStep(hasProfilePhoto: true, emailConfirmed: true, kycPassed: false), BookingStep.kyc);
      expect(nextBookingStep(hasProfilePhoto: true, emailConfirmed: true, kycPassed: true), BookingStep.information);
      expect(nextBookingStep(hasProfilePhoto: true, emailConfirmed: true, kycPassed: true, informationDone: true),
          BookingStep.payment);
      expect(BookingStep.values, [
        BookingStep.profilePhoto,
        BookingStep.emailVerification,
        BookingStep.kyc,
        BookingStep.information,
        BookingStep.payment,
      ]);
    });
  });

  group('KYC model', () {
    test('validated: skipped, continue enabled', () {
      final model = _model('validated', licence: 'approved', identity: 'approved');
      expect(model.validated, isTrue);
      expect(model.canContinue, isTrue);
    });

    test('missing documents: rows to add, continue disabled', () {
      final model = _model('incomplete', licence: 'submitted');
      expect(model.rows.map((r) => r.typeCode), ['driving_licence', 'national_id']);
      expect(model.rows[0].added, isTrue);
      expect(model.rows[1].added, isFalse);
      expect(model.allAdded, isFalse);
      expect(model.awaitingValidation, isFalse);
      expect(model.canContinue, isFalse);
    });

    test('both deposited, not validated: awaiting, continue disabled', () {
      final model = _model('pending', licence: 'submitted', identity: 'submitted');
      expect(model.awaitingValidation, isTrue);
      expect(model.canContinue, isFalse);
      expect(model.documentsSignature, '11,22');
    });

    test('refused or expired document is to add again', () {
      final refused = _model('rejected', licence: 'rejected', identity: 'submitted');
      expect(refused.rows[0].added, isFalse);
      expect(bookingKycRowHintKey(refused.rows[0]), 'bk_kyc_rejected');
      final expired = _model('expired', licence: 'approved', licenceDisplay: 'expired', identity: 'approved');
      expect(expired.rows[0].added, isFalse);
      expect(bookingKycRowHintKey(expired.rows[0]), 'bk_kyc_expired');
    });

    test('a type that is not required for the country is not asked', () {
      final model = BookingKycModel.fromOverview(KycOverview(
        state: const KycStateInfo(state: 'incomplete'),
        requirements: [_req('driving_licence', requirement: 'optional'), _req('national_id')],
      ));
      expect(model.askedRows.map((r) => r.typeCode), ['national_id']);
      expect(model.rows[0].added, isTrue);
    });
  });

  group('kept booking', () {
    final now = DateTime(2026, 11, 25, 10);

    test('keeps only the vehicle, days, times and option ids', () {
      final booking = PendingBooking.of(
        listId: 12,
        dates: [DateTime(2026, 12, 1), DateTime(2026, 12, 2), DateTime(2026, 12, 3)],
        startTime: '10:00 AM',
        endTime: '<script>',
        optionIds: [3, 1, 3, -2],
      )!;
      final raw = booking.encode(now: now);
      expect(raw, isNot(contains('script')));
      final back = PendingBooking.decode(raw, now: now)!;
      expect(back.listId, 12);
      expect(back.startDate, '2026-12-01');
      expect(back.endDate, '2026-12-03');
      expect(back.startTime, '10:00 AM');
      expect(back.endTime, isNull);
      expect(back.optionIds, [1, 3]);
      expect(back.datesToResume(today: now).length, 3);
    });

    test('kept 14 days, then forgotten', () {
      final raw = PendingBooking.of(listId: 5, dates: [DateTime(2026, 12, 1)])!.encode(now: now);
      expect(PendingBooking.decode(raw, now: now.add(const Duration(days: 14))), isNotNull);
      expect(PendingBooking.decode(raw, now: now.add(const Duration(days: 14, minutes: 1))), isNull);
      final store = _MemoryStore()..value = raw;
      expect(PendingBookingKeeper(store).read(now: now.add(const Duration(days: 15))), isNull);
      expect(store.value, isNull);
    });

    test('malformed values are refused', () {
      expect(PendingBooking.decode('nope', now: now), isNull);
      expect(PendingBooking.decode('{"listId":"1","at":1}', now: now), isNull);
      expect(PendingBooking.of(listId: null), isNull);
    });

    test('past days are not offered again', () {
      final booking = PendingBooking.of(listId: 5, dates: [DateTime(2026, 11, 20), DateTime(2026, 11, 22)])!;
      expect(booking.datesToResume(today: now), isEmpty);
    });

    test('resume link of the server', () {
      final link = pendingBookingFromResumePath('/cars/belle-voiture-42?startdate=2026-12-01&enddate=2026-12-04&options=7,9')!;
      expect(link.listId, 42);
      expect(link.startDate, '2026-12-01');
      expect(link.endDate, '2026-12-04');
      expect(link.optionIds, [7, 9]);
      expect(pendingBookingFromResumePath('/cars/42')!.hasDates, isFalse);
      expect(pendingBookingFromResumePath('https://evil.example/cars/42'), isNull);
      expect(pendingBookingFromResumePath('/user/verification'), isNull);
      final kept = PendingBooking.of(listId: 42, dates: [DateTime(2026, 12, 1)], startTime: '9:00')!;
      expect(pickBookingToResume(kept: kept, fromLink: link), same(kept));
      expect(pickBookingToResume(kept: PendingBooking.of(listId: 1)!, fromLink: link), same(link));
      expect(pickBookingToResume(kept: kept), same(kept));
    });
  });

  group('notifyKycPendingBooking', () {
    final booking = PendingBooking.of(listId: 12, dates: [DateTime(2026, 12, 1), DateTime(2026, 12, 3)]);

    test('called once per set of documents, only when both wait', () async {
      final gateway = _Gateway(null);
      final notifier = KycPendingNotifier(gateway.notifyPendingBooking);
      expect(await notifier.maybeNotify(_model('incomplete', licence: 'submitted'), booking), isFalse);
      final waiting = _model('pending', licence: 'submitted', identity: 'submitted');
      expect(await notifier.maybeNotify(waiting, booking), isTrue);
      expect(await notifier.maybeNotify(waiting, booking), isFalse);
      expect(gateway.notices, [
        [12, '2026-12-01', '2026-12-03']
      ]);
    });

    test('failure ignored', () async {
      final gateway = _Gateway(null)..failNotify = true;
      final notifier = KycPendingNotifier(gateway.notifyPendingBooking);
      expect(await notifier.maybeNotify(_model('pending', licence: 'submitted', identity: 'submitted'), booking), isTrue);
    });

    test('step state keeps the booking and tells GOZY once across reloads', () async {
      final gateway = _Gateway(_model('pending', licence: 'submitted', identity: 'submitted'));
      final store = _MemoryStore();
      final state = BookingKycStepState(
        gateway: gateway,
        keeper: PendingBookingKeeper(store),
        booking: booking,
        initial: _model('incomplete', licence: 'submitted'),
        notifier: KycPendingNotifier(gateway.notifyPendingBooking),
      );
      await state.shown();
      expect(store.value, isNotNull);
      expect(gateway.notices, isEmpty);
      await state.reload();
      await state.reload();
      expect(state.model.awaitingValidation, isTrue);
      expect(gateway.notices.length, 1);
    });
  });

  group('screen', () {
    testWidgets('missing document: Add / ✓ Added, Continue disabled', (tester) async {
      final added = <String>[];
      await tester.pumpWidget(_host(BookingKycStepView(
        model: _model('incomplete', licence: 'submitted'),
        onAdd: added.add,
        onContinue: () => fail('disabled'),
        onBack: () {},
      )));
      expect(find.text("Vérification d'identité"), findsOneWidget);
      expect(find.text('Permis de conduire'), findsOneWidget);
      expect(find.text("Carte d'identité ou passeport"), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-added-driving_licence')), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-add-national_id')), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-help')), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-back-to-cars')), findsNothing);
      final button = tester.widget<ElevatedButton>(find.byKey(const ValueKey('bk-kyc-continue')));
      expect(button.onPressed, isNull);
      await tester.tap(find.byKey(const ValueKey('bk-kyc-add-national_id')));
      expect(added, ['national_id']);
    });

    testWidgets('awaiting validation: message, Continue disabled, back to vehicles', (tester) async {
      var back = 0;
      await tester.pumpWidget(_host(BookingKycStepView(
        model: _model('pending', licence: 'submitted', identity: 'submitted'),
        onAdd: (_) {},
        onContinue: () {},
        onBack: () => back++,
      )));
      expect(find.textContaining('Vos documents sont en cours de vérification'), findsOneWidget);
      expect(tester.widget<ElevatedButton>(find.byKey(const ValueKey('bk-kyc-continue'))).onPressed, isNull);
      await tester.ensureVisible(find.text('Retour aux véhicules'));
      await tester.tap(find.text('Retour aux véhicules'));
      expect(back, 1);
    });

    testWidgets('validated: Continue enabled', (tester) async {
      var go = 0;
      await tester.pumpWidget(_host(BookingKycStepView(
        model: _model('validated', licence: 'approved', identity: 'approved'),
        onAdd: (_) {},
        onContinue: () => go++,
      ), locale: const Locale('en')));
      await tester.ensureVisible(find.byKey(const ValueKey('bk-kyc-continue')));
      await tester.tap(find.byKey(const ValueKey('bk-kyc-continue')));
      expect(go, 1);
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('page: Add opens the verification then reads the KYC again', (tester) async {
      final gateway = _Gateway(_model('pending', licence: 'submitted', identity: 'submitted'));
      var opened = 0;
      final state = BookingKycStepState(
        gateway: gateway,
        keeper: PendingBookingKeeper(_MemoryStore()),
        booking: PendingBooking.of(listId: 3, dates: [DateTime(2026, 12, 1)]),
        initial: _model('incomplete', licence: 'submitted'),
        notifier: KycPendingNotifier(gateway.notifyPendingBooking),
      );
      await tester.pumpWidget(GetMaterialApp(
        locale: const Locale('fr'),
        home: BookingKycStepPage(
          state: state,
          onContinue: () {},
          openVerification: () async => opened++,
          onBackToCars: () {},
        ),
      ));
      await tester.tap(find.byKey(const ValueKey('bk-kyc-add-national_id')));
      await tester.pumpAndSettle();
      expect(opened, 1);
      expect(find.byKey(const ValueKey('bk-kyc-added-national_id')), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-awaiting')), findsOneWidget);
      expect(gateway.notices.length, 1);
    });
  });

  group('payment banner', () {
    test('kind', () {
      expect(BookingKycBanner.kindOf(null), isNull);
      expect(BookingKycBanner.kindOf(_model('validated', licence: 'approved', identity: 'approved')), isNull);
      expect(BookingKycBanner.kindOf(_model('incomplete')), 'missing');
      expect(BookingKycBanner.kindOf(_model('pending', licence: 'submitted', identity: 'submitted')), 'pending');
      expect(BookingKycBanner.kindOf(null, serverRefused: true), 'missing');
    });

    testWidgets('missing with link, pending without, server message as is, hidden once validated', (tester) async {
      var go = 0;
      await tester.pumpWidget(_host(BookingKycBanner(model: _model('incomplete'), onGo: () => go++)));
      expect(find.byKey(const ValueKey('bk-kyc-banner-missing')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('bk-kyc-banner-link')));
      expect(go, 1);

      await tester.pumpWidget(_host(BookingKycBanner(model: _model('pending', licence: 'submitted', identity: 'submitted'), onGo: () {})));
      expect(find.byKey(const ValueKey('bk-kyc-banner-pending')), findsOneWidget);
      expect(find.byKey(const ValueKey('bk-kyc-banner-link')), findsNothing);

      await tester.pumpWidget(_host(const BookingKycBanner(serverMessage: 'Message exact du serveur.')));
      expect(find.text('Message exact du serveur.'), findsOneWidget);

      await tester.pumpWidget(_host(BookingKycBanner(model: _model('validated', licence: 'approved', identity: 'approved'))));
      expect(find.byKey(const ValueKey('bk-kyc-banner-missing')), findsNothing);
      expect(find.byKey(const ValueKey('bk-kyc-banner-pending')), findsNothing);
    });

    testWidgets('resume banner', (tester) async {
      var resumed = 0;
      await tester.pumpWidget(_host(PendingBookingResumeBanner(onResume: () => resumed++)));
      await tester.tap(find.text('Reprendre ma réservation'));
      expect(resumed, 1);
    });
  });

  test('every key has a French and an English text', () {
    expect(bookingKycTextFr.keys.toSet(), bookingKycTextEn.keys.toSet());
  });
}
