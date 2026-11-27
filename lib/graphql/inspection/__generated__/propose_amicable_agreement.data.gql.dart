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

part 'propose_amicable_agreement.data.gql.g.dart';

abstract class GproposeAmicableAgreementData
    implements
        Built<GproposeAmicableAgreementData,
            GproposeAmicableAgreementDataBuilder> {
  GproposeAmicableAgreementData._();

  factory GproposeAmicableAgreementData(
          [void Function(GproposeAmicableAgreementDataBuilder b) updates]) =
      _$GproposeAmicableAgreementData;

  static void _initializeBuilder(GproposeAmicableAgreementDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GproposeAmicableAgreementData_proposeAmicableAgreement?
      get proposeAmicableAgreement;
  static Serializer<GproposeAmicableAgreementData> get serializer =>
      _$gproposeAmicableAgreementDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GproposeAmicableAgreementData.serializer,
        json,
      );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement
    implements
        Built<GproposeAmicableAgreementData_proposeAmicableAgreement,
            GproposeAmicableAgreementData_proposeAmicableAgreementBuilder>,
        _i2.GdisputeResultFragment {
  GproposeAmicableAgreementData_proposeAmicableAgreement._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement(
      [void Function(
              GproposeAmicableAgreementData_proposeAmicableAgreementBuilder b)
          updates]) = _$GproposeAmicableAgreementData_proposeAmicableAgreement;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreementBuilder b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute? get dispute;
  static Serializer<GproposeAmicableAgreementData_proposeAmicableAgreement>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement.serializer,
        json,
      );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement_dispute
    implements
        Built<GproposeAmicableAgreementData_proposeAmicableAgreement_dispute,
            GproposeAmicableAgreementData_proposeAmicableAgreement_disputeBuilder>,
        _i2.GdisputeResultFragment_dispute,
        _i3.GdisputeFragment {
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement_dispute(
          [void Function(
                  GproposeAmicableAgreementData_proposeAmicableAgreement_disputeBuilder
                      b)
              updates]) =
      _$GproposeAmicableAgreementData_proposeAmicableAgreement_dispute;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreement_disputeBuilder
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
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline?>?
      get timeline;
  @override
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements?>?
      get statements;
  @override
  BuiltList<
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions?>?
      get decisions;
  static Serializer<
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement_dispute
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement_dispute?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute
                .serializer,
            json,
          );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline
    implements
        Built<
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline,
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timelineBuilder>,
        _i2.GdisputeResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline(
          [void Function(
                  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timelineBuilder
                      b)
              updates]) =
      _$GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timelineBuilder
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
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement
    implements
        Built<
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement,
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreementBuilder>,
        _i2.GdisputeResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement(
          [void Function(
                  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreementBuilder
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
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements
    implements
        Built<
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements,
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statementsBuilder>,
        _i2.GdisputeResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements(
          [void Function(
                  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statementsBuilder
                      b)
              updates]) =
      _$GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statementsBuilder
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
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_statements
                .serializer,
            json,
          );
}

abstract class GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions
    implements
        Built<
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions,
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisionsBuilder>,
        _i2.GdisputeResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions._();

  factory GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions(
          [void Function(
                  GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions;

  static void _initializeBuilder(
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisionsBuilder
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
          GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions>
      get serializer =>
          _$gproposeAmicableAgreementDataProposeAmicableAgreementDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GproposeAmicableAgreementData_proposeAmicableAgreement_dispute_decisions
                .serializer,
            json,
          );
}
