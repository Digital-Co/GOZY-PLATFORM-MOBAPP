// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i2;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.data.gql.dart'
    as _i1;

part 'dispute_result_fragment.data.gql.g.dart';

abstract class GdisputeResultFragment {
  String get G__typename;
  int? get status;
  String? get errorMessage;
  GdisputeResultFragment_dispute? get dispute;
  Map<String, dynamic> toJson();
}

abstract class GdisputeResultFragment_dispute implements _i1.GdisputeFragment {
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
  BuiltList<GdisputeResultFragment_dispute_timeline?>? get timeline;
  @override
  GdisputeResultFragment_dispute_amicableAgreement? get amicableAgreement;
  @override
  BuiltList<GdisputeResultFragment_dispute_statements?>? get statements;
  @override
  BuiltList<GdisputeResultFragment_dispute_decisions?>? get decisions;
  @override
  Map<String, dynamic> toJson();
}

abstract class GdisputeResultFragment_dispute_timeline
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

abstract class GdisputeResultFragment_dispute_amicableAgreement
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

abstract class GdisputeResultFragment_dispute_statements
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

abstract class GdisputeResultFragment_dispute_decisions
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

abstract class GdisputeResultFragmentData
    implements
        Built<GdisputeResultFragmentData, GdisputeResultFragmentDataBuilder>,
        GdisputeResultFragment {
  GdisputeResultFragmentData._();

  factory GdisputeResultFragmentData(
          [void Function(GdisputeResultFragmentDataBuilder b) updates]) =
      _$GdisputeResultFragmentData;

  static void _initializeBuilder(GdisputeResultFragmentDataBuilder b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GdisputeResultFragmentData_dispute? get dispute;
  static Serializer<GdisputeResultFragmentData> get serializer =>
      _$gdisputeResultFragmentDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData.serializer,
        json,
      );
}

abstract class GdisputeResultFragmentData_dispute
    implements
        Built<GdisputeResultFragmentData_dispute,
            GdisputeResultFragmentData_disputeBuilder>,
        GdisputeResultFragment_dispute,
        _i1.GdisputeFragment {
  GdisputeResultFragmentData_dispute._();

  factory GdisputeResultFragmentData_dispute(
      [void Function(GdisputeResultFragmentData_disputeBuilder b)
          updates]) = _$GdisputeResultFragmentData_dispute;

  static void _initializeBuilder(GdisputeResultFragmentData_disputeBuilder b) =>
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
  BuiltList<GdisputeResultFragmentData_dispute_timeline?>? get timeline;
  @override
  GdisputeResultFragmentData_dispute_amicableAgreement? get amicableAgreement;
  @override
  BuiltList<GdisputeResultFragmentData_dispute_statements?>? get statements;
  @override
  BuiltList<GdisputeResultFragmentData_dispute_decisions?>? get decisions;
  static Serializer<GdisputeResultFragmentData_dispute> get serializer =>
      _$gdisputeResultFragmentDataDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData_dispute.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData_dispute? fromJson(
          Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData_dispute.serializer,
        json,
      );
}

abstract class GdisputeResultFragmentData_dispute_timeline
    implements
        Built<GdisputeResultFragmentData_dispute_timeline,
            GdisputeResultFragmentData_dispute_timelineBuilder>,
        GdisputeResultFragment_dispute_timeline,
        _i1.GdisputeFragment_timeline {
  GdisputeResultFragmentData_dispute_timeline._();

  factory GdisputeResultFragmentData_dispute_timeline(
      [void Function(GdisputeResultFragmentData_dispute_timelineBuilder b)
          updates]) = _$GdisputeResultFragmentData_dispute_timeline;

  static void _initializeBuilder(
          GdisputeResultFragmentData_dispute_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GdisputeResultFragmentData_dispute_timeline>
      get serializer => _$gdisputeResultFragmentDataDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData_dispute_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData_dispute_timeline? fromJson(
          Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData_dispute_timeline.serializer,
        json,
      );
}

abstract class GdisputeResultFragmentData_dispute_amicableAgreement
    implements
        Built<GdisputeResultFragmentData_dispute_amicableAgreement,
            GdisputeResultFragmentData_dispute_amicableAgreementBuilder>,
        GdisputeResultFragment_dispute_amicableAgreement,
        _i1.GdisputeFragment_amicableAgreement {
  GdisputeResultFragmentData_dispute_amicableAgreement._();

  factory GdisputeResultFragmentData_dispute_amicableAgreement(
      [void Function(
              GdisputeResultFragmentData_dispute_amicableAgreementBuilder b)
          updates]) = _$GdisputeResultFragmentData_dispute_amicableAgreement;

  static void _initializeBuilder(
          GdisputeResultFragmentData_dispute_amicableAgreementBuilder b) =>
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
  static Serializer<GdisputeResultFragmentData_dispute_amicableAgreement>
      get serializer =>
          _$gdisputeResultFragmentDataDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData_dispute_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData_dispute_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData_dispute_amicableAgreement.serializer,
        json,
      );
}

abstract class GdisputeResultFragmentData_dispute_statements
    implements
        Built<GdisputeResultFragmentData_dispute_statements,
            GdisputeResultFragmentData_dispute_statementsBuilder>,
        GdisputeResultFragment_dispute_statements,
        _i1.GdisputeFragment_statements {
  GdisputeResultFragmentData_dispute_statements._();

  factory GdisputeResultFragmentData_dispute_statements(
      [void Function(GdisputeResultFragmentData_dispute_statementsBuilder b)
          updates]) = _$GdisputeResultFragmentData_dispute_statements;

  static void _initializeBuilder(
          GdisputeResultFragmentData_dispute_statementsBuilder b) =>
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
  static Serializer<GdisputeResultFragmentData_dispute_statements>
      get serializer => _$gdisputeResultFragmentDataDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData_dispute_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData_dispute_statements? fromJson(
          Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData_dispute_statements.serializer,
        json,
      );
}

abstract class GdisputeResultFragmentData_dispute_decisions
    implements
        Built<GdisputeResultFragmentData_dispute_decisions,
            GdisputeResultFragmentData_dispute_decisionsBuilder>,
        GdisputeResultFragment_dispute_decisions,
        _i1.GdisputeFragment_decisions {
  GdisputeResultFragmentData_dispute_decisions._();

  factory GdisputeResultFragmentData_dispute_decisions(
      [void Function(GdisputeResultFragmentData_dispute_decisionsBuilder b)
          updates]) = _$GdisputeResultFragmentData_dispute_decisions;

  static void _initializeBuilder(
          GdisputeResultFragmentData_dispute_decisionsBuilder b) =>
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
  static Serializer<GdisputeResultFragmentData_dispute_decisions>
      get serializer => _$gdisputeResultFragmentDataDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GdisputeResultFragmentData_dispute_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeResultFragmentData_dispute_decisions? fromJson(
          Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GdisputeResultFragmentData_dispute_decisions.serializer,
        json,
      );
}
