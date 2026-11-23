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

part 'add_dispute_statement.data.gql.g.dart';

abstract class GaddDisputeStatementData
    implements
        Built<GaddDisputeStatementData, GaddDisputeStatementDataBuilder> {
  GaddDisputeStatementData._();

  factory GaddDisputeStatementData(
          [void Function(GaddDisputeStatementDataBuilder b) updates]) =
      _$GaddDisputeStatementData;

  static void _initializeBuilder(GaddDisputeStatementDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GaddDisputeStatementData_addDisputeStatement? get addDisputeStatement;
  static Serializer<GaddDisputeStatementData> get serializer =>
      _$gaddDisputeStatementDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GaddDisputeStatementData.serializer,
        json,
      );
}

abstract class GaddDisputeStatementData_addDisputeStatement
    implements
        Built<GaddDisputeStatementData_addDisputeStatement,
            GaddDisputeStatementData_addDisputeStatementBuilder>,
        _i2.GdisputeResultFragment {
  GaddDisputeStatementData_addDisputeStatement._();

  factory GaddDisputeStatementData_addDisputeStatement(
      [void Function(GaddDisputeStatementData_addDisputeStatementBuilder b)
          updates]) = _$GaddDisputeStatementData_addDisputeStatement;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatementBuilder b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GaddDisputeStatementData_addDisputeStatement_dispute? get dispute;
  static Serializer<GaddDisputeStatementData_addDisputeStatement>
      get serializer => _$gaddDisputeStatementDataAddDisputeStatementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GaddDisputeStatementData_addDisputeStatement.serializer,
        json,
      );
}

abstract class GaddDisputeStatementData_addDisputeStatement_dispute
    implements
        Built<GaddDisputeStatementData_addDisputeStatement_dispute,
            GaddDisputeStatementData_addDisputeStatement_disputeBuilder>,
        _i2.GdisputeResultFragment_dispute,
        _i3.GdisputeFragment {
  GaddDisputeStatementData_addDisputeStatement_dispute._();

  factory GaddDisputeStatementData_addDisputeStatement_dispute(
      [void Function(
              GaddDisputeStatementData_addDisputeStatement_disputeBuilder b)
          updates]) = _$GaddDisputeStatementData_addDisputeStatement_dispute;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatement_disputeBuilder b) =>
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
  BuiltList<GaddDisputeStatementData_addDisputeStatement_dispute_timeline?>?
      get timeline;
  @override
  GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<GaddDisputeStatementData_addDisputeStatement_dispute_statements?>?
      get statements;
  @override
  BuiltList<GaddDisputeStatementData_addDisputeStatement_dispute_decisions?>?
      get decisions;
  static Serializer<GaddDisputeStatementData_addDisputeStatement_dispute>
      get serializer =>
          _$gaddDisputeStatementDataAddDisputeStatementDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute.serializer,
        json,
      );
}

abstract class GaddDisputeStatementData_addDisputeStatement_dispute_timeline
    implements
        Built<GaddDisputeStatementData_addDisputeStatement_dispute_timeline,
            GaddDisputeStatementData_addDisputeStatement_dispute_timelineBuilder>,
        _i2.GdisputeResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GaddDisputeStatementData_addDisputeStatement_dispute_timeline._();

  factory GaddDisputeStatementData_addDisputeStatement_dispute_timeline(
          [void Function(
                  GaddDisputeStatementData_addDisputeStatement_dispute_timelineBuilder
                      b)
              updates]) =
      _$GaddDisputeStatementData_addDisputeStatement_dispute_timeline;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatement_dispute_timelineBuilder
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
          GaddDisputeStatementData_addDisputeStatement_dispute_timeline>
      get serializer =>
          _$gaddDisputeStatementDataAddDisputeStatementDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GaddDisputeStatementData_addDisputeStatement_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement
    implements
        Built<
            GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement,
            GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreementBuilder>,
        _i2.GdisputeResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement._();

  factory GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement(
          [void Function(
                  GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreementBuilder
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
          GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement>
      get serializer =>
          _$gaddDisputeStatementDataAddDisputeStatementDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GaddDisputeStatementData_addDisputeStatement_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GaddDisputeStatementData_addDisputeStatement_dispute_statements
    implements
        Built<GaddDisputeStatementData_addDisputeStatement_dispute_statements,
            GaddDisputeStatementData_addDisputeStatement_dispute_statementsBuilder>,
        _i2.GdisputeResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GaddDisputeStatementData_addDisputeStatement_dispute_statements._();

  factory GaddDisputeStatementData_addDisputeStatement_dispute_statements(
          [void Function(
                  GaddDisputeStatementData_addDisputeStatement_dispute_statementsBuilder
                      b)
              updates]) =
      _$GaddDisputeStatementData_addDisputeStatement_dispute_statements;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatement_dispute_statementsBuilder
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
          GaddDisputeStatementData_addDisputeStatement_dispute_statements>
      get serializer =>
          _$gaddDisputeStatementDataAddDisputeStatementDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GaddDisputeStatementData_addDisputeStatement_dispute_statements
                .serializer,
            json,
          );
}

abstract class GaddDisputeStatementData_addDisputeStatement_dispute_decisions
    implements
        Built<GaddDisputeStatementData_addDisputeStatement_dispute_decisions,
            GaddDisputeStatementData_addDisputeStatement_dispute_decisionsBuilder>,
        _i2.GdisputeResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GaddDisputeStatementData_addDisputeStatement_dispute_decisions._();

  factory GaddDisputeStatementData_addDisputeStatement_dispute_decisions(
          [void Function(
                  GaddDisputeStatementData_addDisputeStatement_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GaddDisputeStatementData_addDisputeStatement_dispute_decisions;

  static void _initializeBuilder(
          GaddDisputeStatementData_addDisputeStatement_dispute_decisionsBuilder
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
          GaddDisputeStatementData_addDisputeStatement_dispute_decisions>
      get serializer =>
          _$gaddDisputeStatementDataAddDisputeStatementDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GaddDisputeStatementData_addDisputeStatement_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GaddDisputeStatementData_addDisputeStatement_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GaddDisputeStatementData_addDisputeStatement_dispute_decisions
                .serializer,
            json,
          );
}
