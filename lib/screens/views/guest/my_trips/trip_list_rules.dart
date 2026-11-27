// Pure rules of the trips / bookings lists and of the reservation detail (lot H, bloc H6).
// Same behaviour as GOZY-WEB `src/helpers/reservationListTabs.js`, `src/helpers/inspectionPresentation.js`
// (reservationStatusBadge, listInspectionLines, canCancelFromList, detailTabs) and
// `src/helpers/inspection/completion.js` (isReviewable). The server stays the source of the rules: the
// counters come from `tabCounts`, the cancellation and the review are checked again by the API.

import 'package:gozy/utils/inspection/inspection_rules.dart' show BadgeTone;

/// Renter / owner tabs: Toutes, À venir, En cours, Terminées, Litiges, Annulées (cancelled + declined + expired).
const List<String> tripListTabs = ['all', 'upcoming', 'in_progress', 'completed', 'dispute', 'cancelled'];

/// Page size of the lists (contract: 1 to 50).
const int tripListPageSize = 10;

const Map<String, String> _tabTextKeys = {
  'all': 'trip_tab_all',
  'upcoming': 'trip_tab_upcoming',
  'in_progress': 'trip_tab_in_progress',
  'completed': 'trip_tab_completed',
  'dispute': 'trip_tab_dispute',
  'cancelled': 'trip_tab_cancelled',
};

String tripTabTextKey(String tab) => _tabTextKeys[tab] ?? 'trip_tab_all';

/// Tab opened first: the former "Previous" entry opens "Terminées", everything else "Toutes".
int initialTripTabIndex({bool past = false}) => tripListTabs.indexOf(past ? 'completed' : 'all');

/// Server counters (`tabCounts` / `summaryCounts`, camelCase) -> counters by tab key. Never recomputed in the app.
Map<String, int> tripTabCountsFrom(dynamic payload) {
  int read(int? Function() getter) {
    try {
      return getter() ?? 0;
    } catch (_) {
      return 0;
    }
  }

  if (payload == null) return {for (final tab in tripListTabs) tab: 0};
  if (payload is Map) {
    int v(String key) => (payload[key] is num) ? (payload[key] as num).toInt() : 0;
    return {
      'all': v('all'),
      'upcoming': v('upcoming'),
      'in_progress': v('inProgress'),
      'completed': v('completed'),
      'dispute': v('dispute'),
      'cancelled': v('cancelled'),
    };
  }
  return {
    'all': read(() => payload.all as int?),
    'upcoming': read(() => payload.upcoming as int?),
    'in_progress': read(() => payload.inProgress as int?),
    'completed': read(() => payload.completed as int?),
    'dispute': read(() => payload.dispute as int?),
    'cancelled': read(() => payload.cancelled as int?),
  };
}

/// Fields of a reservation used by the rules (read from a GraphQL object or a map).
class TripSummary {
  const TripSummary({
    this.id = 0,
    this.reservationState,
    this.inspectionStatus,
    this.closureState,
    this.inspectionEnabled,
    this.checkinStatus,
    this.checkoutStatus,
    this.isCancelEnabled,
  });

  final int id;
  final String? reservationState;

  /// Derived global status sent by the API (`inspectionStatus`: upcoming, in_progress, to_validate,
  /// damage_declared, dispute, dispute_closed, completed, cancelled).
  final String? inspectionStatus;

  /// `closed` / `dispute_closed` once the return or the dispute is closed (the state may stay `approved`).
  final String? closureState;
  final bool? inspectionEnabled;
  final String? checkinStatus;
  final String? checkoutStatus;
  final bool? isCancelEnabled;

  String get state => (reservationState ?? '').toLowerCase();

  static T? _try<T>(T? Function() getter) {
    try {
      return getter();
    } catch (_) {
      return null;
    }
  }

  /// Reads a list row / detail result (GraphQL built value) or a map, without failing on a missing field.
  factory TripSummary.of(dynamic item) {
    if (item == null) return const TripSummary();
    if (item is Map) {
      final steps = item['inspectionSteps'];
      return TripSummary(
        id: item['id'] is int ? item['id'] as int : 0,
        reservationState: item['reservationState'] as String?,
        inspectionStatus: item['inspectionStatus'] as String?,
        closureState: item['closureState'] as String?,
        inspectionEnabled: item['inspectionEnabled'] as bool?,
        checkinStatus: steps is Map && steps['checkin'] is Map ? steps['checkin']['status'] as String? : null,
        checkoutStatus: steps is Map && steps['checkout'] is Map ? steps['checkout']['status'] as String? : null,
        isCancelEnabled: item['isCancelEnabled'] as bool?,
      );
    }
    final steps = _try<dynamic>(() => item.inspectionSteps);
    return TripSummary(
      id: _try<int>(() => item.id as int?) ?? 0,
      reservationState: _try<String>(() => item.reservationState as String?),
      inspectionStatus: _try<String>(() => item.inspectionStatus as String?),
      closureState: _try<String>(() => item.closureState as String?),
      inspectionEnabled: _try<bool>(() => item.inspectionEnabled as bool?),
      checkinStatus: _try<String>(() => steps?.checkin?.status as String?),
      checkoutStatus: _try<String>(() => steps?.checkout?.status as String?),
      isCancelEnabled: _try<bool>(() => item.isCancelEnabled as bool?),
    );
  }
}

const _closedStates = ['closed', 'dispute_closed'];

/// FINAL-I3: closed by both parties (or by the closure of its dispute) before the end date: the state stays `approved`.
bool isTripClosedEarly(TripSummary r) => r.state == 'approved' && _closedStates.contains(r.closureState);

/// RF38-RF40: a review is allowed for a completed rental or an `approved` one already closed.
bool isTripReviewable(TripSummary r) => r.state == 'completed' || isTripClosedEarly(r);

/// A dispute file exists (active or closed): the detail shows the "Litige" tab.
bool tripHasDispute(TripSummary r) => r.inspectionStatus == 'dispute' || r.inspectionStatus == 'dispute_closed';

/// Active dispute (the cancellation is refused by the server).
bool tripHasActiveDispute(TripSummary r) => r.inspectionStatus == 'dispute';

/// I4: "Annuler" only while the cancellation is possible: an approved reservation neither finished, closed nor in
/// a dispute. The server checks again and its `errorMessage` is shown when it refuses.
bool canCancelTrip(TripSummary r) {
  if (r.state != 'approved') return false;
  if (r.isCancelEnabled == false) return false;
  if (_closedStates.contains(r.closureState)) return false;
  return !['completed', 'dispute', 'dispute_closed', 'damage_declared'].contains(r.inspectionStatus);
}

/// Pill: text key + tone.
typedef TripBadge = ({String textKey, BadgeTone tone});

/// Rental status pill of the lists and of the detail header (Canva: À venir, En cours, Terminée, Clôturée, Litige).
/// Null: the existing label of the reservation state is kept (pending, declined, expired, cancelled).
TripBadge? tripStatusBadge(TripSummary r) {
  final state = r.state;
  if (['pending', 'declined', 'expired', 'cancelled'].contains(state) || state.contains('cancelled')) return null;
  final global = r.inspectionStatus;
  final closed = _closedStates.contains(r.closureState);
  if ((global == null || global.isEmpty) && state != 'completed' && !closed) return null;
  if (global == 'dispute') return (textKey: 'trip_status_dispute', tone: BadgeTone.danger);
  final finished = ['completed', 'dispute_closed'].contains(global) || closed;
  if (state == 'approved' && finished) return (textKey: 'trip_status_closed', tone: BadgeTone.success);
  if (finished || state == 'completed') return (textKey: 'trip_status_completed', tone: BadgeTone.success);
  if (['in_progress', 'to_validate', 'damage_declared'].contains(global)) {
    return (textKey: 'trip_status_in_progress', tone: BadgeTone.info);
  }
  return (textKey: 'trip_status_upcoming', tone: BadgeTone.warning);
}

bool _submitted(String? status) => status != null && status.isNotEmpty && status != 'draft' && status != 'not_done';

/// "États des lieux" lines of a row (Canva p11 / p18): departure then return. Null when the feature is off or the
/// reservation is not confirmed. The list has no `hasDamage`: a damage is read from the derived status.
List<TripBadge>? tripInspectionLines(TripSummary r) {
  if (r.inspectionEnabled != true) return null;
  if (!['approved', 'completed'].contains(r.state)) return null;
  final checkin = r.checkinStatus ?? 'not_done';
  final checkout = r.checkoutStatus ?? 'not_done';
  final TripBadge departure = switch (checkin) {
    'validated' => (textKey: 'trip_line_departure_validated', tone: BadgeTone.success),
    'changes_requested' => (textKey: 'trip_line_departure_changes', tone: BadgeTone.warning),
    'to_validate' => (textKey: 'trip_line_departure_to_validate', tone: BadgeTone.warning),
    _ => (textKey: 'trip_line_departure_pending', tone: BadgeTone.neutral),
  };
  final hasDamage = r.inspectionStatus == 'damage_declared' || tripHasDispute(r);
  final TripBadge back;
  if (checkout == 'contested') {
    back = (textKey: 'trip_line_return_contested', tone: BadgeTone.danger);
  } else if (_submitted(checkout) && hasDamage) {
    back = (textKey: 'trip_line_return_damage', tone: BadgeTone.danger);
  } else if (checkout == 'validated') {
    back = (textKey: 'trip_line_return_validated', tone: BadgeTone.success);
  } else if (checkout == 'to_validate') {
    back = (textKey: 'trip_line_return_to_validate', tone: BadgeTone.warning);
  } else {
    back = (textKey: 'trip_line_return_pending', tone: BadgeTone.neutral);
  }
  return [departure, back];
}

/// Tabs of the reservation detail (RF03): "Litige" only when a dispute file exists.
List<String> tripDetailTabs(TripSummary r) =>
    tripHasDispute(r) ? const ['details', 'inspections', 'dispute'] : const ['details', 'inspections'];

String tripDetailTabTextKey(String tab) => switch (tab) {
      'inspections' => 'trip_detail_tab_inspections',
      'dispute' => 'trip_detail_tab_dispute',
      _ => 'trip_detail_tab_details',
    };

/// Security deposit claim of the owner (former "Réclamer les dommages" entry), Web rule kept unchanged:
/// a deposit and a cancelled / completed reservation; label by claim status. Null: no entry.
String? ownerDepositClaimTextKey(dynamic item) {
  dynamic get(dynamic Function() f) {
    try {
      return f();
    } catch (_) {
      return null;
    }
  }

  final deposit = num.tryParse('${get(() => item.securityDeposit) ?? 0}') ?? 0;
  final state = '${get(() => item.reservationState) ?? ''}'.toLowerCase();
  if (deposit <= 0 || !['cancelled', 'completed'].contains(state)) return null;
  final claim = get(() => item.claimStatus);
  if (claim == 'pending' && get(() => item.cancellationStatus) == true) return 'claim';
  if (claim == 'requested') return 'requested';
  if (claim == 'approved') return 'approved';
  return null;
}
