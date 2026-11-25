import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/screens/views/guest/my_trips/trip_list_rules.dart';
import 'package:gozy/screens/views/guest/my_trips/trip_texts_h6.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart' show BadgeTone;

TripSummary _r({
  String state = 'approved',
  String? global,
  String? closure,
  bool enabled = true,
  String? checkin,
  String? checkout,
  bool? cancelEnabled,
}) =>
    TripSummary.of({
      'id': 42,
      'reservationState': state,
      'inspectionStatus': global,
      'closureState': closure,
      'inspectionEnabled': enabled,
      'isCancelEnabled': cancelEnabled,
      'inspectionSteps': {
        'checkin': {'status': checkin},
        'checkout': {'status': checkout},
      },
    });

class _Counts {
  int? all = 12, upcoming = 3, inProgress = 2, completed = 4, dispute = 1, cancelled = 2;
}

class _Row {
  int id = 7;
  String reservationState = 'approved';
  String? inspectionStatus = 'in_progress';
  String? closureState;
  bool? inspectionEnabled = true;
  bool? isCancelEnabled = true;
  num securityDeposit = 0;
  String? claimStatus;
  bool? cancellationStatus;
}

File? _docsFile(String name) {
  for (final prefix in ['../Docs', '../../../../Docs']) {
    final file = File('$prefix/$name');
    if (file.existsSync()) return file;
  }
  return null;
}

void main() {
  group('tabs and counters', () {
    test('six tabs in the Web order, "Annulées" last', () {
      expect(tripListTabs, ['all', 'upcoming', 'in_progress', 'completed', 'dispute', 'cancelled']);
      expect(tripListTabs.map((t) => tripFallbackText(tripTabTextKey(t), languageCode: 'fr')).toList(),
          ['Toutes', 'À venir', 'En cours', 'Terminées', 'Litiges', 'Annulées']);
    });

    test('the former "Previous" entry opens "Terminées", otherwise "Toutes"', () {
      expect(tripListTabs[initialTripTabIndex()], 'all');
      expect(tripListTabs[initialTripTabIndex(past: true)], 'completed');
    });

    test('counters are read from the server payload, never recomputed', () {
      final counts = tripTabCountsFrom(_Counts());
      expect(counts, {'all': 12, 'upcoming': 3, 'in_progress': 2, 'completed': 4, 'dispute': 1, 'cancelled': 2});
      final sum = tripListTabs.skip(1).map((t) => counts[t]!).reduce((a, b) => a + b);
      expect(sum, counts['all']);
      expect(tripTabCountsFrom({'all': 5, 'inProgress': 5})['in_progress'], 5);
      expect(tripTabCountsFrom(null).values.every((v) => v == 0), isTrue);
    });

    test('tab label with its counter', () {
      expect(tripFallbackText('trip_tab_with_count', languageCode: 'fr', params: {'label': 'Annulées', 'count': '2'}),
          'Annulées (2)');
    });
  });

  group('rental status pill', () {
    test('pending / declined / expired / cancelled keep the label of the state', () {
      for (final state in ['pending', 'declined', 'expired', 'cancelled']) {
        expect(tripStatusBadge(_r(state: state, global: 'cancelled')), isNull, reason: state);
      }
    });

    test('Clôturée: approved + closureState closed / dispute_closed', () {
      expect(tripStatusBadge(_r(global: 'completed', closure: 'closed'))?.textKey, 'trip_status_closed');
      expect(tripStatusBadge(_r(global: 'dispute_closed', closure: 'dispute_closed'))?.textKey, 'trip_status_closed');
      // even before the derived status is refreshed
      expect(tripStatusBadge(_r(global: 'in_progress', closure: 'closed'))?.textKey, 'trip_status_closed');
      expect(tripFallbackText('trip_status_closed', languageCode: 'fr'), 'Clôturée');
    });

    test('completed reservation: Terminée (closed or not)', () {
      expect(tripStatusBadge(_r(state: 'completed', global: 'completed', closure: 'closed'))?.textKey,
          'trip_status_completed');
      expect(tripStatusBadge(_r(state: 'completed'))?.textKey, 'trip_status_completed');
    });

    test('dispute, in progress, upcoming', () {
      expect(tripStatusBadge(_r(global: 'dispute'))?.textKey, 'trip_status_dispute');
      expect(tripStatusBadge(_r(global: 'dispute'))?.tone, BadgeTone.danger);
      for (final g in ['in_progress', 'to_validate', 'damage_declared']) {
        expect(tripStatusBadge(_r(global: g))?.textKey, 'trip_status_in_progress', reason: g);
      }
      expect(tripStatusBadge(_r(global: 'upcoming'))?.textKey, 'trip_status_upcoming');
      expect(tripStatusBadge(_r()), isNull); // no derived status: the state label stays
    });
  });

  group('inspection lines of a row', () {
    String? dep(TripSummary r) => tripInspectionLines(r)?.first.textKey;
    String? ret(TripSummary r) => tripInspectionLines(r)?.last.textKey;

    test('nothing when the feature is off or the reservation is not confirmed', () {
      expect(tripInspectionLines(_r(enabled: false)), isNull);
      expect(tripInspectionLines(_r(state: 'pending')), isNull);
      expect(tripInspectionLines(_r(state: 'cancelled')), isNull);
    });

    test('departure', () {
      expect(dep(_r()), 'trip_line_departure_pending');
      expect(dep(_r(checkin: 'draft')), 'trip_line_departure_pending');
      expect(dep(_r(checkin: 'to_validate')), 'trip_line_departure_to_validate');
      expect(dep(_r(checkin: 'changes_requested')), 'trip_line_departure_changes');
      expect(dep(_r(checkin: 'validated')), 'trip_line_departure_validated');
    });

    test('return', () {
      expect(ret(_r()), 'trip_line_return_pending');
      expect(ret(_r(checkout: 'to_validate')), 'trip_line_return_to_validate');
      expect(ret(_r(checkout: 'validated', global: 'completed')), 'trip_line_return_validated');
      expect(ret(_r(checkout: 'to_validate', global: 'damage_declared')), 'trip_line_return_damage');
      expect(ret(_r(checkout: 'validated', global: 'dispute')), 'trip_line_return_damage');
      expect(ret(_r(checkout: 'contested', global: 'dispute')), 'trip_line_return_contested');
      // a draft with damage is private work in progress
      expect(ret(_r(checkout: 'draft', global: 'damage_declared')), 'trip_line_return_pending');
    });

    test('French texts of the Web', () {
      final fr = {
        'trip_line_departure_to_validate': 'Départ à valider',
        'trip_line_departure_validated': 'Départ validé',
        'trip_line_return_pending': 'Retour en attente',
        'trip_line_return_to_validate': 'Retour à valider',
        'trip_line_return_validated': 'Retour validé',
        'trip_line_return_damage': 'Dommage déclaré',
        'trip_line_return_contested': 'Contesté',
      };
      fr.forEach((key, text) => expect(tripFallbackText(key, languageCode: 'fr'), text));
    });
  });

  group('review, cancellation, dispute tab', () {
    test('review: completed, or approved and closed', () {
      expect(isTripReviewable(_r(state: 'completed')), isTrue);
      expect(isTripReviewable(_r(closure: 'closed')), isTrue);
      expect(isTripReviewable(_r(closure: 'dispute_closed')), isTrue);
      expect(isTripReviewable(_r()), isFalse);
      expect(isTripReviewable(_r(global: 'dispute')), isFalse);
      expect(isTripReviewable(_r(state: 'cancelled', closure: 'closed')), isFalse);
    });

    test('cancellation hidden after the closure or during a dispute', () {
      expect(canCancelTrip(_r(global: 'upcoming')), isTrue);
      expect(canCancelTrip(_r(global: 'in_progress')), isTrue);
      expect(canCancelTrip(_r(closure: 'closed')), isFalse);
      expect(canCancelTrip(_r(closure: 'dispute_closed')), isFalse);
      for (final g in ['completed', 'dispute', 'dispute_closed', 'damage_declared']) {
        expect(canCancelTrip(_r(global: g)), isFalse, reason: g);
      }
      expect(canCancelTrip(_r(state: 'completed')), isFalse);
      expect(canCancelTrip(_r(state: 'pending')), isFalse);
      expect(canCancelTrip(_r(cancelEnabled: false)), isFalse);
    });

    test('"Litige" tab only when a dispute file exists', () {
      expect(tripDetailTabs(_r()), ['details', 'inspections']);
      expect(tripDetailTabs(_r(global: 'damage_declared')), ['details', 'inspections']);
      expect(tripDetailTabs(_r(global: 'dispute')), ['details', 'inspections', 'dispute']);
      expect(tripDetailTabs(_r(global: 'dispute_closed', closure: 'dispute_closed')),
          ['details', 'inspections', 'dispute']);
    });

    test('reads a GraphQL-like row (dynamic fields)', () {
      final row = _Row()..closureState = 'closed';
      final summary = TripSummary.of(row);
      expect(summary.id, 7);
      expect(isTripClosedEarly(summary), isTrue);
      expect(summary.checkinStatus, isNull); // no inspectionSteps on the object: no failure
    });

    test('owner deposit claim entry keeps the Web rule', () {
      final row = _Row()
        ..reservationState = 'completed'
        ..securityDeposit = 100
        ..claimStatus = 'requested';
      expect(ownerDepositClaimTextKey(row), 'requested');
      row.securityDeposit = 0;
      expect(ownerDepositClaimTextKey(row), isNull);
      row
        ..securityDeposit = 50
        ..reservationState = 'approved';
      expect(ownerDepositClaimTextKey(row), isNull);
    });
  });

  group('texts', () {
    test('same keys in French and English, no "check-in" / "check-out" shown', () {
      expect(tripTextFr.keys.toSet(), tripTextEn.keys.toSet());
      for (final text in [...tripTextFr.values, ...tripTextEn.values]) {
        expect(text.toLowerCase().contains('check-in'), isFalse, reason: text);
        expect(text.toLowerCase().contains('check-out'), isFalse, reason: text);
      }
    });

    test('Docs/flutter-i18n-h6.json is in sync with the fallback texts', () {
      final file = _docsFile('flutter-i18n-h6.json');
      if (file == null) return;
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      expect(Map<String, String>.from(json['en'] as Map), tripTextEn);
      expect(Map<String, String>.from(json['fr'] as Map), tripTextFr);
    });

    test('days', () {
      expect(tripFallbackText('trip_days_other', languageCode: 'fr', params: {'count': '3'}), '3 jours');
    });
  });
}
