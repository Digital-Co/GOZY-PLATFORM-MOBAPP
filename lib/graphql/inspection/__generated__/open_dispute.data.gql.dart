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

part 'open_dispute.data.gql.g.dart';

abstract class GopenDisputeData
    implements Built<GopenDisputeData, GopenDisputeDataBuilder> {
  GopenDisputeData._();

  factory GopenDisputeData([void Function(GopenDisputeDataBuilder b) updates]) =
      _$GopenDisputeData;

  static void _initializeBuilder(GopenDisputeDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GopenDisputeData_openDispute? get openDispute;
  static Serializer<GopenDisputeData> get serializer =>
      _$gopenDisputeDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute
    implements
        Built<GopenDisputeData_openDispute,
            GopenDisputeData_openDisputeBuilder>,
        _i2.GdisputeResultFragment {
  GopenDisputeData_openDispute._();

  factory GopenDisputeData_openDispute(
          [void Function(GopenDisputeData_openDisputeBuilder b) updates]) =
      _$GopenDisputeData_openDispute;

  static void _initializeBuilder(GopenDisputeData_openDisputeBuilder b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GopenDisputeData_openDispute_dispute? get dispute;
  static Serializer<GopenDisputeData_openDispute> get serializer =>
      _$gopenDisputeDataOpenDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute_dispute
    implements
        Built<GopenDisputeData_openDispute_dispute,
            GopenDisputeData_openDispute_disputeBuilder>,
        _i2.GdisputeResultFragment_dispute,
        _i3.GdisputeFragment {
  GopenDisputeData_openDispute_dispute._();

  factory GopenDisputeData_openDispute_dispute(
      [void Function(GopenDisputeData_openDispute_disputeBuilder b)
          updates]) = _$GopenDisputeData_openDispute_dispute;

  static void _initializeBuilder(
          GopenDisputeData_openDispute_disputeBuilder b) =>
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
  BuiltList<GopenDisputeData_openDispute_dispute_timeline?>? get timeline;
  @override
  GopenDisputeData_openDispute_dispute_amicableAgreement? get amicableAgreement;
  @override
  BuiltList<GopenDisputeData_openDispute_dispute_statements?>? get statements;
  @override
  BuiltList<GopenDisputeData_openDispute_dispute_decisions?>? get decisions;
  static Serializer<GopenDisputeData_openDispute_dispute> get serializer =>
      _$gopenDisputeDataOpenDisputeDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute_dispute.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute_dispute_timeline
    implements
        Built<GopenDisputeData_openDispute_dispute_timeline,
            GopenDisputeData_openDispute_dispute_timelineBuilder>,
        _i2.GdisputeResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GopenDisputeData_openDispute_dispute_timeline._();

  factory GopenDisputeData_openDispute_dispute_timeline(
      [void Function(GopenDisputeData_openDispute_dispute_timelineBuilder b)
          updates]) = _$GopenDisputeData_openDispute_dispute_timeline;

  static void _initializeBuilder(
          GopenDisputeData_openDispute_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GopenDisputeData_openDispute_dispute_timeline>
      get serializer => _$gopenDisputeDataOpenDisputeDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute_dispute_timeline.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute_dispute_amicableAgreement
    implements
        Built<GopenDisputeData_openDispute_dispute_amicableAgreement,
            GopenDisputeData_openDispute_dispute_amicableAgreementBuilder>,
        _i2.GdisputeResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GopenDisputeData_openDispute_dispute_amicableAgreement._();

  factory GopenDisputeData_openDispute_dispute_amicableAgreement(
      [void Function(
              GopenDisputeData_openDispute_dispute_amicableAgreementBuilder b)
          updates]) = _$GopenDisputeData_openDispute_dispute_amicableAgreement;

  static void _initializeBuilder(
          GopenDisputeData_openDispute_dispute_amicableAgreementBuilder b) =>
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
  static Serializer<GopenDisputeData_openDispute_dispute_amicableAgreement>
      get serializer =>
          _$gopenDisputeDataOpenDisputeDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute_dispute_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute_dispute_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute_dispute_amicableAgreement.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute_dispute_statements
    implements
        Built<GopenDisputeData_openDispute_dispute_statements,
            GopenDisputeData_openDispute_dispute_statementsBuilder>,
        _i2.GdisputeResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GopenDisputeData_openDispute_dispute_statements._();

  factory GopenDisputeData_openDispute_dispute_statements(
      [void Function(GopenDisputeData_openDispute_dispute_statementsBuilder b)
          updates]) = _$GopenDisputeData_openDispute_dispute_statements;

  static void _initializeBuilder(
          GopenDisputeData_openDispute_dispute_statementsBuilder b) =>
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
  static Serializer<GopenDisputeData_openDispute_dispute_statements>
      get serializer =>
          _$gopenDisputeDataOpenDisputeDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute_dispute_statements.serializer,
        json,
      );
}

abstract class GopenDisputeData_openDispute_dispute_decisions
    implements
        Built<GopenDisputeData_openDispute_dispute_decisions,
            GopenDisputeData_openDispute_dispute_decisionsBuilder>,
        _i2.GdisputeResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GopenDisputeData_openDispute_dispute_decisions._();

  factory GopenDisputeData_openDispute_dispute_decisions(
      [void Function(GopenDisputeData_openDispute_dispute_decisionsBuilder b)
          updates]) = _$GopenDisputeData_openDispute_dispute_decisions;

  static void _initializeBuilder(
          GopenDisputeData_openDispute_dispute_decisionsBuilder b) =>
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
  static Serializer<GopenDisputeData_openDispute_dispute_decisions>
      get serializer => _$gopenDisputeDataOpenDisputeDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GopenDisputeData_openDispute_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GopenDisputeData_openDispute_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GopenDisputeData_openDispute_dispute_decisions.serializer,
        json,
      );
}
