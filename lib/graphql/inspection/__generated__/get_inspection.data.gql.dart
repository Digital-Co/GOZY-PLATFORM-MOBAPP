// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.data.gql.dart'
    as _i3;
import 'package:gozy/graphql/inspection/__generated__/inspection_fragment.data.gql.dart'
    as _i4;
import 'package:gozy/graphql/inspection/__generated__/inspection_photo_fragment.data.gql.dart'
    as _i5;
import 'package:gozy/graphql/inspection/__generated__/inspection_result_fragment.data.gql.dart'
    as _i2;

part 'get_inspection.data.gql.g.dart';

abstract class GgetInspectionData
    implements Built<GgetInspectionData, GgetInspectionDataBuilder> {
  GgetInspectionData._();

  factory GgetInspectionData(
          [void Function(GgetInspectionDataBuilder b) updates]) =
      _$GgetInspectionData;

  static void _initializeBuilder(GgetInspectionDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetInspectionData_getInspection? get getInspection;
  static Serializer<GgetInspectionData> get serializer =>
      _$ggetInspectionDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection
    implements
        Built<GgetInspectionData_getInspection,
            GgetInspectionData_getInspectionBuilder>,
        _i2.GinspectionResultFragment {
  GgetInspectionData_getInspection._();

  factory GgetInspectionData_getInspection(
          [void Function(GgetInspectionData_getInspectionBuilder b) updates]) =
      _$GgetInspectionData_getInspection;

  static void _initializeBuilder(GgetInspectionData_getInspectionBuilder b) =>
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
  GgetInspectionData_getInspection_dispute? get dispute;
  @override
  GgetInspectionData_getInspection_viewerReview? get viewerReview;
  @override
  GgetInspectionData_getInspection_inspection? get inspection;
  static Serializer<GgetInspectionData_getInspection> get serializer =>
      _$ggetInspectionDataGetInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_dispute
    implements
        Built<GgetInspectionData_getInspection_dispute,
            GgetInspectionData_getInspection_disputeBuilder>,
        _i2.GinspectionResultFragment_dispute,
        _i3.GdisputeFragment {
  GgetInspectionData_getInspection_dispute._();

  factory GgetInspectionData_getInspection_dispute(
      [void Function(GgetInspectionData_getInspection_disputeBuilder b)
          updates]) = _$GgetInspectionData_getInspection_dispute;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_disputeBuilder b) =>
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
  BuiltList<GgetInspectionData_getInspection_dispute_timeline?>? get timeline;
  @override
  GgetInspectionData_getInspection_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GgetInspectionData_getInspection_dispute_statements?>?
      get statements;
  @override
  BuiltList<GgetInspectionData_getInspection_dispute_decisions?>? get decisions;
  static Serializer<GgetInspectionData_getInspection_dispute> get serializer =>
      _$ggetInspectionDataGetInspectionDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_dispute.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_dispute_timeline
    implements
        Built<GgetInspectionData_getInspection_dispute_timeline,
            GgetInspectionData_getInspection_dispute_timelineBuilder>,
        _i2.GinspectionResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GgetInspectionData_getInspection_dispute_timeline._();

  factory GgetInspectionData_getInspection_dispute_timeline(
      [void Function(GgetInspectionData_getInspection_dispute_timelineBuilder b)
          updates]) = _$GgetInspectionData_getInspection_dispute_timeline;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GgetInspectionData_getInspection_dispute_timeline>
      get serializer =>
          _$ggetInspectionDataGetInspectionDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_dispute_timeline.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_dispute_amicableAgreement
    implements
        Built<GgetInspectionData_getInspection_dispute_amicableAgreement,
            GgetInspectionData_getInspection_dispute_amicableAgreementBuilder>,
        _i2.GinspectionResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GgetInspectionData_getInspection_dispute_amicableAgreement._();

  factory GgetInspectionData_getInspection_dispute_amicableAgreement(
      [void Function(
              GgetInspectionData_getInspection_dispute_amicableAgreementBuilder
                  b)
          updates]) = _$GgetInspectionData_getInspection_dispute_amicableAgreement;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_dispute_amicableAgreementBuilder
              b) =>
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
  static Serializer<GgetInspectionData_getInspection_dispute_amicableAgreement>
      get serializer =>
          _$ggetInspectionDataGetInspectionDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_dispute_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_dispute_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_dispute_amicableAgreement.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_dispute_statements
    implements
        Built<GgetInspectionData_getInspection_dispute_statements,
            GgetInspectionData_getInspection_dispute_statementsBuilder>,
        _i2.GinspectionResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GgetInspectionData_getInspection_dispute_statements._();

  factory GgetInspectionData_getInspection_dispute_statements(
      [void Function(
              GgetInspectionData_getInspection_dispute_statementsBuilder b)
          updates]) = _$GgetInspectionData_getInspection_dispute_statements;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_dispute_statementsBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_dispute_statements>
      get serializer =>
          _$ggetInspectionDataGetInspectionDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_dispute_statements.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_dispute_decisions
    implements
        Built<GgetInspectionData_getInspection_dispute_decisions,
            GgetInspectionData_getInspection_dispute_decisionsBuilder>,
        _i2.GinspectionResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GgetInspectionData_getInspection_dispute_decisions._();

  factory GgetInspectionData_getInspection_dispute_decisions(
      [void Function(
              GgetInspectionData_getInspection_dispute_decisionsBuilder b)
          updates]) = _$GgetInspectionData_getInspection_dispute_decisions;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_dispute_decisionsBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_dispute_decisions>
      get serializer =>
          _$ggetInspectionDataGetInspectionDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_dispute_decisions.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_viewerReview
    implements
        Built<GgetInspectionData_getInspection_viewerReview,
            GgetInspectionData_getInspection_viewerReviewBuilder>,
        _i2.GinspectionResultFragment_viewerReview {
  GgetInspectionData_getInspection_viewerReview._();

  factory GgetInspectionData_getInspection_viewerReview(
      [void Function(GgetInspectionData_getInspection_viewerReviewBuilder b)
          updates]) = _$GgetInspectionData_getInspection_viewerReview;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_viewerReviewBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_viewerReview>
      get serializer => _$ggetInspectionDataGetInspectionViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_viewerReview.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_viewerReview? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_viewerReview.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection
    implements
        Built<GgetInspectionData_getInspection_inspection,
            GgetInspectionData_getInspection_inspectionBuilder>,
        _i2.GinspectionResultFragment_inspection,
        _i4.GinspectionFragment {
  GgetInspectionData_getInspection_inspection._();

  factory GgetInspectionData_getInspection_inspection(
      [void Function(GgetInspectionData_getInspection_inspectionBuilder b)
          updates]) = _$GgetInspectionData_getInspection_inspection;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspectionBuilder b) =>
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
  BuiltList<GgetInspectionData_getInspection_inspection_checklist?>?
      get checklist;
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
  BuiltList<GgetInspectionData_getInspection_inspection_photos?>? get photos;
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
  GgetInspectionData_getInspection_inspection_changeRequest? get changeRequest;
  @override
  GgetInspectionData_getInspection_inspection_contest? get contest;
  @override
  BuiltList<GgetInspectionData_getInspection_inspection_validations?>?
      get validations;
  static Serializer<GgetInspectionData_getInspection_inspection>
      get serializer => _$ggetInspectionDataGetInspectionInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection_checklist
    implements
        Built<GgetInspectionData_getInspection_inspection_checklist,
            GgetInspectionData_getInspection_inspection_checklistBuilder>,
        _i2.GinspectionResultFragment_inspection_checklist,
        _i4.GinspectionFragment_checklist {
  GgetInspectionData_getInspection_inspection_checklist._();

  factory GgetInspectionData_getInspection_inspection_checklist(
      [void Function(
              GgetInspectionData_getInspection_inspection_checklistBuilder b)
          updates]) = _$GgetInspectionData_getInspection_inspection_checklist;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspection_checklistBuilder b) =>
      b..G__typename = 'InspectionChecklistAnswer';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get key;
  @override
  bool? get present;
  static Serializer<GgetInspectionData_getInspection_inspection_checklist>
      get serializer =>
          _$ggetInspectionDataGetInspectionInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection_checklist.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection_checklist? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection_checklist.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection_photos
    implements
        Built<GgetInspectionData_getInspection_inspection_photos,
            GgetInspectionData_getInspection_inspection_photosBuilder>,
        _i2.GinspectionResultFragment_inspection_photos,
        _i4.GinspectionFragment_photos,
        _i5.GinspectionPhotoFragment {
  GgetInspectionData_getInspection_inspection_photos._();

  factory GgetInspectionData_getInspection_inspection_photos(
      [void Function(
              GgetInspectionData_getInspection_inspection_photosBuilder b)
          updates]) = _$GgetInspectionData_getInspection_inspection_photos;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspection_photosBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_inspection_photos>
      get serializer =>
          _$ggetInspectionDataGetInspectionInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection_photos.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection_photos? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection_photos.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection_changeRequest
    implements
        Built<GgetInspectionData_getInspection_inspection_changeRequest,
            GgetInspectionData_getInspection_inspection_changeRequestBuilder>,
        _i2.GinspectionResultFragment_inspection_changeRequest,
        _i4.GinspectionFragment_changeRequest {
  GgetInspectionData_getInspection_inspection_changeRequest._();

  factory GgetInspectionData_getInspection_inspection_changeRequest(
      [void Function(
              GgetInspectionData_getInspection_inspection_changeRequestBuilder
                  b)
          updates]) = _$GgetInspectionData_getInspection_inspection_changeRequest;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspection_changeRequestBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_inspection_changeRequest>
      get serializer =>
          _$ggetInspectionDataGetInspectionInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection_changeRequest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection_changeRequest? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection_changeRequest.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection_contest
    implements
        Built<GgetInspectionData_getInspection_inspection_contest,
            GgetInspectionData_getInspection_inspection_contestBuilder>,
        _i2.GinspectionResultFragment_inspection_contest,
        _i4.GinspectionFragment_contest {
  GgetInspectionData_getInspection_inspection_contest._();

  factory GgetInspectionData_getInspection_inspection_contest(
      [void Function(
              GgetInspectionData_getInspection_inspection_contestBuilder b)
          updates]) = _$GgetInspectionData_getInspection_inspection_contest;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspection_contestBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_inspection_contest>
      get serializer =>
          _$ggetInspectionDataGetInspectionInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection_contest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection_contest? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection_contest.serializer,
        json,
      );
}

abstract class GgetInspectionData_getInspection_inspection_validations
    implements
        Built<GgetInspectionData_getInspection_inspection_validations,
            GgetInspectionData_getInspection_inspection_validationsBuilder>,
        _i2.GinspectionResultFragment_inspection_validations,
        _i4.GinspectionFragment_validations {
  GgetInspectionData_getInspection_inspection_validations._();

  factory GgetInspectionData_getInspection_inspection_validations(
      [void Function(
              GgetInspectionData_getInspection_inspection_validationsBuilder b)
          updates]) = _$GgetInspectionData_getInspection_inspection_validations;

  static void _initializeBuilder(
          GgetInspectionData_getInspection_inspection_validationsBuilder b) =>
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
  static Serializer<GgetInspectionData_getInspection_inspection_validations>
      get serializer =>
          _$ggetInspectionDataGetInspectionInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionData_getInspection_inspection_validations.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionData_getInspection_inspection_validations? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionData_getInspection_inspection_validations.serializer,
        json,
      );
}
