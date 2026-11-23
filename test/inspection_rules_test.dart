import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';

Map<String, dynamic> _json({
  String type = inspectionTypeCheckin,
  String status = statusToValidate,
  int version = 2,
  String? authorRole,
  bool? hasDamage,
  String? comment,
  String? description,
  List<Map<String, dynamic>> photos = const [],
  Map<String, bool> flags = const {},
  List<Map<String, dynamic>> validations = const [],
  Map<String, dynamic>? changeRequest,
  Map<String, dynamic>? contest,
}) =>
    {
      'id': 7,
      'reservationId': 42,
      'type': type,
      'status': status,
      'version': version,
      'authorRole': authorRole,
      'hasDamage': hasDamage,
      'comment': comment,
      'damageDescription': description,
      'photos': photos,
      'validations': validations,
      'changeRequest': changeRequest,
      'contest': contest,
      // Deprecated fields still sent by the fragment: never read.
      'mileage': 45230,
      'fuelLevel': 'full',
      'checklist': [
        {'key': 'registration_card', 'present': true}
      ],
      ...flags,
    };

InspectionRecord _record({
  String type = inspectionTypeCheckin,
  String status = statusToValidate,
  String? authorRole,
  bool? hasDamage,
  String? comment,
  String? description,
  List<Map<String, dynamic>> photos = const [],
  Map<String, bool> flags = const {},
  List<Map<String, dynamic>> validations = const [],
}) =>
    InspectionRecord.fromJson(_json(
      type: type,
      status: status,
      authorRole: authorRole,
      hasDamage: hasDamage,
      comment: comment,
      description: description,
      photos: photos,
      flags: flags,
      validations: validations,
    ))!;

Map<String, dynamic> _dispute({
  String status = 'open',
  List<Map<String, dynamic>> timeline = const [],
  Map<String, dynamic> extra = const {},
}) =>
    {
      'id': 5,
      'reservationId': 42,
      'status': status,
      'version': 3,
      'openedByRole': 'host',
      'reasonCode': 'damage',
      'motive': 'Rayure sur le pare-choc',
      'isActive': status != 'closed',
      'hasDeposit': false,
      'claimAmount': 25000,
      'currency': 'XAF',
      'timeline': timeline,
      'statements': [],
      'decisions': [],
      ...extra,
    };

void main() {
  group('models', () {
    test('an inspection is read with the new fields and without the deprecated ones', () {
      final record = InspectionRecord.fromJson(_json(
        flags: {'canEdit': true, 'canValidate': false, 'canContest': true, 'canRequestChanges': true, 'canAddEvidence': true},
        validations: [
          {'role': 'guest', 'name': 'Awa', 'validatedAt': '2026-11-20T08:10:00.000Z', 'userId': 'u1'},
          {'role': 'host', 'name': 'Paul', 'validatedAt': null},
        ],
        changeRequest: {'comment': 'Ajoutez le coffre', 'byName': 'Paul', 'at': '2026-11-20T09:00:00Z'},
        contest: {'comment': 'Pas de rayure', 'photoIds': [3, 4], 'disputeId': 5},
        photos: [
          {'id': 1, 'kind': 'vehicle', 'uploadedByRole': 'guest'},
          {'id': 'x'},
        ],
      ))!;
      expect(record.canEdit, isTrue);
      expect(record.canValidate, isFalse);
      expect(record.canContest, isTrue);
      expect(record.canRequestChanges, isTrue);
      expect(record.canAddEvidence, isTrue);
      expect(record.validations.map((v) => v.name), ['Awa', 'Paul']);
      expect(record.changeRequest!.comment, 'Ajoutez le coffre');
      expect(record.contest!.photoIds, [3, 4]);
      expect(record.contest!.disputeId, 5);
      expect(record.photos.single.id, 1);
    });

    test('a record without its identifiers is ignored', () {
      expect(InspectionRecord.fromJson({'id': 1}), isNull);
      expect(InspectionRecord.fromJson(null), isNull);
    });

    test('the author falls back on the R4 rule: departure renter, return owner', () {
      expect(_record().declaredBy, roleGuest);
      expect(_record(type: inspectionTypeCheckout).declaredBy, roleHost);
      // An older return declared by the renter keeps its author.
      expect(_record(type: inspectionTypeCheckout, authorRole: roleGuest).declaredBy, roleGuest);
    });

    test('return photos: the declaration of the author and the contest evidence of the other party', () {
      final record = _record(type: inspectionTypeCheckout, authorRole: roleHost, hasDamage: true, photos: [
        {'id': 1, 'uploadedByRole': 'host'},
        {'id': 2, 'uploadedByRole': 'guest'},
        {'id': 3, 'uploadedByRole': 'host'},
      ]);
      expect(record.declarationPhotos.map((p) => p.id), [1, 3]);
      expect(record.evidencePhotos.map((p) => p.id), [2]);
      // Departure: no evidence, every photo is the renter's declaration.
      final checkin = _record(photos: [
        {'id': 9, 'uploadedByRole': 'guest'},
      ]);
      expect(checkin.evidencePhotos, isEmpty);
    });

    test('the statement is the damage description of a return with damage, the comment otherwise', () {
      expect(_record(type: inspectionTypeCheckout, hasDamage: true, description: 'Rayure', comment: 'x').statement, 'Rayure');
      expect(_record(type: inspectionTypeCheckout, hasDamage: false, comment: 'RAS').statement, 'RAS');
      expect(_record(comment: '  ').statement, isNull);
    });

    test('the result carries the dispute, the damage photo minimum and the server message', () {
      final outcome = InspectionOutcome.fromJson({
        'status': 400,
        'errorMessage': 'Un litige est ouvert pour le dommage déclaré : le retour ne peut plus être déclaré sans dommage.',
        'damagePhotoMin': 2,
        'photoMax': 8,
        'dispute': _dispute(),
      });
      expect(outcome.isOk, isFalse);
      expect(outcome.errorMessage, contains('litige est ouvert'));
      expect(outcome.damagePhotoMin, 2);
      expect(outcome.dispute!.claimAmount, 25000);
      expect(InspectionOutcome.fromJson(null).networkFailure, isTrue);
    });

    test('a dispute is read with its flags, timeline and agreement', () {
      final dispute = DisputeRecord.fromJson(_dispute(extra: {
        'canProposeAmicable': true,
        'canConfirmAmicable': false,
        'canRequestIntervention': true,
        'canAddStatement': true,
        'amicableAgreement': {'pending': true, 'hostName': 'Paul', 'hostConfirmedAt': '2026-11-21T10:00:00Z'},
        'timeline': [
          {'status': 'open', 'at': '2026-11-20T10:00:00Z'},
          {'status': 'in_review', 'at': null},
        ],
        'decisions': [
          {'id': 1, 'type': 'retain_part', 'retainedAmount': 10000, 'refundAmount': 40000, 'attachments': [4]},
        ],
      }))!;
      expect(dispute.canProposeAmicable, isTrue);
      expect(dispute.canRequestIntervention, isTrue);
      expect(dispute.amicableAgreement.pending, isTrue);
      expect(dispute.timeline.length, 2);
      expect(dispute.decisions.single.attachments, [4]);
      expect(dispute.hasDeposit, isFalse);
    });

    test('history lines are read, a refused answer gives nothing', () {
      final lines = InspectionHistoryEntry.listFromJson({
        'status': 200,
        'results': [
          {
            'id': 1,
            'action': 'submitted',
            'inspectionType': 'checkin',
            'actorName': 'Awa',
            'actorRole': 'guest',
            'createdAt': '2026-11-20T08:00:00Z',
            'changes': [
              {'field': 'status', 'oldValue': 'draft', 'newValue': 'to_validate'}
            ],
          },
          {'id': 2},
        ],
      });
      expect(lines.single.action, 'submitted');
      expect(lines.single.changes.single.newValue, 'to_validate');
      expect(InspectionHistoryEntry.listFromJson({'status': 500}), isEmpty);
    });
  });

  group('state machine of the screens (flags of the server)', () {
    InspectionMode mode(String type, String role, InspectionRecord? record, {bool open = true, bool editing = false}) =>
        inspectionModeFor(type: type, viewerRole: role, record: record, windowOpen: open, editing: editing);

    test('departure: the renter declares, the owner reviews', () {
      expect(mode(inspectionTypeCheckin, roleGuest, null), InspectionMode.declare);
      expect(mode(inspectionTypeCheckin, roleGuest, null, open: false), InspectionMode.empty);
      expect(mode(inspectionTypeCheckin, roleHost, null), InspectionMode.empty);
      final draft = _record(status: statusDraft, flags: {'canEdit': true});
      expect(mode(inspectionTypeCheckin, roleGuest, draft), InspectionMode.declare);
      expect(mode(inspectionTypeCheckin, roleHost, draft), InspectionMode.empty);
      final submitted = _record(flags: {'canValidate': true, 'canRequestChanges': true});
      expect(mode(inspectionTypeCheckin, roleHost, submitted), InspectionMode.review);
      expect(mode(inspectionTypeCheckin, roleGuest, _record(flags: {'canEdit': true})), InspectionMode.readonly);
      expect(mode(inspectionTypeCheckin, roleGuest, _record(flags: {'canEdit': true}), editing: true), InspectionMode.declare);
    });

    test('departure sent back for a correction: the renter edits again', () {
      final record = _record(status: statusChangesRequested, flags: {'canEdit': true});
      expect(mode(inspectionTypeCheckin, roleGuest, record), InspectionMode.declare);
      expect(mode(inspectionTypeCheckin, roleHost, record), InspectionMode.readonly);
    });

    test('return (R4): the owner declares, the renter validates or contests', () {
      expect(mode(inspectionTypeCheckout, roleHost, null), InspectionMode.declare);
      expect(mode(inspectionTypeCheckout, roleGuest, null), InspectionMode.empty);
      final submitted = _record(type: inspectionTypeCheckout, authorRole: roleHost, flags: {'canValidate': true, 'canContest': true});
      expect(mode(inspectionTypeCheckout, roleGuest, submitted), InspectionMode.review);
      expect(mode(inspectionTypeCheckout, roleHost, submitted), InspectionMode.readonly);
    });

    test('older return declared by the renter: still readable and the owner can follow up', () {
      final old = _record(type: inspectionTypeCheckout, authorRole: roleGuest, flags: {'canValidate': true, 'canContest': true});
      expect(mode(inspectionTypeCheckout, roleHost, old), InspectionMode.review);
      expect(mode(inspectionTypeCheckout, roleGuest, old), InspectionMode.readonly);
    });

    test('no flag, no action: validated and contested records are read only', () {
      for (final status in [statusValidated, statusContested]) {
        final record = _record(type: inspectionTypeCheckout, status: status);
        expect(mode(inspectionTypeCheckout, roleGuest, record), InspectionMode.readonly);
        expect(mode(inspectionTypeCheckout, roleHost, record), InspectionMode.readonly);
      }
      // to_validate without any flag (e.g. window closed on the server): read only.
      expect(mode(inspectionTypeCheckout, roleGuest, _record(type: inspectionTypeCheckout)), InspectionMode.readonly);
      // the administrator never gets a form
      expect(mode(inspectionTypeCheckout, roleAdmin, _record(type: inspectionTypeCheckout)), InspectionMode.readonly);
    });

    test('block buttons follow the flags and the author of each step', () {
      expect(blockActionKey(record: null, type: inspectionTypeCheckin, viewerRole: roleGuest, stepOpen: true),
          'edl_action_complete_departure');
      expect(blockActionKey(record: null, type: inspectionTypeCheckin, viewerRole: roleGuest), isNull);
      expect(blockActionKey(record: null, type: inspectionTypeCheckin, viewerRole: roleHost, stepOpen: true), isNull);
      expect(
          blockActionKey(
              record: _record(status: statusChangesRequested, flags: {'canEdit': true}),
              type: inspectionTypeCheckin,
              viewerRole: roleGuest),
          'edl_action_fix_departure');
      expect(blockActionKey(record: _record(flags: {'canValidate': true}), type: inspectionTypeCheckin, viewerRole: roleHost),
          'edl_action_review_departure');
      expect(blockActionKey(record: null, type: inspectionTypeCheckout, viewerRole: roleHost, stepOpen: true),
          'edl_action_declare_return');
      expect(blockActionKey(record: null, type: inspectionTypeCheckout, viewerRole: roleGuest, stepOpen: true), isNull);
      expect(
          blockActionKey(
              record: _record(type: inspectionTypeCheckout, flags: {'canContest': true}),
              type: inspectionTypeCheckout,
              viewerRole: roleGuest),
          'edl_action_review_return');
      expect(blockActionKey(record: _record(type: inspectionTypeCheckout), type: inspectionTypeCheckout, viewerRole: roleGuest),
          isNull);
      expect(blockActionKey(record: null, type: inspectionTypeCheckout, viewerRole: roleAdmin, stepOpen: true), isNull);
    });

    test('block badges', () {
      expect(blockBadge(null, inspectionTypeCheckin).textKey, 'edl_status_pending');
      expect(blockBadge(_record(status: statusValidated), inspectionTypeCheckin).textKey, 'edl_status_validated');
      expect(blockBadge(_record(status: statusChangesRequested), inspectionTypeCheckin).textKey, 'edl_status_changes_requested');
      expect(blockBadge(_record(type: inspectionTypeCheckout, hasDamage: true), inspectionTypeCheckout).textKey,
          'edl_status_with_damage');
      expect(blockBadge(_record(type: inspectionTypeCheckout, status: statusContested), inspectionTypeCheckout).tone,
          BadgeTone.danger);
    });

    test('double validation: renter then owner, names and dates of the server', () {
      final rows = validationRows(
        _record(validations: [
          {'role': 'host', 'name': 'Paul', 'validatedAt': '2026-11-20T09:00:00Z'},
          {'role': 'guest', 'name': 'Awa', 'validatedAt': '2026-11-20T08:00:00Z'},
        ]),
        guestName: 'x',
        hostName: 'y',
      );
      expect(rows.map((r) => r.role), [roleGuest, roleHost]);
      expect(rows.map((r) => r.name), ['Awa', 'Paul']);
      expect(rows.every((r) => r.done), isTrue);
      final empty = validationRows(null, guestName: 'Awa', hostName: 'Paul');
      expect(empty.map((r) => r.name), ['Awa', 'Paul']);
      expect(empty.any((r) => r.done), isFalse);
    });

    test('damage banner: nothing before the return is sent, "no damage" once validated', () {
      expect(damageBanner(null), isNull);
      expect(damageBanner(_record(type: inspectionTypeCheckout, status: statusDraft, hasDamage: true)), isNull);
      expect(damageBanner(_record(type: inspectionTypeCheckout, hasDamage: false)), isNull);
      expect(damageBanner(_record(type: inspectionTypeCheckout, status: statusValidated, hasDamage: false))!.titleKey,
          'edl_banner_no_damage_title');
      expect(damageBanner(_record(type: inspectionTypeCheckout, hasDamage: true))!.titleKey, 'edl_banner_damage_title');
      expect(damageBanner(_record(type: inspectionTypeCheckout, hasDamage: true), hasDispute: true)!.titleKey,
          'edl_banner_dispute_title');
    });

    test('tracking: departure, rental, return', () {
      final steps = trackingSteps(_record(status: statusValidated), null);
      expect(steps.map((s) => s.state), [TrackState.done, TrackState.current, TrackState.pending]);
      final end = trackingSteps(_record(status: statusValidated), _record(type: inspectionTypeCheckout, status: statusValidated));
      expect(end.every((s) => s.state == TrackState.done), isTrue);
    });

    test('list buttons: status for the viewer, read only when closed', () {
      final waiting = inspectionStepEntryFor(
          step: const InspectionStepInfo(status: statusToValidate, open: true), isOwner: true, type: inspectionTypeCheckout);
      expect(waiting.statusKey, 'edl_step_waiting_renter');
      final mine = inspectionStepEntryFor(
          step: const InspectionStepInfo(status: statusToValidate, awaitingViewer: true),
          isOwner: false,
          type: inspectionTypeCheckout);
      expect(mine.statusKey, 'edl_step_to_validate_you');
      expect(mine.readOnly, isFalse);
      final done = inspectionStepEntryFor(
          step: const InspectionStepInfo(status: statusValidated), isOwner: false, type: inspectionTypeCheckin);
      expect(done.readOnly, isTrue);
      expect(inspectionStepEntryFor(step: const InspectionStepInfo(), isOwner: false, type: inspectionTypeCheckin).visible,
          isFalse);
      expect(inspectionStepEntryFor(step: null, isOwner: false, type: inspectionTypeCheckin, legacyVisible: false).visible,
          isFalse);
    });
  });

  group('forms', () {
    test('departure: at least one photo, 8 at most, comment of 500 characters', () {
      expect(validateCheckin(comment: '', photoCount: 0), {'photos': 'edl_err_photo_min'});
      expect(validateCheckin(comment: '', photoCount: 1), isEmpty);
      expect(validateCheckin(comment: '', photoCount: 2, photoMin: 3), {'photos': 'edl_err_photo_min'});
      expect(validateCheckin(comment: '', photoCount: 9), {'photos': 'edl_err_photo_max'});
      expect(validateCheckin(comment: 'a' * 501, photoCount: 1), {'comment': 'edl_err_comment_long'});
    });

    test('return: the damage question is mandatory', () {
      expect(validateCheckout(hasDamage: null), {'hasDamage': 'edl_err_damage_answer'});
    });

    test('return without damage: no description, no photo, no amount checked', () {
      expect(validateCheckout(hasDamage: false, claim: 'abc'), isEmpty);
      expect(validateCheckout(hasDamage: false, comment: 'a' * 501), {'comment': 'edl_err_comment_long'});
    });

    test('return with damage: description mandatory, photo minimum, optional valid amount', () {
      expect(validateCheckout(hasDamage: true, description: '  '), {'description': 'edl_err_damage_description'});
      expect(validateCheckout(hasDamage: true, description: 'Rayure'), isEmpty);
      expect(validateCheckout(hasDamage: true, description: 'Rayure', damagePhotoMin: 2, photoCount: 1),
          {'photos': 'edl_err_damage_photo_min'});
      expect(validateCheckout(hasDamage: true, description: 'Rayure', claim: '-5'), {'claim': 'edl_err_claim_amount'});
      expect(validateCheckout(hasDamage: true, description: 'Rayure', claim: '12 500,50'), isEmpty);
    });

    test('claimed amount: empty, rounded to the cent, bounded', () {
      expect(parseClaimAmount('').isEmpty, isTrue);
      expect(parseClaimAmount(' 12 500 ').value, 12500);
      expect(parseClaimAmount('10,5').value, 10.5);
      expect(parseClaimAmount('0').value, 0);
      expect(parseClaimAmount('1000000000').value, 1000000000);
      expect(parseClaimAmount('1000000001').invalid, isTrue);
      expect(parseClaimAmount('12.345').invalid, isTrue);
      expect(parseClaimAmount('12a').invalid, isTrue);
    });

    test('inputs: no amount without damage, photos only with damage', () {
      final noDamage = buildCheckoutInput(hasDamage: false, comment: ' RAS ', claim: '500', photoIds: [1], expectedVersion: 3);
      expect(noDamage, {'comment': 'RAS', 'photoIds': <int>[], 'expectedVersion': 3});
      final damage = buildCheckoutInput(hasDamage: true, description: ' Rayure ', photoIds: [1, 2], claim: '1 000');
      expect(damage, {'damageDescription': 'Rayure', 'photoIds': [1, 2], 'claimAmount': 1000.0});
      expect(buildCheckoutInput(hasDamage: true, description: 'x').containsKey('claimAmount'), isFalse);
      expect(buildCheckinInput(comment: ' ok ', photoIds: [3]), {'comment': 'ok', 'photoIds': [3]});
    });

    test('contest: motive mandatory; correction request: comment optional; statement mandatory', () {
      expect(validateContest(' '), 'edl_err_contest_reason');
      expect(validateContest('Rayure déjà présente'), isNull);
      expect(validateContest('a' * 501), 'edl_err_comment_long');
      expect(validateChangeRequest(''), isNull);
      expect(validateChangeRequest('a' * 501), 'edl_err_comment_long');
      expect(validateStatement(''), 'edl_err_statement_required');
      expect(validateStatement('a' * 2001), 'edl_err_comment_long');
    });

    test('photo limits of the server, never above 8', () {
      expect(effectivePhotoMax(null), 8);
      expect(effectivePhotoMax(12), 8);
      expect(effectivePhotoMax(5), 5);
      expect(effectivePhotoMin(null), 0);
      expect(effectivePhotoMin(2), 2);
      expect(remainingPhotoSlots(stored: 6, queued: 3), 0);
      expect(isInspectionEnabled(null), isTrue);
      expect(isInspectionEnabled(false), isFalse);
    });
  });

  group('dispute', () {
    test('three statuses; resolved is the legacy name of closed', () {
      expect(disputeStatusPill('open').textKey, 'edl_disp_status_open');
      expect(disputeStatusPill('in_review').textKey, 'edl_disp_status_in_review');
      expect(disputeStatusPill('resolved').textKey, 'edl_disp_status_closed');
    });

    test('chronology: dates of the server, review skipped by an amicable agreement', () {
      final open = disputeTimelineSteps(DisputeRecord.fromJson(_dispute(timeline: [
        {'status': 'open', 'at': '2026-11-20T10:00:00Z'},
      ]))!);
      expect(open.map((s) => s.state), [DisputeStepState.current, DisputeStepState.pending, DisputeStepState.pending]);
      expect(open.first.at, '2026-11-20T10:00:00Z');
      final amicable = disputeTimelineSteps(DisputeRecord.fromJson(_dispute(status: 'closed', timeline: [
        {'status': 'open', 'at': '2026-11-20T10:00:00Z'},
        {'status': 'closed', 'at': '2026-11-21T10:00:00Z'},
      ]))!);
      expect(amicable.map((s) => s.state), [DisputeStepState.done, DisputeStepState.skipped, DisputeStepState.done]);
    });

    test('resolution buttons only from the flags; none on a closed file', () {
      DisputeRecord d(Map<String, dynamic> extra, {String status = 'open'}) =>
          DisputeRecord.fromJson(_dispute(status: status, extra: extra))!;
      final owner = partyResolution(d({'canProposeAmicable': true, 'canRequestIntervention': true}))!;
      expect(owner.canPropose, isTrue);
      expect(owner.canConfirm, isFalse);
      final renter = partyResolution(d({'canConfirmAmicable': true, 'amicableAgreement': {'pending': true}}))!;
      expect(renter.canConfirm, isTrue);
      expect(renter.amicableWaiting, isFalse);
      final proposed = partyResolution(d({'canProposeAmicable': true}), proposedLocally: true)!;
      expect(proposed.canPropose, isFalse);
      expect(proposed.amicableWaiting, isTrue);
      expect(partyResolution(d({'canConfirmAmicable': true}, status: 'closed')), isNull);
      expect(partyResolution(d({'readOnly': true, 'canRequestIntervention': true})), isNull);
    });

    test('the motive is not repeated in the statements', () {
      final result = disputeDeclarations(
        statements: const [
          DisputeStatementItem(id: 1, role: 'host', content: 'Rayure sur le pare-choc'),
          DisputeStatementItem(id: 2, role: 'guest', content: 'Rayure déjà présente au départ'),
        ],
        returnText: 'Rayure sur le pare-choc',
        returnAuthorRole: 'host',
        motive: 'Rayure sur le pare-choc',
      );
      expect(result.returnText, isNull);
      expect(result.items.map((i) => i.id), [2]);
    });

    test('outcomes, reasons, roles and history labels', () {
      expect(outcomeLabelKey('amicable'), 'edl_disp_outcome_amicable');
      expect(outcomeLabelKey('no_action'), 'edl_disp_outcome_no_compensation');
      expect(outcomeLabelKey('???'), 'edl_disp_outcome_unknown');
      expect(reasonLabelKey('settlement'), 'edl_reason_settlement');
      expect(reasonLabelKey(null), 'edl_reason_other');
      expect(roleLabelKey('admin'), 'edl_role_gozy');
      expect(historyActionKey('request_intervention'), 'edl_hist_intervention');
      expect(historyActionKey('something_new'), 'edl_hist_updated');
      expect(windowReasonKey('paymentNotCompleted'), 'edl_window_reservation_state');
      expect(windowReasonKey(null), 'edl_window_closed');
    });
  });
}
