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

part 'save_inspection_draft.data.gql.g.dart';

abstract class GsaveInspectionDraftData
    implements
        Built<GsaveInspectionDraftData, GsaveInspectionDraftDataBuilder> {
  GsaveInspectionDraftData._();

  factory GsaveInspectionDraftData(
          [void Function(GsaveInspectionDraftDataBuilder b) updates]) =
      _$GsaveInspectionDraftData;

  static void _initializeBuilder(GsaveInspectionDraftDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsaveInspectionDraftData_saveInspectionDraft? get saveInspectionDraft;
  static Serializer<GsaveInspectionDraftData> get serializer =>
      _$gsaveInspectionDraftDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveInspectionDraftData.serializer,
        json,
      );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft,
            GsaveInspectionDraftData_saveInspectionDraftBuilder>,
        _i2.GinspectionResultFragment {
  GsaveInspectionDraftData_saveInspectionDraft._();

  factory GsaveInspectionDraftData_saveInspectionDraft(
      [void Function(GsaveInspectionDraftData_saveInspectionDraftBuilder b)
          updates]) = _$GsaveInspectionDraftData_saveInspectionDraft;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraftBuilder b) =>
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
  GsaveInspectionDraftData_saveInspectionDraft_dispute? get dispute;
  @override
  GsaveInspectionDraftData_saveInspectionDraft_viewerReview? get viewerReview;
  @override
  GsaveInspectionDraftData_saveInspectionDraft_inspection? get inspection;
  static Serializer<GsaveInspectionDraftData_saveInspectionDraft>
      get serializer => _$gsaveInspectionDraftDataSaveInspectionDraftSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveInspectionDraftData_saveInspectionDraft.serializer,
        json,
      );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_dispute
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_dispute,
            GsaveInspectionDraftData_saveInspectionDraft_disputeBuilder>,
        _i2.GinspectionResultFragment_dispute,
        _i3.GdisputeFragment {
  GsaveInspectionDraftData_saveInspectionDraft_dispute._();

  factory GsaveInspectionDraftData_saveInspectionDraft_dispute(
      [void Function(
              GsaveInspectionDraftData_saveInspectionDraft_disputeBuilder b)
          updates]) = _$GsaveInspectionDraftData_saveInspectionDraft_dispute;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_disputeBuilder b) =>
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
  BuiltList<GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline?>?
      get timeline;
  @override
  GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GsaveInspectionDraftData_saveInspectionDraft_dispute_statements?>?
      get statements;
  @override
  BuiltList<GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions?>?
      get decisions;
  static Serializer<GsaveInspectionDraftData_saveInspectionDraft_dispute>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute.serializer,
        json,
      );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline,
            GsaveInspectionDraftData_saveInspectionDraft_dispute_timelineBuilder>,
        _i2.GinspectionResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline._();

  factory GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_dispute_timelineBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_dispute_timelineBuilder
              b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<
          GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement
    implements
        Built<
            GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement,
            GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreementBuilder>,
        _i2.GinspectionResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement._();

  factory GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreementBuilder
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
          GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_dispute_statements
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_dispute_statements,
            GsaveInspectionDraftData_saveInspectionDraft_dispute_statementsBuilder>,
        _i2.GinspectionResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GsaveInspectionDraftData_saveInspectionDraft_dispute_statements._();

  factory GsaveInspectionDraftData_saveInspectionDraft_dispute_statements(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_dispute_statementsBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_dispute_statements;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_dispute_statementsBuilder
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
  static Serializer<
          GsaveInspectionDraftData_saveInspectionDraft_dispute_statements>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_dispute_statements
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions,
            GsaveInspectionDraftData_saveInspectionDraft_dispute_decisionsBuilder>,
        _i2.GinspectionResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions._();

  factory GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_dispute_decisionsBuilder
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
  static Serializer<
          GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_dispute_decisions
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_viewerReview
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_viewerReview,
            GsaveInspectionDraftData_saveInspectionDraft_viewerReviewBuilder>,
        _i2.GinspectionResultFragment_viewerReview {
  GsaveInspectionDraftData_saveInspectionDraft_viewerReview._();

  factory GsaveInspectionDraftData_saveInspectionDraft_viewerReview(
      [void Function(
              GsaveInspectionDraftData_saveInspectionDraft_viewerReviewBuilder
                  b)
          updates]) = _$GsaveInspectionDraftData_saveInspectionDraft_viewerReview;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_viewerReviewBuilder b) =>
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
  static Serializer<GsaveInspectionDraftData_saveInspectionDraft_viewerReview>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_viewerReview.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_viewerReview? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_viewerReview.serializer,
        json,
      );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_inspection,
            GsaveInspectionDraftData_saveInspectionDraft_inspectionBuilder>,
        _i2.GinspectionResultFragment_inspection,
        _i4.GinspectionFragment {
  GsaveInspectionDraftData_saveInspectionDraft_inspection._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection(
      [void Function(
              GsaveInspectionDraftData_saveInspectionDraft_inspectionBuilder b)
          updates]) = _$GsaveInspectionDraftData_saveInspectionDraft_inspection;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspectionBuilder b) =>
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
  BuiltList<GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist?>?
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
  BuiltList<GsaveInspectionDraftData_saveInspectionDraft_inspection_photos?>?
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
  GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest?
      get changeRequest;
  @override
  GsaveInspectionDraftData_saveInspectionDraft_inspection_contest? get contest;
  @override
  BuiltList<
          GsaveInspectionDraftData_saveInspectionDraft_inspection_validations?>?
      get validations;
  static Serializer<GsaveInspectionDraftData_saveInspectionDraft_inspection>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection.serializer,
        json,
      );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist,
            GsaveInspectionDraftData_saveInspectionDraft_inspection_checklistBuilder>,
        _i2.GinspectionResultFragment_inspection_checklist,
        _i4.GinspectionFragment_checklist {
  GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_inspection_checklistBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspection_checklistBuilder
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
          GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_inspection_checklist
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection_photos
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_inspection_photos,
            GsaveInspectionDraftData_saveInspectionDraft_inspection_photosBuilder>,
        _i2.GinspectionResultFragment_inspection_photos,
        _i4.GinspectionFragment_photos,
        _i5.GinspectionPhotoFragment {
  GsaveInspectionDraftData_saveInspectionDraft_inspection_photos._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection_photos(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_inspection_photosBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_inspection_photos;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspection_photosBuilder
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
  static Serializer<
          GsaveInspectionDraftData_saveInspectionDraft_inspection_photos>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection_photos
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection_photos?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_inspection_photos
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest
    implements
        Built<
            GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest,
            GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequestBuilder>,
        _i2.GinspectionResultFragment_inspection_changeRequest,
        _i4.GinspectionFragment_changeRequest {
  GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequestBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequestBuilder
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
          GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_inspection_changeRequest
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection_contest
    implements
        Built<GsaveInspectionDraftData_saveInspectionDraft_inspection_contest,
            GsaveInspectionDraftData_saveInspectionDraft_inspection_contestBuilder>,
        _i2.GinspectionResultFragment_inspection_contest,
        _i4.GinspectionFragment_contest {
  GsaveInspectionDraftData_saveInspectionDraft_inspection_contest._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection_contest(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_inspection_contestBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_inspection_contest;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspection_contestBuilder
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
  static Serializer<
          GsaveInspectionDraftData_saveInspectionDraft_inspection_contest>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection_contest
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection_contest?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_inspection_contest
                .serializer,
            json,
          );
}

abstract class GsaveInspectionDraftData_saveInspectionDraft_inspection_validations
    implements
        Built<
            GsaveInspectionDraftData_saveInspectionDraft_inspection_validations,
            GsaveInspectionDraftData_saveInspectionDraft_inspection_validationsBuilder>,
        _i2.GinspectionResultFragment_inspection_validations,
        _i4.GinspectionFragment_validations {
  GsaveInspectionDraftData_saveInspectionDraft_inspection_validations._();

  factory GsaveInspectionDraftData_saveInspectionDraft_inspection_validations(
          [void Function(
                  GsaveInspectionDraftData_saveInspectionDraft_inspection_validationsBuilder
                      b)
              updates]) =
      _$GsaveInspectionDraftData_saveInspectionDraft_inspection_validations;

  static void _initializeBuilder(
          GsaveInspectionDraftData_saveInspectionDraft_inspection_validationsBuilder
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
          GsaveInspectionDraftData_saveInspectionDraft_inspection_validations>
      get serializer =>
          _$gsaveInspectionDraftDataSaveInspectionDraftInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveInspectionDraftData_saveInspectionDraft_inspection_validations
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveInspectionDraftData_saveInspectionDraft_inspection_validations?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GsaveInspectionDraftData_saveInspectionDraft_inspection_validations
                .serializer,
            json,
          );
}
