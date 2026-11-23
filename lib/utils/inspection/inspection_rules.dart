import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_photo_processor.dart';

// Client-side rules of the departure / return inspections and of the dispute
// (same as GOZY-WEB helpers/inspectionForm.js, inspectionPresentation.js and
// disputePresentation.js). They only guide the user and choose what to show:
// the server checks everything again and its `can*` flags decide every
// action. No amount is ever computed here.

const int inspectionCommentMax = 500;
const int inspectionDescriptionMax = 500;
const int inspectionStatementMax = 2000;
const double inspectionClaimAmountMax = 1000000000;

// --------------------------------------------------------------- photos

/// How many more photos can be added to a series.
int remainingPhotoSlots({required int stored, required int queued, int max = inspectionPhotoMaxCount}) {
  final left = max - stored - queued;
  return left < 0 ? 0 : left;
}

/// Photo limit sent by the server, never above 8 (8 when not sent).
int effectivePhotoMax(int? serverValue) => serverValue == null || serverValue <= 0
    ? inspectionPhotoMaxCount
    : (serverValue > inspectionPhotoMaxCount ? inspectionPhotoMaxCount : serverValue);

/// Minimum photos sent by the server, 0 when it is not sent (or invalid).
int effectivePhotoMin(int? serverValue) => serverValue == null || serverValue < 0 ? 0 : serverValue;

/// The entry buttons are hidden only when the server says the feature is off
/// (null = unknown, the buttons stay).
bool isInspectionEnabled(bool? serverValue) => serverValue != false;

/// HTTP status of the photo routes -> text key (when the server sent no
/// message of its own).
String photoHttpErrorKey(int? httpStatus) => switch (httpStatus) {
      400 => 'insp_err_photo_format',
      401 => 'edl_err_session',
      403 => 'edl_err_not_allowed',
      404 => 'edl_err_not_found',
      409 => 'edl_err_photo_limit',
      413 => 'insp_err_photo_too_large',
      415 => 'insp_err_photo_format',
      429 => 'edl_err_busy',
      503 => 'edl_err_unavailable',
      _ => 'edl_err_generic',
    };

// ---------------------------------------------------------------- forms

/// Field name -> text key of the error.
typedef FormErrors = Map<String, String>;

String _trim(String? text) => (text ?? '').trim();

/// Departure declared by the renter: 1 photo at least (or the server
/// minimum), 8 at most, optional comment of 500 characters.
FormErrors validateCheckin({required String comment, required int photoCount, int photoMin = 0, int photoMax = inspectionPhotoMaxCount}) {
  final errors = <String, String>{};
  final min = photoMin < 1 ? 1 : photoMin;
  if (photoCount < min) {
    errors['photos'] = 'edl_err_photo_min';
  } else if (photoCount > photoMax) {
    errors['photos'] = 'edl_err_photo_max';
  }
  if (_trim(comment).length > inspectionCommentMax) errors['comment'] = 'edl_err_comment_long';
  return errors;
}

/// Result of the "Montant réclamé" field: empty (not sent), a value rounded
/// to the cent, or invalid.
class ClaimAmount {
  const ClaimAmount._(this.value, this.invalid);
  const ClaimAmount.empty() : this._(null, false);
  const ClaimAmount.invalid() : this._(null, true);
  const ClaimAmount.of(double value) : this._(value, false);
  final double? value;
  final bool invalid;
  bool get isEmpty => value == null && !invalid;
}

/// Parses the amount typed by the owner ("12 500", "12500,50"): digits, an
/// optional decimal part of 2 digits at most, 0 to 1 000 000 000.
ClaimAmount parseClaimAmount(String? text) {
  final raw = (text ?? '').replaceAll(RegExp(r'\s'), '').replaceAll(',', '.');
  if (raw.isEmpty) return const ClaimAmount.empty();
  if (!RegExp(r'^\d+(\.\d{0,2})?$').hasMatch(raw)) return const ClaimAmount.invalid();
  final value = double.tryParse(raw);
  if (value == null || value < 0 || value > inspectionClaimAmountMax) return const ClaimAmount.invalid();
  return ClaimAmount.of((value * 100).round() / 100);
}

/// Return declared by the owner. [hasDamage] null = the question has no
/// answer yet. No damage: no photo, optional comment. Damage: mandatory
/// description, damage photos (server minimum), optional claimed amount.
FormErrors validateCheckout({
  required bool? hasDamage,
  String comment = '',
  String description = '',
  int photoCount = 0,
  int damagePhotoMin = 0,
  int photoMax = inspectionPhotoMaxCount,
  String claim = '',
}) {
  final errors = <String, String>{};
  if (hasDamage == null) {
    errors['hasDamage'] = 'edl_err_damage_answer';
    return errors;
  }
  if (!hasDamage) {
    if (_trim(comment).length > inspectionCommentMax) errors['comment'] = 'edl_err_comment_long';
    return errors;
  }
  final text = _trim(description);
  if (text.isEmpty) {
    errors['description'] = 'edl_err_damage_description';
  } else if (text.length > inspectionDescriptionMax) {
    errors['description'] = 'edl_err_comment_long';
  }
  if (photoCount < damagePhotoMin) {
    errors['photos'] = 'edl_err_damage_photo_min';
  } else if (photoCount > photoMax) {
    errors['photos'] = 'edl_err_photo_max';
  }
  if (parseClaimAmount(claim).invalid) errors['claim'] = 'edl_err_claim_amount';
  return errors;
}

/// Contest of the return by the renter: mandatory motive (500 max).
String? validateContest(String motive) {
  final text = _trim(motive);
  if (text.isEmpty) return 'edl_err_contest_reason';
  if (text.length > inspectionCommentMax) return 'edl_err_comment_long';
  return null;
}

/// "Demander une modification": optional comment, 500 max.
String? validateChangeRequest(String comment) =>
    _trim(comment).length > inspectionCommentMax ? 'edl_err_comment_long' : null;

/// Dispute statement: mandatory text, 2 000 max.
String? validateStatement(String text, {int max = inspectionStatementMax}) {
  final value = _trim(text);
  if (value.isEmpty) return 'edl_err_statement_required';
  if (value.length > max) return 'edl_err_comment_long';
  return null;
}

/// Input of saveInspectionDraft for the departure (lot A fields only).
Map<String, dynamic> buildCheckinInput({required String comment, required List<int> photoIds}) => {
      'comment': _trim(comment),
      'photoIds': photoIds,
    };

/// Input of submitCheckout (CheckoutInput). The amount is only sent with a
/// declared damage, and only by the owner's screen.
Map<String, dynamic> buildCheckoutInput({
  required bool hasDamage,
  String comment = '',
  String description = '',
  List<int> photoIds = const [],
  int? expectedVersion,
  String claim = '',
}) {
  final input = <String, dynamic>{
    if (hasDamage) 'damageDescription': _trim(description) else 'comment': _trim(comment),
    'photoIds': hasDamage ? photoIds : const <int>[],
  };
  if (expectedVersion != null) input['expectedVersion'] = expectedVersion;
  final amount = parseClaimAmount(claim);
  if (hasDamage && amount.value != null) input['claimAmount'] = amount.value;
  return input;
}

// --------------------------------------------------------- screen modes

/// What a departure / return screen shows for the viewer.
enum InspectionMode {
  /// Nothing to show yet (not opened, or the author has not submitted).
  empty,

  /// The author fills / corrects the record (departure: renter; return:
  /// owner, or the renter for an older return).
  declare,

  /// The other party validates, asks for a correction or contests.
  review,

  /// Read only: waiting for the other party, validated, contested.
  readonly,
}

/// Who declares a step when nothing exists yet (R4): departure = renter,
/// return = owner.
String defaultAuthorRole(String type) => type == inspectionTypeCheckin ? roleGuest : roleHost;

/// Mode of the screen, straight from the server flags. [editing] = the author
/// pressed "Modifier" on a record already submitted.
InspectionMode inspectionModeFor({
  required String type,
  required String? viewerRole,
  required InspectionRecord? record,
  required bool windowOpen,
  bool editing = false,
}) {
  if (viewerRole != roleGuest && viewerRole != roleHost) {
    return record == null ? InspectionMode.empty : InspectionMode.readonly;
  }
  final author = record?.declaredBy ?? defaultAuthorRole(type);
  if (viewerRole == author) {
    if (record == null) return windowOpen ? InspectionMode.declare : InspectionMode.empty;
    if ((record.isDraft || record.isChangesRequested) && record.canEdit) return InspectionMode.declare;
    if (record.isToValidate && record.canEdit && editing) return InspectionMode.declare;
    return InspectionMode.readonly;
  }
  if (record == null || record.isDraft) return InspectionMode.empty;
  if (record.isToValidate && (record.canValidate || record.canContest || record.canRequestChanges)) {
    return InspectionMode.review;
  }
  return InspectionMode.readonly;
}

enum BadgeTone { success, warning, danger, neutral, info }

typedef StatusBadge = ({String textKey, BadgeTone tone});

/// Badge in the header of the "État des lieux aller / retour" blocks.
StatusBadge blockBadge(InspectionRecord? record, String type) {
  final status = record?.status ?? statusNotDone;
  if (type == inspectionTypeCheckout && record != null) {
    if (status == statusContested) return (textKey: 'edl_status_contested', tone: BadgeTone.danger);
    if (record.isSubmitted && record.hasDamage == true) return (textKey: 'edl_status_with_damage', tone: BadgeTone.danger);
  }
  return switch (status) {
    statusValidated => (textKey: 'edl_status_validated', tone: BadgeTone.success),
    statusToValidate => (textKey: 'edl_status_to_validate', tone: BadgeTone.warning),
    statusChangesRequested => (textKey: 'edl_status_changes_requested', tone: BadgeTone.warning),
    statusContested => (textKey: 'edl_status_contested', tone: BadgeTone.danger),
    _ => (textKey: 'edl_status_pending', tone: BadgeTone.neutral),
  };
}

/// Status of a step sent with the lists (`inspectionSteps.*.status`,
/// `checkinStatus` / `checkoutStatus`) -> badge. Reusable by the lists.
StatusBadge stepStatusBadge(String? status, {required String type, bool hasDamage = false}) {
  if (type == inspectionTypeCheckout) {
    if (status == statusContested) return (textKey: 'edl_status_contested', tone: BadgeTone.danger);
    if (hasDamage && status != null && status != statusDraft && status != statusNotDone) {
      return (textKey: 'edl_status_with_damage', tone: BadgeTone.danger);
    }
  }
  return switch (status) {
    statusValidated => (textKey: 'edl_status_validated', tone: BadgeTone.success),
    statusToValidate => (textKey: 'edl_status_to_validate', tone: BadgeTone.warning),
    statusChangesRequested => (textKey: 'edl_status_changes_requested', tone: BadgeTone.warning),
    statusContested => (textKey: 'edl_status_contested', tone: BadgeTone.danger),
    _ => (textKey: 'edl_status_pending', tone: BadgeTone.neutral),
  };
}

/// One signature line: always the renter then the owner.
class ValidationRow {
  const ValidationRow({required this.role, required this.name, this.validatedAt});
  final String role;
  final String name;
  final String? validatedAt;
  bool get done => validatedAt != null && validatedAt!.isNotEmpty;
}

/// Double validation with names, date and time (`validations` of the server;
/// without a record both lines are pending with the names of the booking).
List<ValidationRow> validationRows(InspectionRecord? record, {String guestName = '', String hostName = ''}) {
  InspectionValidation? find(String role) {
    for (final row in record?.validations ?? const <InspectionValidation>[]) {
      if (row.role == role) return row;
    }
    return null;
  }

  return [roleGuest, roleHost].map((role) {
    final row = find(role);
    final fallbackName = role == roleGuest ? guestName : hostName;
    final at = row?.validatedAt ?? (role == roleGuest ? record?.guestValidatedAt : record?.hostValidatedAt);
    final name = (row?.name ?? '').trim().isNotEmpty ? row!.name!.trim() : fallbackName;
    return ValidationRow(role: role, name: name, validatedAt: at);
  }).toList();
}

/// Action button of a block for a party (never for the admin): text key, or
/// null when the server allows nothing. [stepOpen] = the author may start a
/// record that does not exist yet (`inspectionSteps.*.open` or windowOpen).
String? blockActionKey({required InspectionRecord? record, required String type, required String? viewerRole, bool stepOpen = false}) {
  if (viewerRole != roleGuest && viewerRole != roleHost) return null;
  final author = record?.declaredBy ?? defaultAuthorRole(type);
  final isCheckin = type == inspectionTypeCheckin;
  if (viewerRole == author) {
    final canStart = record == null && stepOpen;
    final canWork = record != null && (record.canEdit || (record.isDraft && record.canValidate));
    if (!canStart && !canWork) return null;
    if (isCheckin) {
      return record?.isChangesRequested == true ? 'edl_action_fix_departure' : 'edl_action_complete_departure';
    }
    return 'edl_action_declare_return';
  }
  if (record == null) return null;
  if (record.canValidate || record.canRequestChanges || record.canContest) {
    return isCheckin ? 'edl_action_review_departure' : 'edl_action_review_return';
  }
  return null;
}

/// Banner under the two blocks: no damage, damage, dispute, or nothing while
/// the return is not final.
({BadgeTone tone, String titleKey, String textKey})? damageBanner(InspectionRecord? checkout, {bool hasDispute = false}) {
  if (checkout == null || !checkout.isSubmitted) return null;
  if (checkout.isContested || hasDispute) {
    return (tone: BadgeTone.danger, titleKey: 'edl_banner_dispute_title', textKey: 'edl_banner_dispute_text');
  }
  if (checkout.hasDamage == true) {
    return (tone: BadgeTone.danger, titleKey: 'edl_banner_damage_title', textKey: 'edl_banner_damage_text');
  }
  if (checkout.isValidated) {
    return (tone: BadgeTone.success, titleKey: 'edl_banner_no_damage_title', textKey: 'edl_banner_no_damage_text');
  }
  return null;
}

enum TrackState { done, current, pending }

/// "Suivi des états des lieux": departure, rental in progress, return.
List<({String key, String labelKey, TrackState state, String? at})> trackingSteps(
    InspectionRecord? checkin, InspectionRecord? checkout,
    {bool reservationCompleted = false}) {
  final checkinDone = checkin?.isValidated ?? false;
  final checkoutDone = checkout != null && (checkout.isValidated || checkout.isContested);
  final rentalDone = checkoutDone || (checkout?.isSubmitted ?? false) || reservationCompleted;
  TrackState state(bool done, bool current) =>
      done ? TrackState.done : (current ? TrackState.current : TrackState.pending);
  return [
    (
      key: 'departure',
      labelKey: 'edl_track_departure',
      state: state(checkinDone, !checkinDone),
      at: checkinDone ? (checkin!.lockedAt ?? checkin.hostValidatedAt ?? checkin.updatedAt) : null,
    ),
    (
      key: 'rental',
      labelKey: 'edl_track_rental',
      state: state(checkinDone && rentalDone, checkinDone && !rentalDone),
      at: null,
    ),
    (
      key: 'return',
      labelKey: 'edl_track_return',
      state: state(checkoutDone, checkinDone && rentalDone && !checkoutDone),
      at: checkoutDone
          ? (checkout.lockedAt ?? checkout.contestedAt ?? checkout.guestValidatedAt ?? checkout.updatedAt)
          : null,
    ),
  ];
}

/// Why a step is not available (InspectionResult.windowReason) -> text key.
String windowReasonKey(String? reason) => switch (reason) {
      'inspectionDisabled' => 'edl_window_disabled',
      'notYetOpen' => 'edl_window_not_yet_open',
      'reservationState' || 'paymentNotCompleted' => 'edl_window_reservation_state',
      'locked' => 'edl_window_locked',
      _ => 'edl_window_closed',
    };

// ------------------------------------------------------- list entry row

/// What one button (departure or return) of the lists shows.
class InspectionStepEntry {
  const InspectionStepEntry({required this.visible, this.readOnly = false, this.statusKey, this.statusTone = BadgeTone.neutral});
  final bool visible;

  /// "Voir" button: opens the record without any action.
  final bool readOnly;
  final String? statusKey;
  final BadgeTone statusTone;
}

/// Visibility, label mode and status of one button, from the step the API
/// sends for the viewer. [step] null (not a party, old server): [legacyVisible]
/// decides and no status is shown.
InspectionStepEntry inspectionStepEntryFor({
  required InspectionStepInfo? step,
  required bool isOwner,
  required String type,
  bool legacyVisible = true,
}) {
  if (step == null) return InspectionStepEntry(visible: legacyVisible);
  final status = step.status ?? statusNotDone;
  final normal = step.open || step.awaitingViewer;
  final visible = normal || status != statusNotDone;
  if (!visible) return const InspectionStepEntry(visible: false);
  final authorIsOwner = type == inspectionTypeCheckout;
  final viewerIsAuthor = isOwner == authorIsOwner;
  final (String? key, BadgeTone tone) = switch (status) {
    statusValidated => ('edl_status_validated', BadgeTone.success),
    statusContested => ('edl_status_contested', BadgeTone.danger),
    statusChangesRequested => ('edl_status_changes_requested', BadgeTone.warning),
    statusToValidate when step.awaitingViewer => ('edl_step_to_validate_you', BadgeTone.warning),
    statusToValidate => (
        viewerIsAuthor
            ? (authorIsOwner ? 'edl_step_waiting_renter' : 'edl_step_waiting_owner')
            : 'edl_status_to_validate',
        BadgeTone.info
      ),
    statusDraft => ('edl_status_draft', BadgeTone.neutral),
    _ => (null, BadgeTone.neutral),
  };
  return InspectionStepEntry(visible: true, readOnly: !normal, statusKey: key, statusTone: tone);
}

/// Reservation-level badge of the derived status (`inspectionStatus`).
StatusBadge? globalStatusBadge(String? globalStatus) => switch (globalStatus) {
      'damage_declared' => (textKey: 'edl_global_damage', tone: BadgeTone.danger),
      'dispute' => (textKey: 'edl_global_dispute', tone: BadgeTone.danger),
      'dispute_closed' => (textKey: 'edl_global_dispute_closed', tone: BadgeTone.neutral),
      _ => null,
    };

// ------------------------------------------------------------- dispute

/// open | in_review | closed (`resolved` = legacy name of closed).
String disputeViewStatus(String? status) =>
    status == 'resolved' ? 'closed' : ((status == null || status.isEmpty) ? 'open' : status);

StatusBadge disputeStatusPill(String? status) => switch (disputeViewStatus(status)) {
      'in_review' => (textKey: 'edl_disp_status_in_review', tone: BadgeTone.warning),
      'closed' => (textKey: 'edl_disp_status_closed', tone: BadgeTone.success),
      _ => (textKey: 'edl_disp_status_open', tone: BadgeTone.danger),
    };

enum DisputeStepState { done, current, pending, skipped }

/// Chronology of the three statuses (Ouvert, En cours d'examen, Clôturé).
List<({String status, String labelKey, String hintKey, DisputeStepState state, String? at})> disputeTimelineSteps(
    DisputeRecord dispute) {
  const order = ['open', 'in_review', 'closed'];
  const labels = {
    'open': ('edl_disp_status_open', 'edl_disp_step_open_hint'),
    'in_review': ('edl_disp_status_in_review', 'edl_disp_step_review_hint'),
    'closed': ('edl_disp_status_closed', 'edl_disp_step_closed_hint'),
  };
  final current = disputeViewStatus(dispute.status);
  final index = order.indexOf(current);
  return [
    for (var position = 0; position < order.length; position++)
      () {
        final status = order[position];
        String? at;
        for (final step in dispute.timeline) {
          if (disputeViewStatus(step.status) == status && step.at != null) at = step.at;
        }
        var state = DisputeStepState.pending;
        if (position < index || (position == index && status == 'closed')) {
          state = DisputeStepState.done;
        } else if (position == index) {
          state = DisputeStepState.current;
        }
        // Closed by an amicable agreement: the review step was never reached.
        if (status == 'in_review' && current == 'closed' && at == null) state = DisputeStepState.skipped;
        return (status: status, labelKey: labels[status]!.$1, hintKey: labels[status]!.$2, state: state, at: at);
      }(),
  ];
}

/// Outcome of a closed dispute -> text key.
String outcomeLabelKey(String? outcome) => switch (outcome) {
      'amicable' => 'edl_disp_outcome_amicable',
      'release_all' => 'edl_disp_outcome_release_all',
      'retain_part' => 'edl_disp_outcome_retain_part',
      'retain_all' => 'edl_disp_outcome_retain_all',
      'no_compensation' || 'no_action' => 'edl_disp_outcome_no_compensation',
      'settlement_recommended' || 'request_indemnity' => 'edl_disp_outcome_settlement',
      'unresolved' => 'edl_disp_outcome_unresolved',
      _ => 'edl_disp_outcome_unknown',
    };

/// Category of the dispute (reasonCode) -> text key.
String reasonLabelKey(String? code) => switch (code) {
      'damage' => 'edl_reason_damage',
      'responsibility' => 'edl_reason_responsibility',
      'settlement' => 'edl_reason_settlement',
      _ => 'edl_reason_other',
    };

/// Role -> "Propriétaire" / "Locataire" / "GOZY".
String roleLabelKey(String? role) => switch (role) {
      roleHost => 'edl_role_host',
      roleAdmin => 'edl_role_gozy',
      _ => 'edl_role_guest',
    };

/// Buttons of the "Résoudre le dossier" card, straight from the flags.
class PartyResolution {
  const PartyResolution({
    required this.canPropose,
    required this.canConfirm,
    required this.canRequestIntervention,
    required this.amicableWaiting,
    this.amicableDeclaredAt,
    this.interventionAt,
    this.interventionByRole,
  });
  final bool canPropose;
  final bool canConfirm;
  final bool canRequestIntervention;
  final bool amicableWaiting;
  final String? amicableDeclaredAt;
  final String? interventionAt;
  final String? interventionByRole;
  bool get hasButtons => canPropose || canConfirm || canRequestIntervention;
}

/// Null when the dispute is closed (read only: no card at all, and no
/// "Dossier en lecture seule" mention). [proposedLocally]: the owner has just
/// declared the agreement here, the button goes away at once.
PartyResolution? partyResolution(DisputeRecord? dispute, {bool proposedLocally = false}) {
  if (dispute == null || dispute.readOnly || disputeViewStatus(dispute.status) == 'closed') return null;
  final justProposed = proposedLocally && !dispute.canConfirmAmicable;
  return PartyResolution(
    canPropose: dispute.canProposeAmicable && !justProposed,
    canConfirm: dispute.canConfirmAmicable,
    canRequestIntervention: dispute.canRequestIntervention,
    amicableWaiting: (dispute.amicableAgreement.pending || justProposed) && !dispute.canConfirmAmicable,
    amicableDeclaredAt: dispute.amicableAgreement.hostConfirmedAt,
    interventionAt: dispute.interventionRequestedAt,
    interventionByRole: dispute.interventionRequestedByRole,
  );
}

String _norm(String? text) => (text ?? '').replaceAll(RegExp(r'\s+'), ' ').trim().toLowerCase();

/// "Déclarations des parties" without repeating the motive: the return text
/// equal to the motive is dropped, and so is the opening statement (kept
/// without its text when it carries attachments).
({String? returnText, List<DisputeStatementItem> items}) disputeDeclarations({
  required List<DisputeStatementItem> statements,
  String? returnText,
  String? returnAuthorRole,
  String? motive,
}) {
  final seen = <String>{};
  final first = _norm(returnText);
  if (first.isNotEmpty) seen.add('${returnAuthorRole ?? roleHost}|$first');
  final motiveKey = _norm(motive);
  final items = <DisputeStatementItem>[];
  var openingSeen = false;
  for (final item in statements) {
    final text = _norm(item.content);
    if (text.isNotEmpty) {
      final key = '${item.role}|$text';
      if (seen.contains(key)) continue;
      seen.add(key);
    }
    final isOpening = !openingSeen;
    openingSeen = true;
    if (isOpening && motiveKey.isNotEmpty && text == motiveKey) {
      if (item.attachments.isNotEmpty) {
        items.add(DisputeStatementItem(
            id: item.id, role: item.role, userId: item.userId, content: '', attachments: item.attachments, createdAt: item.createdAt));
      }
      continue;
    }
    items.add(item);
  }
  return (returnText: motiveKey.isNotEmpty && first == motiveKey ? null : returnText, items: items);
}

// -------------------------------------------------------------- history

/// Action of getInspectionHistory -> text key (unknown actions: "Mise à jour").
String historyActionKey(String action, {String? inspectionType}) => switch (action) {
      'created' || 'draft_saved' => 'edl_hist_draft',
      'submitted' => 'edl_hist_submitted',
      'updated' => 'edl_hist_updated',
      'validated' || 'validate' => 'edl_hist_validated',
      'changes_requested' || 'request_changes' => 'edl_hist_changes_requested',
      'contested' || 'contest' => 'edl_hist_contested',
      'photo_added' || 'evidence_added' => 'edl_hist_photo_added',
      'photo_removed' || 'evidence_removed' => 'edl_hist_photo_removed',
      'attachment_uploaded' || 'attachment_removed' => 'edl_hist_attachment',
      'dispute_opened' || 'open_dispute' => 'edl_hist_dispute_opened',
      'dispute_statement' || 'add_statement' => 'edl_hist_statement',
      'amicable_proposed' || 'propose_amicable' => 'edl_hist_amicable_proposed',
      'amicable_confirmed' || 'confirm_amicable' => 'edl_hist_amicable_confirmed',
      'intervention_requested' || 'request_intervention' => 'edl_hist_intervention',
      'dispute_status' => 'edl_hist_review_started',
      'decision' => 'edl_hist_decision',
      _ => 'edl_hist_updated',
    };

/// Which record a history line belongs to -> text key (null: the dispute or
/// the reservation).
String? historyScopeKey(InspectionHistoryEntry entry) => switch (entry.inspectionType) {
      inspectionTypeCheckin => 'edl_departure_title',
      inspectionTypeCheckout => 'edl_return_title',
      _ => entry.disputeId != null ? 'edl_disp_title' : null,
    };
