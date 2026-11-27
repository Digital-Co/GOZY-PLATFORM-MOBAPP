// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'dispute_fragment.data.gql.g.dart';

abstract class GdisputeFragment {
  String get G__typename;
  int? get id;
  int? get reservationId;
  int? get version;
  String? get openedBy;
  String? get openedByName;
  String? get openedByRole;
  String? get reasonCode;
  String? get motive;
  String? get status;
  String? get outcome;
  bool? get isActive;
  bool? get readOnly;
  bool? get hasDeposit;
  double? get depositAmount;
  String? get depositStatus;
  double? get depositRefundAmount;
  double? get depositRetainedAmount;
  double? get claimAmount;
  String? get currency;
  String? get createdAt;
  String? get reviewStartedAt;
  String? get interventionRequestedAt;
  String? get interventionRequestedByRole;
  String? get closedAt;
  String? get closedByRole;
  bool? get canAddStatement;
  bool? get canProposeAmicable;
  bool? get canConfirmAmicable;
  bool? get canRequestIntervention;
  bool? get canStartReview;
  bool? get canDecide;
  BuiltList<String?>? get decisionTypes;
  BuiltList<GdisputeFragment_timeline?>? get timeline;
  GdisputeFragment_amicableAgreement? get amicableAgreement;
  BuiltList<GdisputeFragment_statements?>? get statements;
  BuiltList<GdisputeFragment_decisions?>? get decisions;
  Map<String, dynamic> toJson();
}

abstract class GdisputeFragment_timeline {
  String get G__typename;
  String? get status;
  String? get at;
  Map<String, dynamic> toJson();
}

abstract class GdisputeFragment_amicableAgreement {
  String get G__typename;
  bool? get pending;
  String? get proposedByRole;
  String? get hostName;
  String? get hostConfirmedAt;
  String? get guestName;
  String? get guestConfirmedAt;
  Map<String, dynamic> toJson();
}

abstract class GdisputeFragment_statements {
  String get G__typename;
  int? get id;
  int? get disputeId;
  String? get userId;
  String? get role;
  String? get content;
  BuiltList<int?>? get attachments;
  String? get createdAt;
  Map<String, dynamic> toJson();
}

abstract class GdisputeFragment_decisions {
  String get G__typename;
  int? get id;
  String? get type;
  String? get outcome;
  double? get retainedAmount;
  double? get refundAmount;
  double? get requestedAmount;
  String? get currency;
  String? get motive;
  BuiltList<int?>? get attachments;
  String? get createdAt;
  Map<String, dynamic> toJson();
}

abstract class GdisputeFragmentData
    implements
        Built<GdisputeFragmentData, GdisputeFragmentDataBuilder>,
        GdisputeFragment {
  GdisputeFragmentData._();

  factory GdisputeFragmentData(
          [void Function(GdisputeFragmentDataBuilder b) updates]) =
      _$GdisputeFragmentData;

  static void _initializeBuilder(GdisputeFragmentDataBuilder b) =>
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
  BuiltList<GdisputeFragmentData_timeline?>? get timeline;
  @override
  GdisputeFragmentData_amicableAgreement? get amicableAgreement;
  @override
  BuiltList<GdisputeFragmentData_statements?>? get statements;
  @override
  BuiltList<GdisputeFragmentData_decisions?>? get decisions;
  static Serializer<GdisputeFragmentData> get serializer =>
      _$gdisputeFragmentDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentData.serializer,
        json,
      );
}

abstract class GdisputeFragmentData_timeline
    implements
        Built<GdisputeFragmentData_timeline,
            GdisputeFragmentData_timelineBuilder>,
        GdisputeFragment_timeline {
  GdisputeFragmentData_timeline._();

  factory GdisputeFragmentData_timeline(
          [void Function(GdisputeFragmentData_timelineBuilder b) updates]) =
      _$GdisputeFragmentData_timeline;

  static void _initializeBuilder(GdisputeFragmentData_timelineBuilder b) =>
      b..G__typename = 'DisputeTimelineStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  String? get at;
  static Serializer<GdisputeFragmentData_timeline> get serializer =>
      _$gdisputeFragmentDataTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentData_timeline.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentData_timeline? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentData_timeline.serializer,
        json,
      );
}

abstract class GdisputeFragmentData_amicableAgreement
    implements
        Built<GdisputeFragmentData_amicableAgreement,
            GdisputeFragmentData_amicableAgreementBuilder>,
        GdisputeFragment_amicableAgreement {
  GdisputeFragmentData_amicableAgreement._();

  factory GdisputeFragmentData_amicableAgreement(
      [void Function(GdisputeFragmentData_amicableAgreementBuilder b)
          updates]) = _$GdisputeFragmentData_amicableAgreement;

  static void _initializeBuilder(
          GdisputeFragmentData_amicableAgreementBuilder b) =>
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
  static Serializer<GdisputeFragmentData_amicableAgreement> get serializer =>
      _$gdisputeFragmentDataAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentData_amicableAgreement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentData_amicableAgreement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentData_amicableAgreement.serializer,
        json,
      );
}

abstract class GdisputeFragmentData_statements
    implements
        Built<GdisputeFragmentData_statements,
            GdisputeFragmentData_statementsBuilder>,
        GdisputeFragment_statements {
  GdisputeFragmentData_statements._();

  factory GdisputeFragmentData_statements(
          [void Function(GdisputeFragmentData_statementsBuilder b) updates]) =
      _$GdisputeFragmentData_statements;

  static void _initializeBuilder(GdisputeFragmentData_statementsBuilder b) =>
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
  static Serializer<GdisputeFragmentData_statements> get serializer =>
      _$gdisputeFragmentDataStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentData_statements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentData_statements? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentData_statements.serializer,
        json,
      );
}

abstract class GdisputeFragmentData_decisions
    implements
        Built<GdisputeFragmentData_decisions,
            GdisputeFragmentData_decisionsBuilder>,
        GdisputeFragment_decisions {
  GdisputeFragmentData_decisions._();

  factory GdisputeFragmentData_decisions(
          [void Function(GdisputeFragmentData_decisionsBuilder b) updates]) =
      _$GdisputeFragmentData_decisions;

  static void _initializeBuilder(GdisputeFragmentData_decisionsBuilder b) =>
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
  static Serializer<GdisputeFragmentData_decisions> get serializer =>
      _$gdisputeFragmentDataDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentData_decisions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentData_decisions? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentData_decisions.serializer,
        json,
      );
}
