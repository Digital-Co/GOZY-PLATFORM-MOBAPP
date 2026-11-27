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

part 'request_dispute_intervention.data.gql.g.dart';

abstract class GrequestDisputeInterventionData
    implements
        Built<GrequestDisputeInterventionData,
            GrequestDisputeInterventionDataBuilder> {
  GrequestDisputeInterventionData._();

  factory GrequestDisputeInterventionData(
          [void Function(GrequestDisputeInterventionDataBuilder b) updates]) =
      _$GrequestDisputeInterventionData;

  static void _initializeBuilder(GrequestDisputeInterventionDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GrequestDisputeInterventionData_requestDisputeIntervention?
      get requestDisputeIntervention;
  static Serializer<GrequestDisputeInterventionData> get serializer =>
      _$grequestDisputeInterventionDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestDisputeInterventionData.serializer,
        json,
      );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention
    implements
        Built<GrequestDisputeInterventionData_requestDisputeIntervention,
            GrequestDisputeInterventionData_requestDisputeInterventionBuilder>,
        _i2.GdisputeResultFragment {
  GrequestDisputeInterventionData_requestDisputeIntervention._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention(
      [void Function(
              GrequestDisputeInterventionData_requestDisputeInterventionBuilder
                  b)
          updates]) = _$GrequestDisputeInterventionData_requestDisputeIntervention;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeInterventionBuilder
              b) =>
      b..G__typename = 'DisputeResult';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get status;
  @override
  String? get errorMessage;
  @override
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute?
      get dispute;
  static Serializer<GrequestDisputeInterventionData_requestDisputeIntervention>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention.serializer,
        json,
      );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention_dispute
    implements
        Built<
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute,
            GrequestDisputeInterventionData_requestDisputeIntervention_disputeBuilder>,
        _i2.GdisputeResultFragment_dispute,
        _i3.GdisputeFragment {
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention_dispute(
          [void Function(
                  GrequestDisputeInterventionData_requestDisputeIntervention_disputeBuilder
                      b)
              updates]) =
      _$GrequestDisputeInterventionData_requestDisputeIntervention_dispute;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeIntervention_disputeBuilder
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
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline?>?
      get timeline;
  @override
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement?
      get amicableAgreement;
  @override
  BuiltList<
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements?>?
      get statements;
  @override
  BuiltList<
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions?>?
      get decisions;
  static Serializer<
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionDisputeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention_dispute
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention_dispute?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute
                .serializer,
            json,
          );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline
    implements
        Built<
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline,
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timelineBuilder>,
        _i2.GdisputeResultFragment_dispute_timeline,
        _i3.GdisputeFragment_timeline {
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline(
          [void Function(
                  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timelineBuilder
                      b)
              updates]) =
      _$GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timelineBuilder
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
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionDisputeTimelineSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_timeline
                .serializer,
            json,
          );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement
    implements
        Built<
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement,
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreementBuilder>,
        _i2.GdisputeResultFragment_dispute_amicableAgreement,
        _i3.GdisputeFragment_amicableAgreement {
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement(
          [void Function(
                  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreementBuilder
                      b)
              updates]) =
      _$GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreementBuilder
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
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionDisputeAmicableAgreementSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_amicableAgreement
                .serializer,
            json,
          );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements
    implements
        Built<
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements,
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statementsBuilder>,
        _i2.GdisputeResultFragment_dispute_statements,
        _i3.GdisputeFragment_statements {
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements(
          [void Function(
                  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statementsBuilder
                      b)
              updates]) =
      _$GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statementsBuilder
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
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionDisputeStatementsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_statements
                .serializer,
            json,
          );
}

abstract class GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions
    implements
        Built<
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions,
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisionsBuilder>,
        _i2.GdisputeResultFragment_dispute_decisions,
        _i3.GdisputeFragment_decisions {
  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions._();

  factory GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions(
          [void Function(
                  GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisionsBuilder
                      b)
              updates]) =
      _$GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions;

  static void _initializeBuilder(
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisionsBuilder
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
          GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions>
      get serializer =>
          _$grequestDisputeInterventionDataRequestDisputeInterventionDisputeDecisionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GrequestDisputeInterventionData_requestDisputeIntervention_dispute_decisions
                .serializer,
            json,
          );
}
