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

part 'request_inspection_changes.data.gql.g.dart';

abstract class GrequestInspectionChangesData
    implements
        Built<GrequestInspectionChangesData,
            GrequestInspectionChangesDataBuilder> {
  GrequestInspectionChangesData._();

  factory GrequestInspectionChangesData(
          [void Function(GrequestInspectionChangesDataBuilder b) updates]) =
      _$GrequestInspectionChangesData;

  static void _initializeBuilder(GrequestInspectionChangesDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GrequestInspectionChangesData_requestInspectionChanges?
      get requestInspectionChanges;
  static Serializer<GrequestInspectionChangesData> get serializer =>
      _$grequestInspectionChangesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestInspectionChangesData.serializer,
        json,
      );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges
    implements
        Built<GrequestInspectionChangesData_requestInspectionChanges,
            GrequestInspectionChangesData_requestInspectionChangesBuilder>,
        _i2.GinspectionResultFragment {
  GrequestInspectionChangesData_requestInspectionChanges._();

  factory GrequestInspectionChangesData_requestInspectionChanges(
      [void Function(
              GrequestInspectionChangesData_requestInspectionChangesBuilder b)
          updates]) = _$GrequestInspectionChangesData_requestInspectionChanges;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChangesBuilder b) =>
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
  GrequestInspectionChangesData_requestInspectionChanges_dispute? get dispute;
  @override
  GrequestInspectionChangesData_requestInspectionChanges_viewerReview?
      get viewerReview;
  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection?
      get inspection;
  static Serializer<GrequestInspectionChangesData_requestInspectionChanges>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestInspectionChangesData_requestInspectionChanges.serializer,
        json,
      );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_dispute
    implements
        Built<GrequestInspectionChangesData_requestInspectionChanges_dispute,
            GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder>,
        _i2.GinspectionResultFragment_dispute,
        _i3.GdisputeFragment {
  GrequestInspectionChangesData_requestInspectionChanges_dispute._();

  factory GrequestInspectionChangesData_requestInspectionChanges_dispute(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_dispute;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
              b) =>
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
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>?
      get timeline;
  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>?
      get statements;
  @override
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>?
      get decisions;
  static Serializer<
          GrequestInspectionChangesData_requestInspectionChanges_dispute>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_dispute
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_dispute?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_dispute
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder>,
        _i2.GinspectionResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline._();

  factory GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder>,
        _i2.GinspectionResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement._();

  factory GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statements,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder>,
        _i2.GinspectionResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements._();

  factory GrequestInspectionChangesData_requestInspectionChanges_dispute_statements(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder>,
        _i2.GinspectionResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions._();

  factory GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_viewerReview
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_viewerReview,
            GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder>,
        _i2.GinspectionResultFragment_viewerReview {
  GrequestInspectionChangesData_requestInspectionChanges_viewerReview._();

  factory GrequestInspectionChangesData_requestInspectionChanges_viewerReview(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
              b) =>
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
  static Serializer<
          GrequestInspectionChangesData_requestInspectionChanges_viewerReview>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesViewerReviewSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_viewerReview
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_viewerReview?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_viewerReview
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection
    implements
        Built<GrequestInspectionChangesData_requestInspectionChanges_inspection,
            GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder>,
        _i2.GinspectionResultFragment_inspection,
        _i4.GinspectionFragment {
  GrequestInspectionChangesData_requestInspectionChanges_inspection._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
              b) =>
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
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>?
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
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>?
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
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest?
      get changeRequest;
  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contest?
      get contest;
  @override
  BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>?
      get validations;
  static Serializer<
          GrequestInspectionChangesData_requestInspectionChanges_inspection>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder>,
        _i2.GinspectionResultFragment_inspection_checklist,
        _i4.GinspectionFragment_checklist {
  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionChecklistSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photos,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder>,
        _i2.GinspectionResultFragment_inspection_photos,
        _i4.GinspectionFragment_photos,
        _i5.GinspectionPhotoFragment {
  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection_photos(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder>,
        _i2.GinspectionResultFragment_inspection_changeRequest,
        _i4.GinspectionFragment_changeRequest {
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionChangeRequestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contest,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder>,
        _i2.GinspectionResultFragment_inspection_contest,
        _i4.GinspectionFragment_contest {
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contest._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection_contest(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_inspection_contest>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionContestSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection_contest?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
                .serializer,
            json,
          );
}

abstract class GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
    implements
        Built<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validations,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder>,
        _i2.GinspectionResultFragment_inspection_validations,
        _i4.GinspectionFragment_validations {
  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations._();

  factory GrequestInspectionChangesData_requestInspectionChanges_inspection_validations(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder
                      b)
              updates]) =
      _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations;

  static void _initializeBuilder(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder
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
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations>
      get serializer =>
          _$grequestInspectionChangesDataRequestInspectionChangesInspectionValidationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
                .serializer,
            json,
          );
}
