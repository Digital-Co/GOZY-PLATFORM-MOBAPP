// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.data.gql.dart'
    as _i3;
import 'package:gozy/graphql/inspection/__generated__/dispute_result_fragment.data.gql.dart'
    as _i2;

part 'confirm_amicable_agreement.data.gql.g.dart';

abstract class GconfirmAmicableAgreementData
    implements
        Built<GconfirmAmicableAgreementData,
            GconfirmAmicableAgreementDataBuilder> {
  GconfirmAmicableAgreementData._();

  factory GconfirmAmicableAgreementData(
          [void Function(GconfirmAmicableAgreementDataBuilder b) updates]) =
      _$GconfirmAmicableAgreementData;

  static void _initializeBuilder(GconfirmAmicableAgreementDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GconfirmAmicableAgreementData_confirmAmicableAgreement?
      get confirmAmicableAgreement;
  static Serializer<GconfirmAmicableAgreementData> get serializer =>
      _$gconfirmAmicableAgreementDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GconfirmAmicableAgreementData.serializer,
        json,
      );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement
    implements
        Built<GconfirmAmicableAgreementData_confirmAmicableAgreement,
            GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder>,
        _i2.GdisputeResultFragment {
  GconfirmAmicableAgreementData_confirmAmicableAgreement._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement(
      [void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder b)
          updates]) = _$GconfirmAmicableAgreementData_confirmAmicableAgreement;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute? get dispute;
  static Serializer<GconfirmAmicableAgreementData_confirmAmicableAgreement>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement.serializer,
        json,
      );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
    implements
        Built<GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder>,
        _i2.GdisputeResultFragment_dispute,
        _i3.GdisputeFragment {
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
                      b)
              updates]) =
      _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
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
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>?
      get timeline;
  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>?
      get statements;
  @override
  BuiltList<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>?
      get decisions;
  static Serializer<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
                .serializer,
            json,
          );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
    implements
        Built<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder>,
        _i2.GdisputeResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder
                      b)
              updates]) =
      _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder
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
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
    implements
        Built<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder>,
        _i2.GdisputeResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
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
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
    implements
        Built<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder>,
        _i2.GdisputeResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder
                      b)
              updates]) =
      _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder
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
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
                .serializer,
            json,
          );
}

abstract class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
    implements
        Built<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder>,
        _i2.GdisputeResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions._();

  factory GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions;

  static void _initializeBuilder(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder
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
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions>
      get serializer =>
          _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
                .serializer,
            json,
          );
}
