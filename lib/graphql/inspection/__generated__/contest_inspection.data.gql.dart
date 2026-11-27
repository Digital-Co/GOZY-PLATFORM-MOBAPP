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

part 'contest_inspection.data.gql.g.dart';

abstract class GcontestInspectionData
    implements Built<GcontestInspectionData, GcontestInspectionDataBuilder> {
  GcontestInspectionData._();

  factory GcontestInspectionData(
          [void Function(GcontestInspectionDataBuilder b) updates]) =
      _$GcontestInspectionData;

  static void _initializeBuilder(GcontestInspectionDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GcontestInspectionData_contestInspection? get contestInspection;
  static Serializer<GcontestInspectionData> get serializer =>
      _$gcontestInspectionDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection
    implements
        Built<GcontestInspectionData_contestInspection,
            GcontestInspectionData_contestInspectionBuilder>,
        _i2.GinspectionResultFragment {
  GcontestInspectionData_contestInspection._();

  factory GcontestInspectionData_contestInspection(
      [void Function(GcontestInspectionData_contestInspectionBuilder b)
          updates]) = _$GcontestInspectionData_contestInspection;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspectionBuilder b) =>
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
  GcontestInspectionData_contestInspection_dispute? get dispute;
  @override
  GcontestInspectionData_contestInspection_viewerReview? get viewerReview;
  @override
  GcontestInspectionData_contestInspection_inspection? get inspection;
  static Serializer<GcontestInspectionData_contestInspection> get serializer =>
      _$gcontestInspectionDataContestInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_dispute
    implements
        Built<GcontestInspectionData_contestInspection_dispute,
            GcontestInspectionData_contestInspection_disputeBuilder>,
        _i2.GinspectionResultFragment_dispute,
        _i3.GdisputeFragment {
  GcontestInspectionData_contestInspection_dispute._();

  factory GcontestInspectionData_contestInspection_dispute(
      [void Function(GcontestInspectionData_contestInspection_disputeBuilder b)
          updates]) = _$GcontestInspectionData_contestInspection_dispute;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_disputeBuilder b) =>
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
  BuiltList<GcontestInspectionData_contestInspection_dispute_timeline?>?
      get timeline;
  @override
  GcontestInspectionData_contestInspection_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GcontestInspectionData_contestInspection_dispute_statements?>?
      get statements;
  @override
  BuiltList<GcontestInspectionData_contestInspection_dispute_decisions?>?
      get decisions;
  static Serializer<GcontestInspectionData_contestInspection_dispute>
      get serializer =>
          _$gcontestInspectionDataContestInspectionDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_dispute.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_dispute_timeline
    implements
        Built<GcontestInspectionData_contestInspection_dispute_timeline,
            GcontestInspectionData_contestInspection_dispute_timelineBuilder>,
        _i2.GinspectionResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GcontestInspectionData_contestInspection_dispute_timeline._();

  factory GcontestInspectionData_contestInspection_dispute_timeline(
      [void Function(
              GcontestInspectionData_contestInspection_dispute_timelineBuilder
                  b)
          updates]) = _$GcontestInspectionData_contestInspection_dispute_timeline;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GcontestInspectionData_contestInspection_dispute_timeline>
      get serializer =>
          _$gcontestInspectionDataContestInspectionDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_dispute_timeline.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_dispute_amicableAgreement
    implements
        Built<
            GcontestInspectionData_contestInspection_dispute_amicableAgreement,
            GcontestInspectionData_contestInspection_dispute_amicableAgreementBuilder>,
        _i2.GinspectionResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GcontestInspectionData_contestInspection_dispute_amicableAgreement._();

  factory GcontestInspectionData_contestInspection_dispute_amicableAgreement(
          [void Function(
                  GcontestInspectionData_contestInspection_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GcontestInspectionData_contestInspection_dispute_amicableAgreement;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_dispute_amicableAgreementBuilder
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
  static Serializer<
          GcontestInspectionData_contestInspection_dispute_amicableAgreement>
      get serializer =>
          _$gcontestInspectionDataContestInspectionDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GcontestInspectionData_contestInspection_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GcontestInspectionData_contestInspection_dispute_statements
    implements
        Built<GcontestInspectionData_contestInspection_dispute_statements,
            GcontestInspectionData_contestInspection_dispute_statementsBuilder>,
        _i2.GinspectionResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GcontestInspectionData_contestInspection_dispute_statements._();

  factory GcontestInspectionData_contestInspection_dispute_statements(
      [void Function(
              GcontestInspectionData_contestInspection_dispute_statementsBuilder
                  b)
          updates]) = _$GcontestInspectionData_contestInspection_dispute_statements;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_dispute_statementsBuilder
              b) =>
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
  static Serializer<GcontestInspectionData_contestInspection_dispute_statements>
      get serializer =>
          _$gcontestInspectionDataContestInspectionDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_dispute_statements.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_dispute_decisions
    implements
        Built<GcontestInspectionData_contestInspection_dispute_decisions,
            GcontestInspectionData_contestInspection_dispute_decisionsBuilder>,
        _i2.GinspectionResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GcontestInspectionData_contestInspection_dispute_decisions._();

  factory GcontestInspectionData_contestInspection_dispute_decisions(
      [void Function(
              GcontestInspectionData_contestInspection_dispute_decisionsBuilder
                  b)
          updates]) = _$GcontestInspectionData_contestInspection_dispute_decisions;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_dispute_decisionsBuilder
              b) =>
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
  static Serializer<GcontestInspectionData_contestInspection_dispute_decisions>
      get serializer =>
          _$gcontestInspectionDataContestInspectionDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_dispute_decisions.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_viewerReview
    implements
        Built<GcontestInspectionData_contestInspection_viewerReview,
            GcontestInspectionData_contestInspection_viewerReviewBuilder>,
        _i2.GinspectionResultFragment_viewerReview {
  GcontestInspectionData_contestInspection_viewerReview._();

  factory GcontestInspectionData_contestInspection_viewerReview(
      [void Function(
              GcontestInspectionData_contestInspection_viewerReviewBuilder b)
          updates]) = _$GcontestInspectionData_contestInspection_viewerReview;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_viewerReviewBuilder b) =>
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
  static Serializer<GcontestInspectionData_contestInspection_viewerReview>
      get serializer =>
          _$gcontestInspectionDataContestInspectionViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_viewerReview.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_viewerReview? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_viewerReview.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_inspection
    implements
        Built<GcontestInspectionData_contestInspection_inspection,
            GcontestInspectionData_contestInspection_inspectionBuilder>,
        _i2.GinspectionResultFragment_inspection,
        _i4.GinspectionFragment {
  GcontestInspectionData_contestInspection_inspection._();

  factory GcontestInspectionData_contestInspection_inspection(
      [void Function(
              GcontestInspectionData_contestInspection_inspectionBuilder b)
          updates]) = _$GcontestInspectionData_contestInspection_inspection;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspectionBuilder b) =>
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
  BuiltList<GcontestInspectionData_contestInspection_inspection_checklist?>?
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
  BuiltList<GcontestInspectionData_contestInspection_inspection_photos?>?
      get photos;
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
  GcontestInspectionData_contestInspection_inspection_changeRequest?
      get changeRequest;
  @override
  GcontestInspectionData_contestInspection_inspection_contest? get contest;
  @override
  BuiltList<GcontestInspectionData_contestInspection_inspection_validations?>?
      get validations;
  static Serializer<GcontestInspectionData_contestInspection_inspection>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_inspection.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_inspection_checklist
    implements
        Built<GcontestInspectionData_contestInspection_inspection_checklist,
            GcontestInspectionData_contestInspection_inspection_checklistBuilder>,
        _i2.GinspectionResultFragment_inspection_checklist,
        _i4.GinspectionFragment_checklist {
  GcontestInspectionData_contestInspection_inspection_checklist._();

  factory GcontestInspectionData_contestInspection_inspection_checklist(
          [void Function(
                  GcontestInspectionData_contestInspection_inspection_checklistBuilder
                      b)
              updates]) =
      _$GcontestInspectionData_contestInspection_inspection_checklist;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspection_checklistBuilder
              b) =>
      b..G__typename = 'InspectionChecklistAnswer';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get key;
  @override
  bool? get present;
  static Serializer<
          GcontestInspectionData_contestInspection_inspection_checklist>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection_checklist
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection_checklist?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GcontestInspectionData_contestInspection_inspection_checklist
                .serializer,
            json,
          );
}

abstract class GcontestInspectionData_contestInspection_inspection_photos
    implements
        Built<GcontestInspectionData_contestInspection_inspection_photos,
            GcontestInspectionData_contestInspection_inspection_photosBuilder>,
        _i2.GinspectionResultFragment_inspection_photos,
        _i4.GinspectionFragment_photos,
        _i5.GinspectionPhotoFragment {
  GcontestInspectionData_contestInspection_inspection_photos._();

  factory GcontestInspectionData_contestInspection_inspection_photos(
      [void Function(
              GcontestInspectionData_contestInspection_inspection_photosBuilder
                  b)
          updates]) = _$GcontestInspectionData_contestInspection_inspection_photos;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspection_photosBuilder
              b) =>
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
  static Serializer<GcontestInspectionData_contestInspection_inspection_photos>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection_photos.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection_photos? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_inspection_photos.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_inspection_changeRequest
    implements
        Built<GcontestInspectionData_contestInspection_inspection_changeRequest,
            GcontestInspectionData_contestInspection_inspection_changeRequestBuilder>,
        _i2.GinspectionResultFragment_inspection_changeRequest,
        _i4.GinspectionFragment_changeRequest {
  GcontestInspectionData_contestInspection_inspection_changeRequest._();

  factory GcontestInspectionData_contestInspection_inspection_changeRequest(
          [void Function(
                  GcontestInspectionData_contestInspection_inspection_changeRequestBuilder
                      b)
              updates]) =
      _$GcontestInspectionData_contestInspection_inspection_changeRequest;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspection_changeRequestBuilder
              b) =>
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
  static Serializer<
          GcontestInspectionData_contestInspection_inspection_changeRequest>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection_changeRequest
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection_changeRequest?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GcontestInspectionData_contestInspection_inspection_changeRequest
                .serializer,
            json,
          );
}

abstract class GcontestInspectionData_contestInspection_inspection_contest
    implements
        Built<GcontestInspectionData_contestInspection_inspection_contest,
            GcontestInspectionData_contestInspection_inspection_contestBuilder>,
        _i2.GinspectionResultFragment_inspection_contest,
        _i4.GinspectionFragment_contest {
  GcontestInspectionData_contestInspection_inspection_contest._();

  factory GcontestInspectionData_contestInspection_inspection_contest(
      [void Function(
              GcontestInspectionData_contestInspection_inspection_contestBuilder
                  b)
          updates]) = _$GcontestInspectionData_contestInspection_inspection_contest;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspection_contestBuilder
              b) =>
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
  static Serializer<GcontestInspectionData_contestInspection_inspection_contest>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection_contest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection_contest? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GcontestInspectionData_contestInspection_inspection_contest.serializer,
        json,
      );
}

abstract class GcontestInspectionData_contestInspection_inspection_validations
    implements
        Built<GcontestInspectionData_contestInspection_inspection_validations,
            GcontestInspectionData_contestInspection_inspection_validationsBuilder>,
        _i2.GinspectionResultFragment_inspection_validations,
        _i4.GinspectionFragment_validations {
  GcontestInspectionData_contestInspection_inspection_validations._();

  factory GcontestInspectionData_contestInspection_inspection_validations(
          [void Function(
                  GcontestInspectionData_contestInspection_inspection_validationsBuilder
                      b)
              updates]) =
      _$GcontestInspectionData_contestInspection_inspection_validations;

  static void _initializeBuilder(
          GcontestInspectionData_contestInspection_inspection_validationsBuilder
              b) =>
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
  static Serializer<
          GcontestInspectionData_contestInspection_inspection_validations>
      get serializer =>
          _$gcontestInspectionDataContestInspectionInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GcontestInspectionData_contestInspection_inspection_validations
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GcontestInspectionData_contestInspection_inspection_validations?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GcontestInspectionData_contestInspection_inspection_validations
                .serializer,
            json,
          );
}
