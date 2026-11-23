// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i4;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.data.gql.dart'
    as _i1;
import 'package:gozy/graphql/inspection/__generated__/inspection_fragment.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/inspection/__generated__/inspection_photo_fragment.data.gql.dart'
    as _i3;

part 'inspection_result_fragment.data.gql.g.dart';

abstract class GinspectionResultFragment {
  String get G__typename;
  int? get status;
  String? get errorMessage;
  bool? get windowOpen;
  String? get windowReason;
  String? get opensAt;
  String? get closesAt;
  String? get viewerRole;
  bool? get inspectionEnabled;
  int? get photoMin;
  int? get photoMax;
  int? get damagePhotoMin;
  GinspectionResultFragment_dispute? get dispute;
  GinspectionResultFragment_viewerReview? get viewerReview;
  GinspectionResultFragment_inspection? get inspection;
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_dispute
    implements _i1.GdisputeFragment {
  @override
  String get G__typename;
  @override
  int? get id;
  @override
  int? get reservationId;
  @override
  int? get version;
  @override
  String? get openedBy;
  @override
  String? get openedByName;
  @override
  String? get openedByRole;
  @override
  String? get reasonCode;
  @override
  String? get motive;
  @override
  String? get status;
  @override
  String? get outcome;
  @override
  bool? get isActive;
  @override
  bool? get readOnly;
  @override
  bool? get hasDeposit;
  @override
  double? get depositAmount;
  @override
  String? get depositStatus;
  @override
  double? get depositRefundAmount;
  @override
  double? get depositRetainedAmount;
  @override
  double? get claimAmount;
  @override
  String? get currency;
  @override
  String? get createdAt;
  @override
  String? get reviewStartedAt;
  @override
  String? get interventionRequestedAt;
  @override
  String? get interventionRequestedByRole;
  @override
  String? get closedAt;
  @override
  String? get closedByRole;
  @override
  bool? get canAddStatement;
  @override
  bool? get canProposeAmicable;
  @override
  bool? get canConfirmAmicable;
  @override
  bool? get canRequestIntervention;
  @override
  bool? get canStartReview;
  @override
  bool? get canDecide;
  @override
  BuiltList<String?>? get decisionTypes;
  @override
  BuiltList<GinspectionResultFragment_dispute_timeline?>? get timeline;
  @override
  GinspectionResultFragment_dispute_amicableAgreement? get amicableAgreement;
  @override
  BuiltList<GinspectionResultFragment_dispute_statements?>? get statements;
  @override
  BuiltList<GinspectionResultFragment_dispute_decisions?>? get decisions;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_dispute_timeline
    implements _i1.GdisputeFragment_timeline {
  @override
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_dispute_amicableAgreement
    implements _i1.GdisputeFragment_amicableAgreement {
  @override
  String get G__typename;
  @override
  bool? get pending;
  @override
  String? get proposedByRole;
  @override
  String? get hostName;
  @override
  String? get hostConfirmedAt;
  @override
  String? get guestName;
  @override
  String? get guestConfirmedAt;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_dispute_statements
    implements _i1.GdisputeFragment_statements {
  @override
  String get G__typename;
  @override
  int? get id;
  @override
  int? get disputeId;
  @override
  String? get userId;
  @override
  String? get role;
  @override
  String? get content;
  @override
  BuiltList<int?>? get attachments;
  @override
  String? get createdAt;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_dispute_decisions
    implements _i1.GdisputeFragment_decisions {
  @override
  String get G__typename;
  @override
  int? get id;
  @override
  String? get type;
  @override
  String? get outcome;
  @override
  double? get retainedAmount;
  @override
  double? get refundAmount;
  @override
  double? get requestedAmount;
  @override
  String? get currency;
  @override
  String? get motive;
  @override
  BuiltList<int?>? get attachments;
  @override
  String? get createdAt;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_viewerReview {
  String get G__typename;
  int? get id;
  double? get rating;
  String? get reviewContent;
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection
    implements _i2.GinspectionFragment {
  @override
  String get G__typename;
  @override
  int? get id;
  @override
  int? get reservationId;
  @override
  String? get type;
  @override
  String? get status;
  @override
  int? get version;
  @override
  String? get authorId;
  @override
  String? get authorRole;
  @override
  String? get generalState;
  @override
  int? get mileage;
  @override
  String? get fuelLevel;
  @override
  bool? get keysConfirmed;
  @override
  bool? get hasDamage;
  @override
  String? get damageDescription;
  @override
  String? get comment;
  @override
  BuiltList<GinspectionResultFragment_inspection_checklist?>? get checklist;
  @override
  String? get hostValidatedAt;
  @override
  String? get guestValidatedAt;
  @override
  String? get contestedAt;
  @override
  String? get lockedAt;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  BuiltList<GinspectionResultFragment_inspection_photos?>? get photos;
  @override
  String? get viewerRole;
  @override
  bool? get windowOpen;
  @override
  String? get windowReason;
  @override
  bool? get canEdit;
  @override
  bool? get canValidate;
  @override
  bool? get canContest;
  @override
  bool? get canRequestChanges;
  @override
  bool? get canAddEvidence;
  @override
  String? get contentHash;
  @override
  GinspectionResultFragment_inspection_changeRequest? get changeRequest;
  @override
  GinspectionResultFragment_inspection_contest? get contest;
  @override
  BuiltList<GinspectionResultFragment_inspection_validations?>? get validations;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection_checklist
    implements _i2.GinspectionFragment_checklist {
  @override
  String get G__typename;
  @override
  String? get key;
  @override
  bool? get present;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection_photos
    implements _i2.GinspectionFragment_photos, _i3.GinspectionPhotoFragment {
  @override
  String get G__typename;
  @override
  int? get id;
  @override
  String? get kind;
  @override
  int? get position;
  @override
  String? get uploadedBy;
  @override
  String? get uploadedByRole;
  @override
  String? get createdAt;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection_changeRequest
    implements _i2.GinspectionFragment_changeRequest {
  @override
  String get G__typename;
  @override
  String? get comment;
  @override
  String? get byUserId;
  @override
  String? get byName;
  @override
  String? get at;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection_contest
    implements _i2.GinspectionFragment_contest {
  @override
  String get G__typename;
  @override
  String? get comment;
  @override
  String? get byUserId;
  @override
  String? get byName;
  @override
  String? get at;
  @override
  BuiltList<int?>? get photoIds;
  @override
  int? get disputeId;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragment_inspection_validations
    implements _i2.GinspectionFragment_validations {
  @override
  String get G__typename;
  @override
  String? get userId;
  @override
  String? get name;
  @override
  String? get role;
  @override
  String? get validatedAt;
  @override
  Map<String, dynamic> toJson();
}

abstract class GinspectionResultFragmentData
    implements
        Built<GinspectionResultFragmentData,
            GinspectionResultFragmentDataBuilder>,
        GinspectionResultFragment {
  GinspectionResultFragmentData._();

  factory GinspectionResultFragmentData(
          [void Function(GinspectionResultFragmentDataBuilder b) updates]) =
      _$GinspectionResultFragmentData;

  static void _initializeBuilder(GinspectionResultFragmentDataBuilder b) =>
      b..G__typename = 'InspectionResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  bool? get windowOpen;
  @override
  String? get windowReason;
  @override
  String? get opensAt;
  @override
  String? get closesAt;
  @override
  String? get viewerRole;
  @override
  bool? get inspectionEnabled;
  @override
  int? get photoMin;
  @override
  int? get photoMax;
  @override
  int? get damagePhotoMin;
  @override
  GinspectionResultFragmentData_dispute? get dispute;
  @override
  GinspectionResultFragmentData_viewerReview? get viewerReview;
  @override
  GinspectionResultFragmentData_inspection? get inspection;
  static Serializer<GinspectionResultFragmentData> get serializer =>
      _$ginspectionResultFragmentDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData? fromJson(Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_dispute
    implements
        Built<GinspectionResultFragmentData_dispute,
            GinspectionResultFragmentData_disputeBuilder>,
        GinspectionResultFragment_dispute,
        _i1.GdisputeFragment {
  GinspectionResultFragmentData_dispute._();

  factory GinspectionResultFragmentData_dispute(
      [void Function(GinspectionResultFragmentData_disputeBuilder b)
          updates]) = _$GinspectionResultFragmentData_dispute;

  static void _initializeBuilder(
          GinspectionResultFragmentData_disputeBuilder b) =>
      b..G__typename = 'Dispute';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  int? get reservationId;
  @override
  int? get version;
  @override
  String? get openedBy;
  @override
  String? get openedByName;
  @override
  String? get openedByRole;
  @override
  String? get reasonCode;
  @override
  String? get motive;
  @override
  String? get status;
  @override
  String? get outcome;
  @override
  bool? get isActive;
  @override
  bool? get readOnly;
  @override
  bool? get hasDeposit;
  @override
  double? get depositAmount;
  @override
  String? get depositStatus;
  @override
  double? get depositRefundAmount;
  @override
  double? get depositRetainedAmount;
  @override
  double? get claimAmount;
  @override
  String? get currency;
  @override
  String? get createdAt;
  @override
  String? get reviewStartedAt;
  @override
  String? get interventionRequestedAt;
  @override
  String? get interventionRequestedByRole;
  @override
  String? get closedAt;
  @override
  String? get closedByRole;
  @override
  bool? get canAddStatement;
  @override
  bool? get canProposeAmicable;
  @override
  bool? get canConfirmAmicable;
  @override
  bool? get canRequestIntervention;
  @override
  bool? get canStartReview;
  @override
  bool? get canDecide;
  @override
  BuiltList<String?>? get decisionTypes;
  @override
  BuiltList<GinspectionResultFragmentData_dispute_timeline?>? get timeline;
  @override
  GinspectionResultFragmentData_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GinspectionResultFragmentData_dispute_statements?>? get statements;
  @override
  BuiltList<GinspectionResultFragmentData_dispute_decisions?>? get decisions;
  static Serializer<GinspectionResultFragmentData_dispute> get serializer =>
      _$ginspectionResultFragmentDataDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_dispute.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_dispute_timeline
    implements
        Built<GinspectionResultFragmentData_dispute_timeline,
            GinspectionResultFragmentData_dispute_timelineBuilder>,
        GinspectionResultFragment_dispute_timeline,
        _i1.GdisputeFragment_timeline {
  GinspectionResultFragmentData_dispute_timeline._();

  factory GinspectionResultFragmentData_dispute_timeline(
      [void Function(GinspectionResultFragmentData_dispute_timelineBuilder b)
          updates]) = _$GinspectionResultFragmentData_dispute_timeline;

  static void _initializeBuilder(
          GinspectionResultFragmentData_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GinspectionResultFragmentData_dispute_timeline>
      get serializer =>
          _$ginspectionResultFragmentDataDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_dispute_timeline.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_dispute_amicableAgreement
    implements
        Built<GinspectionResultFragmentData_dispute_amicableAgreement,
            GinspectionResultFragmentData_dispute_amicableAgreementBuilder>,
        GinspectionResultFragment_dispute_amicableAgreement,
        _i1.GdisputeFragment_amicableAgreement {
  GinspectionResultFragmentData_dispute_amicableAgreement._();

  factory GinspectionResultFragmentData_dispute_amicableAgreement(
      [void Function(
              GinspectionResultFragmentData_dispute_amicableAgreementBuilder b)
          updates]) = _$GinspectionResultFragmentData_dispute_amicableAgreement;

  static void _initializeBuilder(
          GinspectionResultFragmentData_dispute_amicableAgreementBuilder b) =>
      b..G__typename = 'DisputeAmicableAgreement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool? get pending;
  @override
  String? get proposedByRole;
  @override
  String? get hostName;
  @override
  String? get hostConfirmedAt;
  @override
  String? get guestName;
  @override
  String? get guestConfirmedAt;
  static Serializer<GinspectionResultFragmentData_dispute_amicableAgreement>
      get serializer =>
          _$ginspectionResultFragmentDataDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_dispute_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_dispute_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_dispute_amicableAgreement.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_dispute_statements
    implements
        Built<GinspectionResultFragmentData_dispute_statements,
            GinspectionResultFragmentData_dispute_statementsBuilder>,
        GinspectionResultFragment_dispute_statements,
        _i1.GdisputeFragment_statements {
  GinspectionResultFragmentData_dispute_statements._();

  factory GinspectionResultFragmentData_dispute_statements(
      [void Function(GinspectionResultFragmentData_dispute_statementsBuilder b)
          updates]) = _$GinspectionResultFragmentData_dispute_statements;

  static void _initializeBuilder(
          GinspectionResultFragmentData_dispute_statementsBuilder b) =>
      b..G__typename = 'DisputeStatement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  int? get disputeId;
  @override
  String? get userId;
  @override
  String? get role;
  @override
  String? get content;
  @override
  BuiltList<int?>? get attachments;
  @override
  String? get createdAt;
  static Serializer<GinspectionResultFragmentData_dispute_statements>
      get serializer =>
          _$ginspectionResultFragmentDataDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_dispute_statements.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_dispute_decisions
    implements
        Built<GinspectionResultFragmentData_dispute_decisions,
            GinspectionResultFragmentData_dispute_decisionsBuilder>,
        GinspectionResultFragment_dispute_decisions,
        _i1.GdisputeFragment_decisions {
  GinspectionResultFragmentData_dispute_decisions._();

  factory GinspectionResultFragmentData_dispute_decisions(
      [void Function(GinspectionResultFragmentData_dispute_decisionsBuilder b)
          updates]) = _$GinspectionResultFragmentData_dispute_decisions;

  static void _initializeBuilder(
          GinspectionResultFragmentData_dispute_decisionsBuilder b) =>
      b..G__typename = 'DisputeDecision';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get type;
  @override
  String? get outcome;
  @override
  double? get retainedAmount;
  @override
  double? get refundAmount;
  @override
  double? get requestedAmount;
  @override
  String? get currency;
  @override
  String? get motive;
  @override
  BuiltList<int?>? get attachments;
  @override
  String? get createdAt;
  static Serializer<GinspectionResultFragmentData_dispute_decisions>
      get serializer =>
          _$ginspectionResultFragmentDataDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_dispute_decisions.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_viewerReview
    implements
        Built<GinspectionResultFragmentData_viewerReview,
            GinspectionResultFragmentData_viewerReviewBuilder>,
        GinspectionResultFragment_viewerReview {
  GinspectionResultFragmentData_viewerReview._();

  factory GinspectionResultFragmentData_viewerReview(
      [void Function(GinspectionResultFragmentData_viewerReviewBuilder b)
          updates]) = _$GinspectionResultFragmentData_viewerReview;

  static void _initializeBuilder(
          GinspectionResultFragmentData_viewerReviewBuilder b) =>
      b..G__typename = 'ViewerReview';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  double? get rating;
  @override
  String? get reviewContent;
  static Serializer<GinspectionResultFragmentData_viewerReview>
      get serializer => _$ginspectionResultFragmentDataViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_viewerReview.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_viewerReview? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_viewerReview.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection
    implements
        Built<GinspectionResultFragmentData_inspection,
            GinspectionResultFragmentData_inspectionBuilder>,
        GinspectionResultFragment_inspection,
        _i2.GinspectionFragment {
  GinspectionResultFragmentData_inspection._();

  factory GinspectionResultFragmentData_inspection(
      [void Function(GinspectionResultFragmentData_inspectionBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspectionBuilder b) =>
      b..G__typename = 'Inspection';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  int? get reservationId;
  @override
  String? get type;
  @override
  String? get status;
  @override
  int? get version;
  @override
  String? get authorId;
  @override
  String? get authorRole;
  @override
  String? get generalState;
  @override
  int? get mileage;
  @override
  String? get fuelLevel;
  @override
  bool? get keysConfirmed;
  @override
  bool? get hasDamage;
  @override
  String? get damageDescription;
  @override
  String? get comment;
  @override
  BuiltList<GinspectionResultFragmentData_inspection_checklist?>? get checklist;
  @override
  String? get hostValidatedAt;
  @override
  String? get guestValidatedAt;
  @override
  String? get contestedAt;
  @override
  String? get lockedAt;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  BuiltList<GinspectionResultFragmentData_inspection_photos?>? get photos;
  @override
  String? get viewerRole;
  @override
  bool? get windowOpen;
  @override
  String? get windowReason;
  @override
  bool? get canEdit;
  @override
  bool? get canValidate;
  @override
  bool? get canContest;
  @override
  bool? get canRequestChanges;
  @override
  bool? get canAddEvidence;
  @override
  String? get contentHash;
  @override
  GinspectionResultFragmentData_inspection_changeRequest? get changeRequest;
  @override
  GinspectionResultFragmentData_inspection_contest? get contest;
  @override
  BuiltList<GinspectionResultFragmentData_inspection_validations?>?
      get validations;
  static Serializer<GinspectionResultFragmentData_inspection> get serializer =>
      _$ginspectionResultFragmentDataInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection_checklist
    implements
        Built<GinspectionResultFragmentData_inspection_checklist,
            GinspectionResultFragmentData_inspection_checklistBuilder>,
        GinspectionResultFragment_inspection_checklist,
        _i2.GinspectionFragment_checklist {
  GinspectionResultFragmentData_inspection_checklist._();

  factory GinspectionResultFragmentData_inspection_checklist(
      [void Function(
              GinspectionResultFragmentData_inspection_checklistBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection_checklist;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspection_checklistBuilder b) =>
      b..G__typename = 'InspectionChecklistAnswer';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get key;
  @override
  bool? get present;
  static Serializer<GinspectionResultFragmentData_inspection_checklist>
      get serializer =>
          _$ginspectionResultFragmentDataInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection_checklist.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection_checklist? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection_checklist.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection_photos
    implements
        Built<GinspectionResultFragmentData_inspection_photos,
            GinspectionResultFragmentData_inspection_photosBuilder>,
        GinspectionResultFragment_inspection_photos,
        _i2.GinspectionFragment_photos,
        _i3.GinspectionPhotoFragment {
  GinspectionResultFragmentData_inspection_photos._();

  factory GinspectionResultFragmentData_inspection_photos(
      [void Function(GinspectionResultFragmentData_inspection_photosBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection_photos;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspection_photosBuilder b) =>
      b..G__typename = 'InspectionPhoto';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get kind;
  @override
  int? get position;
  @override
  String? get uploadedBy;
  @override
  String? get uploadedByRole;
  @override
  String? get createdAt;
  static Serializer<GinspectionResultFragmentData_inspection_photos>
      get serializer =>
          _$ginspectionResultFragmentDataInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection_photos.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection_photos? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection_photos.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection_changeRequest
    implements
        Built<GinspectionResultFragmentData_inspection_changeRequest,
            GinspectionResultFragmentData_inspection_changeRequestBuilder>,
        GinspectionResultFragment_inspection_changeRequest,
        _i2.GinspectionFragment_changeRequest {
  GinspectionResultFragmentData_inspection_changeRequest._();

  factory GinspectionResultFragmentData_inspection_changeRequest(
      [void Function(
              GinspectionResultFragmentData_inspection_changeRequestBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection_changeRequest;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspection_changeRequestBuilder b) =>
      b..G__typename = 'InspectionChangeRequest';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get comment;
  @override
  String? get byUserId;
  @override
  String? get byName;
  @override
  String? get at;
  static Serializer<GinspectionResultFragmentData_inspection_changeRequest>
      get serializer =>
          _$ginspectionResultFragmentDataInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection_changeRequest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection_changeRequest? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection_changeRequest.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection_contest
    implements
        Built<GinspectionResultFragmentData_inspection_contest,
            GinspectionResultFragmentData_inspection_contestBuilder>,
        GinspectionResultFragment_inspection_contest,
        _i2.GinspectionFragment_contest {
  GinspectionResultFragmentData_inspection_contest._();

  factory GinspectionResultFragmentData_inspection_contest(
      [void Function(GinspectionResultFragmentData_inspection_contestBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection_contest;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspection_contestBuilder b) =>
      b..G__typename = 'InspectionContest';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get comment;
  @override
  String? get byUserId;
  @override
  String? get byName;
  @override
  String? get at;
  @override
  BuiltList<int?>? get photoIds;
  @override
  int? get disputeId;
  static Serializer<GinspectionResultFragmentData_inspection_contest>
      get serializer =>
          _$ginspectionResultFragmentDataInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection_contest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection_contest? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection_contest.serializer,
        json,
      );
}

abstract class GinspectionResultFragmentData_inspection_validations
    implements
        Built<GinspectionResultFragmentData_inspection_validations,
            GinspectionResultFragmentData_inspection_validationsBuilder>,
        GinspectionResultFragment_inspection_validations,
        _i2.GinspectionFragment_validations {
  GinspectionResultFragmentData_inspection_validations._();

  factory GinspectionResultFragmentData_inspection_validations(
      [void Function(
              GinspectionResultFragmentData_inspection_validationsBuilder b)
          updates]) = _$GinspectionResultFragmentData_inspection_validations;

  static void _initializeBuilder(
          GinspectionResultFragmentData_inspection_validationsBuilder b) =>
      b..G__typename = 'InspectionValidation';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get userId;
  @override
  String? get name;
  @override
  String? get role;
  @override
  String? get validatedAt;
  static Serializer<GinspectionResultFragmentData_inspection_validations>
      get serializer =>
          _$ginspectionResultFragmentDataInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i4.serializers.serializeWith(
        GinspectionResultFragmentData_inspection_validations.serializer,
        this,
      ) as Map<String, dynamic>);

  static GinspectionResultFragmentData_inspection_validations? fromJson(
          Map<String, dynamic> json) =>
      _i4.serializers.deserializeWith(
        GinspectionResultFragmentData_inspection_validations.serializer,
        json,
      );
}
