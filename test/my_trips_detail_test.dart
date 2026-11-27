import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/screens/views/guest/my_trips/trip_detail/trip_detail_view.dart';
import 'package:gozy/screens/views/guest/my_trips/trip_widgets.dart';

class _Pref implements AppPreference {
  @override
  String? get appTheme => 'light';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _Profile {
  _Profile(this.firstName);
  final String firstName;
  String? picture;
}

class _Steps {
  _Steps(String? a, String? b)
      : checkin = _Step(a),
        checkout = _Step(b);
  final _Step checkin;
  final _Step checkout;
}

class _Step {
  _Step(this.status);
  final String? status;
}

class _Reservation {
  _Reservation({this.reservationState = 'approved', this.inspectionStatus, this.closureState, _Steps? steps})
      : inspectionSteps = steps ?? _Steps(null, null);
  int id = 42;
  String reservationState;
  String? inspectionStatus;
  String? closureState;
  bool inspectionEnabled = true;
  bool isCancelEnabled = true;
  String confirmationCode = '987654';
  String listTitle = 'Toyota RAV4';
  int dayDifference = 3;
  String checkIn = '1764547200000';
  String checkOut = '1764806400000';
  final _Steps inspectionSteps;
  final _Profile guestData = _Profile('Awa');
  final _Profile hostData = _Profile('Paul');
}

Widget _host(Widget child) => GetMaterialApp(locale: const Locale('fr'), home: Scaffold(body: child));

Widget _detail(_Reservation r, {bool review = false, bool disputeLoaded = false, VoidCallback? onCancel}) => _host(
      TripDetailView(
        reservation: r,
        inspectionsTab: const Text('INSPECTIONS'),
        disputeTab: const Text('DISPUTE'),
        disputeLoaded: disputeLoaded,
        canWriteReview: review,
        onWriteReview: () {},
        onCancel: onCancel ?? () {},
        onReceipt: () {},
        formatDate: (value) => 'date',
      ),
    );

void main() {
  setUpAll(() => Get.put<AppPreference>(_Pref()));

  // Tall screen: every card of a tab is built (the negative checks are meaningful).
  setUp(() {
    final view = TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.physicalSize = const Size(1200, 4000);
    view.devicePixelRatio = 1;
  });
  tearDown(() {
    final view = TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  group('detail tabs', () {
    testWidgets('Détails and États des lieux, no Litige without a dispute file', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'in_progress')));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-detail-tab-details')), findsOneWidget);
      expect(find.byKey(const ValueKey('trip-detail-tab-inspections')), findsOneWidget);
      expect(find.byKey(const ValueKey('trip-detail-tab-dispute')), findsNothing);
      expect(find.text('Détails de la réservation'), findsOneWidget);
      expect(find.text('États des lieux'), findsOneWidget);
      // cards
      expect(find.text('Véhicule'), findsOneWidget);
      expect(find.text('Locataire'), findsOneWidget);
      expect(find.text('Propriétaire'), findsOneWidget);
      expect(find.text('Awa'), findsOneWidget);
      expect(find.text('Réservation #42'), findsOneWidget);
      expect(find.text('3 jours'), findsOneWidget);
    });

    testWidgets('Litige tab when the reservation is in a dispute', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'dispute')));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-detail-tab-dispute')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('trip-detail-tab-dispute')));
      await tester.pumpAndSettle();
      expect(find.text('DISPUTE'), findsOneWidget);
    });

    testWidgets('Litige tab when the dispute file was loaded', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'damage_declared'), disputeLoaded: true));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-detail-tab-dispute')), findsOneWidget);
    });

    testWidgets('États des lieux tab shows the cards and the inspections body', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'in_progress')));
      await tester.tap(find.byKey(const ValueKey('trip-detail-tab-inspections')));
      await tester.pumpAndSettle();
      expect(find.text('INSPECTIONS'), findsOneWidget);
    });
  });

  group('review and cancellation', () {
    testWidgets('Clôturée: review allowed, cancellation hidden', (tester) async {
      await tester.pumpWidget(
          _detail(_Reservation(inspectionStatus: 'completed', closureState: 'closed'), review: true));
      await tester.pump();
      expect(find.text('Clôturée'), findsWidgets);
      expect(find.byKey(const ValueKey('trip-review-card')), findsOneWidget);
      expect(find.byKey(const ValueKey('trip-cancel')), findsNothing);
    });

    testWidgets('rental in progress: no review, cancellation shown', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'in_progress'), review: true));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-review-card')), findsNothing);
      expect(find.byKey(const ValueKey('trip-cancel')), findsOneWidget);
    });

    testWidgets('active dispute: cancellation hidden', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(inspectionStatus: 'dispute')));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-cancel')), findsNothing);
    });

    testWidgets('completed: review only when the server still has one to write', (tester) async {
      await tester.pumpWidget(_detail(_Reservation(reservationState: 'completed', inspectionStatus: 'completed')));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-review-card')), findsNothing);
      await tester.pumpWidget(
          _detail(_Reservation(reservationState: 'completed', inspectionStatus: 'completed'), review: true));
      await tester.pump();
      expect(find.byKey(const ValueKey('trip-review-card')), findsOneWidget);
      expect(find.text('Terminée'), findsWidgets);
    });
  });

  group('list pills', () {
    testWidgets('departure and return lines', (tester) async {
      await tester.pumpWidget(_host(TripInspectionLines(
          item: _Reservation(inspectionStatus: 'to_validate', steps: _Steps('validated', 'to_validate')))));
      expect(find.text('Départ validé'), findsOneWidget);
      expect(find.text('Retour à valider'), findsOneWidget);
    });

    testWidgets('damage and contested return', (tester) async {
      await tester.pumpWidget(_host(TripInspectionLines(
          item: _Reservation(inspectionStatus: 'damage_declared', steps: _Steps('validated', 'to_validate')))));
      expect(find.text('Dommage déclaré'), findsOneWidget);
      await tester.pumpWidget(_host(TripInspectionLines(
          item: _Reservation(inspectionStatus: 'dispute', steps: _Steps('validated', 'contested')))));
      expect(find.text('Contesté'), findsOneWidget);
    });

    testWidgets('nothing for a pending request', (tester) async {
      await tester.pumpWidget(_host(TripInspectionLines(item: _Reservation(reservationState: 'pending'))));
      expect(find.textContaining('Départ'), findsNothing);
    });

    testWidgets('status pill Clôturée', (tester) async {
      await tester.pumpWidget(
          _host(TripStatusPill(item: _Reservation(inspectionStatus: 'dispute_closed', closureState: 'dispute_closed'))));
      expect(find.text('Clôturée'), findsOneWidget);
      expect(tripStatusColorOf(_Reservation(reservationState: 'pending')), isNull);
    });
  });
}
