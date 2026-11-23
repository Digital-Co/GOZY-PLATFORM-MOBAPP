// Plain Dart view of the departure / return inspection and dispute contract
// (Docs/lot-a-contrat-graphql.md "Mise à jour R4", Docs/lot-b-contrat-graphql.md
// § 15). The screens never touch the generated GraphQL classes: they read
// these models, parsed from the JSON of the response.
//
// The server is the only judge of the rules: every action button follows a
// `can*` flag sent here, never a rule computed by the app.

/// Technical names (routes, mutations): never shown to the user, who reads
/// "état des lieux aller" / "état des lieux retour".
const String inspectionTypeCheckin = 'checkin';
const String inspectionTypeCheckout = 'checkout';

const String statusNotDone = 'not_done';
const String statusDraft = 'draft';
const String statusToValidate = 'to_validate';
const String statusChangesRequested = 'changes_requested';
const String statusValidated = 'validated';
const String statusContested = 'contested';

const String roleHost = 'host';
const String roleGuest = 'guest';
const String roleAdmin = 'admin';

int? _asInt(Object? value) => value is num ? value.toInt() : null;
double? _asDouble(Object? value) => value is num ? value.toDouble() : null;
bool? _asBool(Object? value) => value is bool ? value : null;
String? _asString(Object? value) =>
    value is String ? value : (value is num ? '$value' : null);

List<Map<String, dynamic>> _asMaps(Object? value) => value is List
    ? value.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
    : const [];

List<int> _asInts(Object? value) => value is List
    ? value.whereType<num>().map((e) => e.toInt()).toList()
    : const [];

Map<String, dynamic>? _asMap(Object? value) =>
    value is Map ? Map<String, dynamic>.from(value) : null;

class InspectionPhotoItem {
  const InspectionPhotoItem({
    required this.id,
    this.kind,
    this.position,
    this.uploadedBy,
    this.uploadedByRole,
    this.createdAt,
  });

  final int id;
  final String? kind;
  final int? position;
  final String? uploadedBy;

  /// `guest` or `host`. On a return declared by the owner (R4) the renter's
  /// photos are his contest evidence.
  final String? uploadedByRole;
  final String? createdAt;

  static InspectionPhotoItem? fromJson(Map<String, dynamic> json) {
    final id = _asInt(json['id']);
    if (id == null) return null;
    return InspectionPhotoItem(
      id: id,
      kind: _asString(json['kind']),
      position: _asInt(json['position']),
      uploadedBy: _asString(json['uploadedBy']),
      uploadedByRole: _asString(json['uploadedByRole']),
      createdAt: _asString(json['createdAt']),
    );
  }
}

/// One of the two validations of a record (name, role, date and time).
class InspectionValidation {
  const InspectionValidation({required this.role, this.userId, this.name, this.validatedAt});
  final String role;
  final String? userId;
  final String? name;
  final String? validatedAt;

  static InspectionValidation? fromJson(Map<String, dynamic> json) {
    final role = _asString(json['role']);
    if (role == null) return null;
    return InspectionValidation(
      role: role,
      userId: _asString(json['userId']),
      name: _asString(json['name']),
      validatedAt: _asString(json['validatedAt']),
    );
  }
}

/// "Demander une modification" of the owner on the departure record.
class InspectionChangeRequest {
  const InspectionChangeRequest({this.comment, this.byName, this.at});
  final String? comment;
  final String? byName;
  final String? at;

  static InspectionChangeRequest? fromJson(Object? raw) {
    final json = _asMap(raw);
    if (json == null) return null;
    return InspectionChangeRequest(
      comment: _asString(json['comment']),
      byName: _asString(json['byName']),
      at: _asString(json['at']),
    );
  }
}

/// Contest of the return by the renter (motive, evidence photos).
class InspectionContestInfo {
  const InspectionContestInfo({this.comment, this.byName, this.at, this.photoIds = const [], this.disputeId});
  final String? comment;
  final String? byName;
  final String? at;
  final List<int> photoIds;
  final int? disputeId;

  static InspectionContestInfo? fromJson(Object? raw) {
    final json = _asMap(raw);
    if (json == null) return null;
    return InspectionContestInfo(
      comment: _asString(json['comment']),
      byName: _asString(json['byName']),
      at: _asString(json['at']),
      photoIds: _asInts(json['photoIds']),
      disputeId: _asInt(json['disputeId']),
    );
  }
}

class InspectionRecord {
  const InspectionRecord({
    required this.id,
    required this.reservationId,
    required this.type,
    required this.status,
    required this.version,
    this.authorId,
    this.authorRole,
    this.hasDamage,
    this.damageDescription,
    this.comment,
    this.hostValidatedAt,
    this.guestValidatedAt,
    this.contestedAt,
    this.lockedAt,
    this.createdAt,
    this.updatedAt,
    this.photos = const [],
    this.viewerRole,
    this.windowOpen = false,
    this.windowReason,
    this.canEdit = false,
    this.canValidate = false,
    this.canContest = false,
    this.canRequestChanges = false,
    this.canAddEvidence = false,
    this.changeRequest,
    this.contest,
    this.validations = const [],
  });

  final int id;
  final int reservationId;
  final String type;
  final String status;
  final int version;
  final String? authorId;

  /// Who declared this record: the renter for the departure; the owner for
  /// the return since R4, the renter for an older return (kept as is).
  final String? authorRole;
  final bool? hasDamage;
  final String? damageDescription;
  final String? comment;
  final String? hostValidatedAt;
  final String? guestValidatedAt;
  final String? contestedAt;
  final String? lockedAt;
  final String? createdAt;
  final String? updatedAt;
  final List<InspectionPhotoItem> photos;
  final String? viewerRole;
  final bool windowOpen;
  final String? windowReason;
  final bool canEdit;
  final bool canValidate;
  final bool canContest;
  final bool canRequestChanges;
  final bool canAddEvidence;
  final InspectionChangeRequest? changeRequest;
  final InspectionContestInfo? contest;
  final List<InspectionValidation> validations;

  bool get isCheckin => type == inspectionTypeCheckin;
  bool get isDraft => status == statusDraft;
  bool get isToValidate => status == statusToValidate;
  bool get isValidated => status == statusValidated;
  bool get isContested => status == statusContested;
  bool get isChangesRequested => status == statusChangesRequested;

  /// Submitted to the other party at least once (draft = private).
  bool get isSubmitted => status != statusDraft && status != statusNotDone;

  /// Author of the record, with the default of the R4 rules when the server
  /// does not send it (departure: renter, return: owner).
  String get declaredBy => authorRole ?? (isCheckin ? roleGuest : roleHost);

  /// Photos of the declaration (the author's ones).
  List<InspectionPhotoItem> get declarationPhotos =>
      photos.where((photo) => !_isEvidence(photo)).toList(growable: false);

  /// Contest evidence of the other party on a return.
  List<InspectionPhotoItem> get evidencePhotos =>
      photos.where(_isEvidence).toList(growable: false);

  bool _isEvidence(InspectionPhotoItem photo) =>
      !isCheckin && photo.uploadedByRole != null && photo.uploadedByRole != declaredBy;

  /// The text of the declaration: the damage description of a return with
  /// damage, the comment otherwise.
  String? get statement {
    final text = (!isCheckin && hasDamage == true) ? damageDescription : comment;
    return (text == null || text.trim().isEmpty) ? null : text;
  }

  static InspectionRecord? fromJson(Object? raw) {
    final json = _asMap(raw);
    if (json == null) return null;
    final id = _asInt(json['id']);
    final reservationId = _asInt(json['reservationId']);
    final type = _asString(json['type']);
    final status = _asString(json['status']);
    final version = _asInt(json['version']);
    if (id == null || reservationId == null || type == null || status == null || version == null) {
      return null;
    }
    return InspectionRecord(
      id: id,
      reservationId: reservationId,
      type: type,
      status: status,
      version: version,
      authorId: _asString(json['authorId']),
      authorRole: _asString(json['authorRole']),
      hasDamage: _asBool(json['hasDamage']),
      damageDescription: _asString(json['damageDescription']),
      comment: _asString(json['comment']),
      hostValidatedAt: _asString(json['hostValidatedAt']),
      guestValidatedAt: _asString(json['guestValidatedAt']),
      contestedAt: _asString(json['contestedAt']),
      lockedAt: _asString(json['lockedAt']),
      createdAt: _asString(json['createdAt']),
      updatedAt: _asString(json['updatedAt']),
      photos: _asMaps(json['photos'])
          .map(InspectionPhotoItem.fromJson)
          .whereType<InspectionPhotoItem>()
          .toList(),
      viewerRole: _asString(json['viewerRole']),
      windowOpen: _asBool(json['windowOpen']) ?? false,
      windowReason: _asString(json['windowReason']),
      canEdit: _asBool(json['canEdit']) ?? false,
      canValidate: _asBool(json['canValidate']) ?? false,
      canContest: _asBool(json['canContest']) ?? false,
      canRequestChanges: _asBool(json['canRequestChanges']) ?? false,
      canAddEvidence: _asBool(json['canAddEvidence']) ?? false,
      changeRequest: InspectionChangeRequest.fromJson(json['changeRequest']),
      contest: InspectionContestInfo.fromJson(json['contest']),
      validations: _asMaps(json['validations'])
          .map(InspectionValidation.fromJson)
          .whereType<InspectionValidation>()
          .toList(),
    );
  }
}

/// Answer of getInspection / saveInspectionDraft / validateInspection /
/// requestInspectionChanges / contestInspection / submitCheckout.
class InspectionOutcome {
  const InspectionOutcome({
    required this.status,
    this.errorMessage,
    this.inspection,
    this.dispute,
    this.windowOpen = false,
    this.windowReason,
    this.opensAt,
    this.closesAt,
    this.viewerRole,
    this.inspectionEnabled,
    this.photoMin,
    this.photoMax,
    this.damagePhotoMin,
    this.networkFailure = false,
  });

  /// The request did not reach the server (offline, timeout).
  const InspectionOutcome.network()
      : status = null,
        errorMessage = null,
        inspection = null,
        dispute = null,
        windowOpen = false,
        windowReason = null,
        opensAt = null,
        closesAt = null,
        viewerRole = null,
        inspectionEnabled = null,
        photoMin = null,
        photoMax = null,
        damagePhotoMin = null,
        networkFailure = true;

  final int? status;

  /// Already translated by the server (e.g. damageDisputeOpen,
  /// invalidClaimAmount): shown as is.
  final String? errorMessage;
  final InspectionRecord? inspection;
  final DisputeRecord? dispute;
  final bool windowOpen;
  final String? windowReason;
  final String? opensAt;
  final String? closesAt;
  final String? viewerRole;
  final bool? inspectionEnabled;
  final int? photoMin;
  final int? photoMax;
  final int? damagePhotoMin;
  final bool networkFailure;

  bool get isOk => status == 200;

  /// The administrator switched the feature off.
  bool get isDisabled => windowReason == 'inspectionDisabled' || inspectionEnabled == false;

  static InspectionOutcome fromJson(Map<String, dynamic>? json) {
    if (json == null) return const InspectionOutcome.network();
    return InspectionOutcome(
      status: _asInt(json['status']),
      errorMessage: _asString(json['errorMessage']),
      inspection: InspectionRecord.fromJson(json['inspection']),
      dispute: DisputeRecord.fromJson(json['dispute']),
      windowOpen: _asBool(json['windowOpen']) ?? false,
      windowReason: _asString(json['windowReason']),
      opensAt: _asString(json['opensAt']),
      closesAt: _asString(json['closesAt']),
      viewerRole: _asString(json['viewerRole']),
      inspectionEnabled: _asBool(json['inspectionEnabled']),
      photoMin: _asInt(json['photoMin']),
      photoMax: _asInt(json['photoMax']),
      damagePhotoMin: _asInt(json['damagePhotoMin']),
    );
  }
}

/// Status of one step for the viewer, as sent by the API in
/// `Reservation.inspectionSteps` (lists).
class InspectionStepInfo {
  const InspectionStepInfo({this.status, this.open = false, this.awaitingViewer = false});
  final String? status;
  final bool open;
  final bool awaitingViewer;
}

// ----------------------------------------------------------------- dispute

class DisputeTimelineStep {
  const DisputeTimelineStep(this.status, this.at);
  final String status;
  final String? at;
}

class DisputeAmicableAgreement {
  const DisputeAmicableAgreement({
    this.pending = false,
    this.proposedByRole,
    this.hostName,
    this.hostConfirmedAt,
    this.guestName,
    this.guestConfirmedAt,
  });
  final bool pending;
  final String? proposedByRole;
  final String? hostName;
  final String? hostConfirmedAt;
  final String? guestName;
  final String? guestConfirmedAt;

  static DisputeAmicableAgreement fromJson(Object? raw) {
    final json = _asMap(raw);
    if (json == null) return const DisputeAmicableAgreement();
    return DisputeAmicableAgreement(
      pending: _asBool(json['pending']) ?? false,
      proposedByRole: _asString(json['proposedByRole']),
      hostName: _asString(json['hostName']),
      hostConfirmedAt: _asString(json['hostConfirmedAt']),
      guestName: _asString(json['guestName']),
      guestConfirmedAt: _asString(json['guestConfirmedAt']),
    );
  }
}

class DisputeStatementItem {
  const DisputeStatementItem({
    required this.id,
    this.role,
    this.userId,
    this.content,
    this.attachments = const [],
    this.createdAt,
  });
  final int id;
  final String? role;
  final String? userId;
  final String? content;
  final List<int> attachments;
  final String? createdAt;
}

class DisputeDecisionItem {
  const DisputeDecisionItem({
    required this.id,
    this.type,
    this.outcome,
    this.retainedAmount,
    this.refundAmount,
    this.requestedAmount,
    this.currency,
    this.motive,
    this.attachments = const [],
    this.createdAt,
  });
  final int id;
  final String? type;
  final String? outcome;
  final double? retainedAmount;
  final double? refundAmount;
  final double? requestedAmount;
  final String? currency;
  final String? motive;
  final List<int> attachments;
  final String? createdAt;
}

class DisputeRecord {
  const DisputeRecord({
    required this.id,
    required this.reservationId,
    required this.status,
    this.version,
    this.openedBy,
    this.openedByName,
    this.openedByRole,
    this.reasonCode,
    this.motive,
    this.outcome,
    this.isActive = false,
    this.readOnly = false,
    this.hasDeposit = false,
    this.depositAmount,
    this.depositStatus,
    this.depositRefundAmount,
    this.depositRetainedAmount,
    this.claimAmount,
    this.currency,
    this.createdAt,
    this.reviewStartedAt,
    this.interventionRequestedAt,
    this.interventionRequestedByRole,
    this.closedAt,
    this.closedByRole,
    this.canAddStatement = false,
    this.canProposeAmicable = false,
    this.canConfirmAmicable = false,
    this.canRequestIntervention = false,
    this.timeline = const [],
    this.amicableAgreement = const DisputeAmicableAgreement(),
    this.statements = const [],
    this.decisions = const [],
  });

  final int id;
  final int reservationId;

  /// open | in_review | closed (`resolved` = legacy name of closed).
  final String status;
  final int? version;
  final String? openedBy;
  final String? openedByName;
  final String? openedByRole;
  final String? reasonCode;
  final String? motive;
  final String? outcome;
  final bool isActive;
  final bool readOnly;
  final bool hasDeposit;
  final double? depositAmount;
  final String? depositStatus;
  final double? depositRefundAmount;
  final double? depositRetainedAmount;
  final double? claimAmount;
  final String? currency;
  final String? createdAt;
  final String? reviewStartedAt;
  final String? interventionRequestedAt;
  final String? interventionRequestedByRole;
  final String? closedAt;
  final String? closedByRole;
  final bool canAddStatement;
  final bool canProposeAmicable;
  final bool canConfirmAmicable;
  final bool canRequestIntervention;
  final List<DisputeTimelineStep> timeline;
  final DisputeAmicableAgreement amicableAgreement;
  final List<DisputeStatementItem> statements;
  final List<DisputeDecisionItem> decisions;

  bool get hasDecision => decisions.isNotEmpty;

  static DisputeRecord? fromJson(Object? raw) {
    final json = _asMap(raw);
    if (json == null) return null;
    final id = _asInt(json['id']);
    final reservationId = _asInt(json['reservationId']);
    final status = _asString(json['status']);
    if (id == null || reservationId == null || status == null) return null;
    return DisputeRecord(
      id: id,
      reservationId: reservationId,
      status: status,
      version: _asInt(json['version']),
      openedBy: _asString(json['openedBy']),
      openedByName: _asString(json['openedByName']),
      openedByRole: _asString(json['openedByRole']),
      reasonCode: _asString(json['reasonCode']),
      motive: _asString(json['motive']),
      outcome: _asString(json['outcome']),
      isActive: _asBool(json['isActive']) ?? false,
      readOnly: _asBool(json['readOnly']) ?? false,
      hasDeposit: _asBool(json['hasDeposit']) ?? false,
      depositAmount: _asDouble(json['depositAmount']),
      depositStatus: _asString(json['depositStatus']),
      depositRefundAmount: _asDouble(json['depositRefundAmount']),
      depositRetainedAmount: _asDouble(json['depositRetainedAmount']),
      claimAmount: _asDouble(json['claimAmount']),
      currency: _asString(json['currency']),
      createdAt: _asString(json['createdAt']),
      reviewStartedAt: _asString(json['reviewStartedAt']),
      interventionRequestedAt: _asString(json['interventionRequestedAt']),
      interventionRequestedByRole: _asString(json['interventionRequestedByRole']),
      closedAt: _asString(json['closedAt']),
      closedByRole: _asString(json['closedByRole']),
      canAddStatement: _asBool(json['canAddStatement']) ?? false,
      canProposeAmicable: _asBool(json['canProposeAmicable']) ?? false,
      canConfirmAmicable: _asBool(json['canConfirmAmicable']) ?? false,
      canRequestIntervention: _asBool(json['canRequestIntervention']) ?? false,
      timeline: _asMaps(json['timeline'])
          .where((row) => _asString(row['status']) != null)
          .map((row) => DisputeTimelineStep(_asString(row['status'])!, _asString(row['at'])))
          .toList(),
      amicableAgreement: DisputeAmicableAgreement.fromJson(json['amicableAgreement']),
      statements: _asMaps(json['statements'])
          .map((row) => DisputeStatementItem(
                id: _asInt(row['id']) ?? 0,
                role: _asString(row['role']),
                userId: _asString(row['userId']),
                content: _asString(row['content']),
                attachments: _asInts(row['attachments']),
                createdAt: _asString(row['createdAt']),
              ))
          .toList(),
      decisions: _asMaps(json['decisions'])
          .map((row) => DisputeDecisionItem(
                id: _asInt(row['id']) ?? 0,
                type: _asString(row['type']),
                outcome: _asString(row['outcome']),
                retainedAmount: _asDouble(row['retainedAmount']),
                refundAmount: _asDouble(row['refundAmount']),
                requestedAmount: _asDouble(row['requestedAmount']),
                currency: _asString(row['currency']),
                motive: _asString(row['motive']),
                attachments: _asInts(row['attachments']),
                createdAt: _asString(row['createdAt']),
              ))
          .toList(),
    );
  }
}

class DisputeOutcome {
  const DisputeOutcome({this.status, this.errorMessage, this.dispute, this.networkFailure = false});
  const DisputeOutcome.network()
      : status = null,
        errorMessage = null,
        dispute = null,
        networkFailure = true;

  final int? status;
  final String? errorMessage;
  final DisputeRecord? dispute;
  final bool networkFailure;
  bool get isOk => status == 200;

  static DisputeOutcome fromJson(Map<String, dynamic>? json) {
    if (json == null) return const DisputeOutcome.network();
    return DisputeOutcome(
      status: _asInt(json['status']),
      errorMessage: _asString(json['errorMessage']),
      dispute: DisputeRecord.fromJson(json['dispute']),
    );
  }
}

// ----------------------------------------------------------------- history

class InspectionHistoryChange {
  const InspectionHistoryChange(this.field, this.oldValue, this.newValue);
  final String field;
  final String? oldValue;
  final String? newValue;
}

/// One line of getInspectionHistory (who, when, what).
class InspectionHistoryEntry {
  const InspectionHistoryEntry({
    required this.id,
    required this.action,
    this.inspectionType,
    this.disputeId,
    this.actorName,
    this.actorRole,
    this.comment,
    this.version,
    this.createdAt,
    this.changes = const [],
  });
  final int id;
  final String action;
  final String? inspectionType;
  final int? disputeId;
  final String? actorName;
  final String? actorRole;
  final String? comment;
  final int? version;
  final String? createdAt;
  final List<InspectionHistoryChange> changes;

  static List<InspectionHistoryEntry> listFromJson(Map<String, dynamic>? json) {
    if (json == null || _asInt(json['status']) != 200) return const [];
    return _asMaps(json['results'])
        .where((row) => _asString(row['action']) != null)
        .map((row) => InspectionHistoryEntry(
              id: _asInt(row['id']) ?? 0,
              action: _asString(row['action'])!,
              inspectionType: _asString(row['inspectionType']),
              disputeId: _asInt(row['disputeId']),
              actorName: _asString(row['actorName']),
              actorRole: _asString(row['actorRole']),
              comment: _asString(row['comment']),
              version: _asInt(row['version']),
              createdAt: _asString(row['createdAt']),
              changes: _asMaps(row['changes'])
                  .where((c) => _asString(c['field']) != null)
                  .map((c) => InspectionHistoryChange(
                      _asString(c['field'])!, _asString(c['oldValue']), _asString(c['newValue'])))
                  .toList(),
            ))
        .toList();
  }
}
