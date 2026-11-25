import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/push/push_target.dart';

// Payload of GOZY-API / GOZY-WEB `notify` (libs/inspection.js): ids are strings.
Map<String, dynamic> reservationPush(String action, {String hostId = '10', String guestId = '20'}) => {
      'screenType': 'trips',
      'actionType': action,
      'reservationId': '345',
      'listId': '7',
      'hostId': hostId,
      'guestId': guestId,
      'senderId': '10',
      'userName': 'Jean',
      'messageContent': '',
      'title': 't',
      'message': 'm',
    };

void main() {
  test('step constants match the inspection models', () {
    expect(pushInspectionCheckin, inspectionTypeCheckin);
    expect(pushInspectionCheckout, inspectionTypeCheckout);
  });

  group('inspection, dispute and reminder pushes', () {
    // actionType → (screen, step)
    const cases = <String, (PushKind, String?)>{
      'inspectionCheckinToValidate': (PushKind.inspectionStep, 'checkin'),
      'inspectionCheckinValidated': (PushKind.inspections, null),
      'inspectionCheckoutToValidate': (PushKind.inspectionStep, 'checkout'),
      'inspectionDamageDeclared': (PushKind.inspectionStep, 'checkout'),
      'inspectionCheckoutValidated': (PushKind.inspections, null),
      'inspectionChangesRequested': (PushKind.inspections, null),
      'inspectionDisputeOpened': (PushKind.dispute, null),
      'disputeAmicableProposed': (PushKind.dispute, null),
      'disputeAmicableConfirmed': (PushKind.dispute, null),
      'disputeInterventionRequested': (PushKind.dispute, null),
      'disputeInReview': (PushKind.dispute, null),
      'disputeClosed': (PushKind.dispute, null),
      'inspectionReminderStartRenter': (PushKind.inspectionStep, 'checkin'),
      'inspectionReminderStartOwner': (PushKind.inspectionStep, 'checkin'),
      'inspectionReminderEndSoonRenter': (PushKind.inspectionStep, 'checkout'),
      'inspectionReminderEndSoonOwner': (PushKind.inspectionStep, 'checkout'),
      'inspectionReminderEndNowRenter': (PushKind.inspectionStep, 'checkout'),
      'inspectionReminderEndNowOwner': (PushKind.inspectionStep, 'checkout'),
    };

    cases.forEach((action, expected) {
      test(action, () {
        final target = pushTargetOf(reservationPush(action), userId: '20');
        expect(target.kind, expected.$1);
        expect(target.inspectionType, expected.$2);
        expect(target.reservationId, 345);
        expect(target.opensReservationScreen, isTrue);
        expect(isInspectionPushAction(action), isTrue);
      });
    });

    test('reminders carry the role in their name', () {
      for (final when in ['Start', 'EndSoon', 'EndNow']) {
        // userId deliberately on the other side: the suffix wins.
        expect(pushTargetOf(reservationPush('inspectionReminder${when}Owner'), userId: '20').role, PushRole.owner);
        expect(pushTargetOf(reservationPush('inspectionReminder${when}Renter'), userId: '10').role, PushRole.renter);
      }
    });

    test('role from hostId / guestId against the signed-in user', () {
      expect(pushTargetOf(reservationPush('inspectionCheckoutToValidate'), userId: '20').role, PushRole.renter);
      expect(pushTargetOf(reservationPush('inspectionCheckinToValidate'), userId: '10').role, PushRole.owner);
      expect(pushTargetOf(reservationPush('disputeClosed'), userId: '99').role, isNull);
      expect(pushTargetOf(reservationPush('disputeClosed')).role, isNull);
    });

    test('integer ids are accepted too', () {
      final payload = reservationPush('disputeInReview')
        ..['reservationId'] = 345
        ..['hostId'] = 10;
      final target = pushTargetOf(payload, userId: '10');
      expect(target.reservationId, 345);
      expect(target.role, PushRole.owner);
    });

    test('without a reservation id it falls back to the reservation list', () {
      final payload = reservationPush('inspectionDamageDeclared')..remove('reservationId');
      final target = pushTargetOf(payload, userId: '20');
      expect(target.kind, PushKind.trips);
      expect(target.opensReservationScreen, isFalse);
    });
  });

  group('legacy pushes keep their behaviour', () {
    test('reservation pushes open the reservation list', () {
      for (final action in ['newBooking', 'preApproved', 'approved', 'declined', 'noHostPayout', 'completed']) {
        final target = pushTargetOf({...reservationPush(action), 'userType': 'owner'}, userId: '10');
        expect(target.kind, PushKind.trips, reason: action);
        expect(target.role, PushRole.owner, reason: action);
        expect(target.pastReservations, isFalse);
        expect(isInspectionPushAction(action), isFalse);
      }
    });

    test('cancellation opens the past reservations', () {
      final target = pushTargetOf({...reservationPush('cancelReservation'), 'userType': 'renter'});
      expect(target.kind, PushKind.trips);
      expect(target.role, PushRole.renter);
      expect(target.pastReservations, isTrue);
    });

    test('legacy trips role only comes from userType', () {
      expect(pushTargetOf(reservationPush('newBooking'), userId: '10').role, isNull);
    });

    test('messages', () {
      for (final action in ['newMessage', 'newEnquiry', 'preApproved']) {
        expect(pushTargetOf({'screenType': 'message', 'actionType': action, 'threadId': '4'}).kind, PushKind.message);
      }
    });

    test('listing approved / declined', () {
      expect(pushTargetOf({'listingStatus': 'approved', 'listId': '7', 'screenType': 'becomeahost'}).kind, PushKind.listing);
      expect(pushTargetOf({'listingStatus': 'declined', 'listId': '7'}).kind, PushKind.listing);
    });

    test('documents', () {
      for (final action in ['documentRejected', 'documentRequested', 'documentExpiring', 'documentApproved']) {
        expect(pushTargetOf({'screenType': 'documentVerification', 'actionType': action, 'resumePath': null}).kind,
            PushKind.documents, reason: action);
      }
    });

    test('unknown pushes go home', () {
      expect(pushTargetOf({'screenType': 'becomeahost', 'actionType': 'x'}).kind, PushKind.home);
      expect(pushTargetOf({}).kind, PushKind.home);
    });
  });

  group('KYC validated: "Reprendre ma réservation"', () {
    Map<String, dynamic> approved(String? path) => {
          'screenType': 'documentVerification',
          'userType': 'host',
          'actionType': 'documentApproved',
          'resumePath': path,
        };

    test('booking path with dates', () {
      final target = pushTargetOf(approved('/cars/12?startdate=2026-12-01&enddate=2026-12-04'));
      expect(target.kind, PushKind.resumeBooking);
      expect(target.resumePath, '/cars/12?startdate=2026-12-01&enddate=2026-12-04');
      final uri = Uri.parse(target.resumePath!);
      expect(uri.path.contains('/cars/'), isTrue);
      expect(int.tryParse(uri.pathSegments.last.split('-').last), 12);
    });

    test('slug path and past dates (no dates)', () {
      expect(pushTargetOf(approved('/cars/renault-clio-12')).kind, PushKind.resumeBooking);
      expect(pushTargetOf(approved('/cars/12')).resumePath, '/cars/12');
    });

    test('unsafe or other paths fall back to the documents', () {
      for (final path in ['https://evil.example/cars/12', '//evil/cars/1', '/cars/12?x=<script>', '/admin', '', null]) {
        expect(pushTargetOf(approved(path)).kind, PushKind.documents, reason: '$path');
      }
    });

    test('resume path only on documentApproved', () {
      expect(pushTargetOf({...approved('/cars/12'), 'actionType': 'documentRejected'}).kind, PushKind.documents);
    });
  });
}
