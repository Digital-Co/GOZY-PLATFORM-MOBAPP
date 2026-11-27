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

part 'submit_checkout.data.gql.g.dart';

abstract class GsubmitCheckoutData
    implements Built<GsubmitCheckoutData, GsubmitCheckoutDataBuilder> {
  GsubmitCheckoutData._();

  factory GsubmitCheckoutData(
          [void Function(GsubmitCheckoutDataBuilder b) updates]) =
      _$GsubmitCheckoutData;

  static void _initializeBuilder(GsubmitCheckoutDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsubmitCheckoutData_submitCheckout? get submitCheckout;
  static Serializer<GsubmitCheckoutData> get serializer =>
      _$gsubmitCheckoutDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout
    implements
        Built<GsubmitCheckoutData_submitCheckout,
            GsubmitCheckoutData_submitCheckoutBuilder>,
        _i2.GinspectionResultFragment {
  GsubmitCheckoutData_submitCheckout._();

  factory GsubmitCheckoutData_submitCheckout(
      [void Function(GsubmitCheckoutData_submitCheckoutBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout;

  static void _initializeBuilder(GsubmitCheckoutData_submitCheckoutBuilder b) =>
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
  GsubmitCheckoutData_submitCheckout_dispute? get dispute;
  @override
  GsubmitCheckoutData_submitCheckout_viewerReview? get viewerReview;
  @override
  GsubmitCheckoutData_submitCheckout_inspection? get inspection;
  static Serializer<GsubmitCheckoutData_submitCheckout> get serializer =>
      _$gsubmitCheckoutDataSubmitCheckoutSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_dispute
    implements
        Built<GsubmitCheckoutData_submitCheckout_dispute,
            GsubmitCheckoutData_submitCheckout_disputeBuilder>,
        _i2.GinspectionResultFragment_dispute,
        _i3.GdisputeFragment {
  GsubmitCheckoutData_submitCheckout_dispute._();

  factory GsubmitCheckoutData_submitCheckout_dispute(
      [void Function(GsubmitCheckoutData_submitCheckout_disputeBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_dispute;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_disputeBuilder b) =>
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
  BuiltList<GsubmitCheckoutData_submitCheckout_dispute_timeline?>? get timeline;
  @override
  GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GsubmitCheckoutData_submitCheckout_dispute_statements?>?
      get statements;
  @override
  BuiltList<GsubmitCheckoutData_submitCheckout_dispute_decisions?>?
      get decisions;
  static Serializer<GsubmitCheckoutData_submitCheckout_dispute>
      get serializer => _$gsubmitCheckoutDataSubmitCheckoutDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_dispute.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_dispute_timeline
    implements
        Built<GsubmitCheckoutData_submitCheckout_dispute_timeline,
            GsubmitCheckoutData_submitCheckout_dispute_timelineBuilder>,
        _i2.GinspectionResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GsubmitCheckoutData_submitCheckout_dispute_timeline._();

  factory GsubmitCheckoutData_submitCheckout_dispute_timeline(
      [void Function(
              GsubmitCheckoutData_submitCheckout_dispute_timelineBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_dispute_timeline;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GsubmitCheckoutData_submitCheckout_dispute_timeline>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_timeline.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement
    implements
        Built<GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement,
            GsubmitCheckoutData_submitCheckout_dispute_amicableAgreementBuilder>,
        _i2.GinspectionResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement._();

  factory GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement(
          [void Function(
                  GsubmitCheckoutData_submitCheckout_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_dispute_amicableAgreementBuilder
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
          GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_amicableAgreement.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_dispute_statements
    implements
        Built<GsubmitCheckoutData_submitCheckout_dispute_statements,
            GsubmitCheckoutData_submitCheckout_dispute_statementsBuilder>,
        _i2.GinspectionResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GsubmitCheckoutData_submitCheckout_dispute_statements._();

  factory GsubmitCheckoutData_submitCheckout_dispute_statements(
      [void Function(
              GsubmitCheckoutData_submitCheckout_dispute_statementsBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_dispute_statements;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_dispute_statementsBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_dispute_statements>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_statements.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_dispute_decisions
    implements
        Built<GsubmitCheckoutData_submitCheckout_dispute_decisions,
            GsubmitCheckoutData_submitCheckout_dispute_decisionsBuilder>,
        _i2.GinspectionResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GsubmitCheckoutData_submitCheckout_dispute_decisions._();

  factory GsubmitCheckoutData_submitCheckout_dispute_decisions(
      [void Function(
              GsubmitCheckoutData_submitCheckout_dispute_decisionsBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_dispute_decisions;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_dispute_decisionsBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_dispute_decisions>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_dispute_decisions.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_viewerReview
    implements
        Built<GsubmitCheckoutData_submitCheckout_viewerReview,
            GsubmitCheckoutData_submitCheckout_viewerReviewBuilder>,
        _i2.GinspectionResultFragment_viewerReview {
  GsubmitCheckoutData_submitCheckout_viewerReview._();

  factory GsubmitCheckoutData_submitCheckout_viewerReview(
      [void Function(GsubmitCheckoutData_submitCheckout_viewerReviewBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_viewerReview;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_viewerReviewBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_viewerReview>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_viewerReview.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_viewerReview? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_viewerReview.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection,
            GsubmitCheckoutData_submitCheckout_inspectionBuilder>,
        _i2.GinspectionResultFragment_inspection,
        _i4.GinspectionFragment {
  GsubmitCheckoutData_submitCheckout_inspection._();

  factory GsubmitCheckoutData_submitCheckout_inspection(
      [void Function(GsubmitCheckoutData_submitCheckout_inspectionBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspectionBuilder b) =>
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
  BuiltList<GsubmitCheckoutData_submitCheckout_inspection_checklist?>?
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
  BuiltList<GsubmitCheckoutData_submitCheckout_inspection_photos?>? get photos;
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
  GsubmitCheckoutData_submitCheckout_inspection_changeRequest?
      get changeRequest;
  @override
  GsubmitCheckoutData_submitCheckout_inspection_contest? get contest;
  @override
  BuiltList<GsubmitCheckoutData_submitCheckout_inspection_validations?>?
      get validations;
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection>
      get serializer => _$gsubmitCheckoutDataSubmitCheckoutInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection_checklist
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection_checklist,
            GsubmitCheckoutData_submitCheckout_inspection_checklistBuilder>,
        _i2.GinspectionResultFragment_inspection_checklist,
        _i4.GinspectionFragment_checklist {
  GsubmitCheckoutData_submitCheckout_inspection_checklist._();

  factory GsubmitCheckoutData_submitCheckout_inspection_checklist(
      [void Function(
              GsubmitCheckoutData_submitCheckout_inspection_checklistBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection_checklist;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspection_checklistBuilder b) =>
      b..G__typename = 'InspectionChecklistAnswer';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get key;
  @override
  bool? get present;
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection_checklist>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_checklist.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection_checklist? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_checklist.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection_photos
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection_photos,
            GsubmitCheckoutData_submitCheckout_inspection_photosBuilder>,
        _i2.GinspectionResultFragment_inspection_photos,
        _i4.GinspectionFragment_photos,
        _i5.GinspectionPhotoFragment {
  GsubmitCheckoutData_submitCheckout_inspection_photos._();

  factory GsubmitCheckoutData_submitCheckout_inspection_photos(
      [void Function(
              GsubmitCheckoutData_submitCheckout_inspection_photosBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection_photos;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspection_photosBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection_photos>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_photos.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection_photos? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_photos.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection_changeRequest
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection_changeRequest,
            GsubmitCheckoutData_submitCheckout_inspection_changeRequestBuilder>,
        _i2.GinspectionResultFragment_inspection_changeRequest,
        _i4.GinspectionFragment_changeRequest {
  GsubmitCheckoutData_submitCheckout_inspection_changeRequest._();

  factory GsubmitCheckoutData_submitCheckout_inspection_changeRequest(
      [void Function(
              GsubmitCheckoutData_submitCheckout_inspection_changeRequestBuilder
                  b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection_changeRequest;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspection_changeRequestBuilder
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
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection_changeRequest>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_changeRequest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection_changeRequest? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_changeRequest.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection_contest
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection_contest,
            GsubmitCheckoutData_submitCheckout_inspection_contestBuilder>,
        _i2.GinspectionResultFragment_inspection_contest,
        _i4.GinspectionFragment_contest {
  GsubmitCheckoutData_submitCheckout_inspection_contest._();

  factory GsubmitCheckoutData_submitCheckout_inspection_contest(
      [void Function(
              GsubmitCheckoutData_submitCheckout_inspection_contestBuilder b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection_contest;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspection_contestBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection_contest>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_contest.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection_contest? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_contest.serializer,
        json,
      );
}

abstract class GsubmitCheckoutData_submitCheckout_inspection_validations
    implements
        Built<GsubmitCheckoutData_submitCheckout_inspection_validations,
            GsubmitCheckoutData_submitCheckout_inspection_validationsBuilder>,
        _i2.GinspectionResultFragment_inspection_validations,
        _i4.GinspectionFragment_validations {
  GsubmitCheckoutData_submitCheckout_inspection_validations._();

  factory GsubmitCheckoutData_submitCheckout_inspection_validations(
      [void Function(
              GsubmitCheckoutData_submitCheckout_inspection_validationsBuilder
                  b)
          updates]) = _$GsubmitCheckoutData_submitCheckout_inspection_validations;

  static void _initializeBuilder(
          GsubmitCheckoutData_submitCheckout_inspection_validationsBuilder b) =>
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
  static Serializer<GsubmitCheckoutData_submitCheckout_inspection_validations>
      get serializer =>
          _$gsubmitCheckoutDataSubmitCheckoutInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_validations.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitCheckoutData_submitCheckout_inspection_validations? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitCheckoutData_submitCheckout_inspection_validations.serializer,
        json,
      );
}
