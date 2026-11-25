// Analysis of the push notification payloads (lot H, block H3). Pure: no
// Flutter, no GetX, so every `actionType` and its target is unit tested
// (test/push_target_test.dart). The navigation itself stays in
// splash.dart (`moveToFCMPage`), which dispatches on [PushTarget.kind].
//
// Payload of the reservation pushes (GOZY-API src/libs/inspection.js and
// GOZY-WEB src/libs/inspection.js `notify`, also used by the reminders cron
// and the admin decisions of the disputes):
//   { screenType: 'trips', actionType, reservationId, listId, hostId, guestId,
//     senderId, userName, messageContent: '', date, title, message }
// No `userType` and no inspection `type`: the role comes from the reminder
// suffix (…Renter / …Owner) or from hostId / guestId against the user.
// Payload of the document pushes (GOZY-WEB src/helpers/documentNotifications.js):
//   { screenType: 'documentVerification', actionType: 'documentApproved' | …,
//     resumePath: '/cars/12?startdate=…&enddate=…' | null, … }

/// Where a tapped notification leads.
enum PushKind {
  /// Owner listing approved / declined (`listingStatus`): final step of the listing.
  listing,

  /// "États des lieux" of the reservation (both steps, history).
  inspections,

  /// One inspection step: [PushTarget.inspectionType] = checkin (aller) / checkout (retour).
  inspectionStep,

  /// "Litige" of the reservation.
  dispute,

  /// Reservation list (legacy reservation pushes: new booking, cancellation…).
  trips,

  /// Message thread.
  message,

  /// "Reprendre ma réservation" after the admin validated the KYC: site path
  /// in [PushTarget.resumePath] (`/cars/{id}…` or `/user/verification`).
  resumeBooking,

  /// Documents / identity verification (other document pushes).
  documents,

  /// Anything else: home.
  home,
}

/// Role of the recipient in the reservation.
enum PushRole { owner, renter }

const String pushInspectionCheckin = 'checkin';
const String pushInspectionCheckout = 'checkout';

class PushTarget {
  final PushKind kind;
  final int? reservationId;
  final String? inspectionType;
  final PushRole? role;
  final String? resumePath;

  /// Legacy trips push about a cancellation: open the past reservations.
  final bool pastReservations;

  const PushTarget(this.kind,
      {this.reservationId, this.inspectionType, this.role, this.resumePath, this.pastReservations = false});

  /// Targets opened on a reservation screen of lot H (inspections, step, dispute).
  bool get opensReservationScreen =>
      reservationId != null &&
      (kind == PushKind.inspections || kind == PushKind.inspectionStep || kind == PushKind.dispute);

  @override
  String toString() =>
      'PushTarget($kind, reservation: $reservationId, type: $inspectionType, role: $role, resume: $resumePath)';
}

// actionType → screen of the reservation. Sources: pushNotificationContent
// (GOZY-API), inspectionService.js (submittedPush, requestInspectionChanges,
// PARTY_PUSH), inspectionAdmin.js (disputeInReview, disputeClosed),
// helpers/inspection/reminders.js (six reminders).
const Map<String, PushKind> _inspectionKinds = {
  // Renter declared the check-in: the owner validates it (legacy, still sent).
  'inspectionCheckinToValidate': PushKind.inspectionStep,
  'inspectionCheckinValidated': PushKind.inspections,
  // R4: check-out declared by the OWNER, sent to the RENTER who validates or contests.
  'inspectionCheckoutToValidate': PushKind.inspectionStep,
  'inspectionDamageDeclared': PushKind.inspectionStep,
  'inspectionCheckoutValidated': PushKind.inspections,
  // The payload does not say which step: the summary shows both.
  'inspectionChangesRequested': PushKind.inspections,
  'inspectionDisputeOpened': PushKind.dispute,
  'disputeAmicableProposed': PushKind.dispute,
  'disputeAmicableConfirmed': PushKind.dispute,
  'disputeInterventionRequested': PushKind.dispute,
  'disputeInReview': PushKind.dispute,
  'disputeClosed': PushKind.dispute,
  'inspectionReminderStartRenter': PushKind.inspectionStep,
  'inspectionReminderStartOwner': PushKind.inspectionStep,
  'inspectionReminderEndSoonRenter': PushKind.inspectionStep,
  'inspectionReminderEndSoonOwner': PushKind.inspectionStep,
  'inspectionReminderEndNowRenter': PushKind.inspectionStep,
  'inspectionReminderEndNowOwner': PushKind.inspectionStep,
};

const Map<String, String> _stepTypes = {
  'inspectionCheckinToValidate': pushInspectionCheckin,
  'inspectionCheckoutToValidate': pushInspectionCheckout,
  'inspectionDamageDeclared': pushInspectionCheckout,
  'inspectionReminderStartRenter': pushInspectionCheckin,
  'inspectionReminderStartOwner': pushInspectionCheckin,
  'inspectionReminderEndSoonRenter': pushInspectionCheckout,
  'inspectionReminderEndSoonOwner': pushInspectionCheckout,
  'inspectionReminderEndNowRenter': pushInspectionCheckout,
  'inspectionReminderEndNowOwner': pushInspectionCheckout,
};

/// True for the inspection, dispute and reminder pushes (they are not a
/// reservation status: the foreground handler must not write them as one).
bool isInspectionPushAction(dynamic actionType) => _inspectionKinds.containsKey(actionType?.toString());

String? _text(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty || text == 'null' ? null : text;
}

int? _int(dynamic value) => value is int ? value : int.tryParse(_text(value) ?? '');

/// Role of the recipient: reminder suffix, then hostId / guestId against
/// [userId], then the legacy `userType`.
PushRole? pushRoleOf(Map<String, dynamic> payload, {String? userId}) {
  final action = _text(payload['actionType']) ?? '';
  if (action.startsWith('inspectionReminder')) {
    if (action.endsWith('Owner')) return PushRole.owner;
    if (action.endsWith('Renter')) return PushRole.renter;
  }
  final me = _text(userId);
  if (me != null) {
    if (_text(payload['hostId']) == me) return PushRole.owner;
    if (_text(payload['guestId']) == me) return PushRole.renter;
  }
  switch (_text(payload['userType'])) {
    case 'owner':
      return PushRole.owner;
    case 'renter':
      return PushRole.renter;
  }
  return null;
}

/// Target of a tapped notification. [userId] = the signed-in user.
PushTarget pushTargetOf(Map<String, dynamic> payload, {String? userId}) {
  final screenType = _text(payload['screenType']);
  final action = _text(payload['actionType']);
  final listingStatus = _text(payload['listingStatus']);

  if (listingStatus == 'declined' || listingStatus == 'approved') return const PushTarget(PushKind.listing);

  final inspectionKind = _inspectionKinds[action];
  final reservationId = _int(payload['reservationId']);
  if (inspectionKind != null && reservationId != null) {
    return PushTarget(inspectionKind,
        reservationId: reservationId,
        inspectionType: _stepTypes[action],
        role: pushRoleOf(payload, userId: userId));
  }

  switch (screenType) {
    case 'trips':
      // Legacy `userType` only ('owner' / 'renter'): the old pushes keep their behaviour.
      final legacyRole = switch (_text(payload['userType'])) {
        'owner' => PushRole.owner,
        'renter' => PushRole.renter,
        _ => null,
      };
      return PushTarget(PushKind.trips,
          reservationId: reservationId, role: legacyRole, pastReservations: action == 'cancelReservation');
    case 'message':
      return const PushTarget(PushKind.message);
    case 'documentVerification':
      final resume = _text(payload['resumePath']);
      if (action == 'documentApproved' && resume != null && isSafeResumePath(resume)) {
        return PushTarget(PushKind.resumeBooking, resumePath: resume);
      }
      return const PushTarget(PushKind.documents);
  }
  return const PushTarget(PushKind.home);
}

/// Same rule as the site (GOZY-WEB helpers/kycPendingBooking.js
/// `resumeBookingPath`): a path of the site only, `/cars/{id}` with optional
/// dates, or the verification page. No scheme, no host.
bool isSafeResumePath(String path) =>
    path.length <= 255 &&
    (RegExp(r'^/cars/[A-Za-z0-9_-]+(\?[A-Za-z0-9=&,%._:-]*)?$').hasMatch(path) || path == '/user/verification');
