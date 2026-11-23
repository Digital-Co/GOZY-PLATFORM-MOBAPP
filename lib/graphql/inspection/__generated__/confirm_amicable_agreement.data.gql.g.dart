// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_amicable_agreement.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GconfirmAmicableAgreementData>
    _$gconfirmAmicableAgreementDataSerializer =
    new _$GconfirmAmicableAgreementDataSerializer();
Serializer<GconfirmAmicableAgreementData_confirmAmicableAgreement>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreementSerializer();
Serializer<GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeSerializer();
Serializer<
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeTimelineSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineSerializer();
Serializer<
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeAmicableAgreementSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementSerializer();
Serializer<
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeStatementsSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsSerializer();
Serializer<
        GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions>
    _$gconfirmAmicableAgreementDataConfirmAmicableAgreementDisputeDecisionsSerializer =
    new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsSerializer();

class _$GconfirmAmicableAgreementDataSerializer
    implements StructuredSerializer<GconfirmAmicableAgreementData> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData,
    _$GconfirmAmicableAgreementData
  ];
  @override
  final String wireName = 'GconfirmAmicableAgreementData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GconfirmAmicableAgreementData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.confirmAmicableAgreement;
    if (value != null) {
      result
        ..add('confirmAmicableAgreement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GconfirmAmicableAgreementData_confirmAmicableAgreement)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GconfirmAmicableAgreementDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'confirmAmicableAgreement':
          result.confirmAmicableAgreement.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GconfirmAmicableAgreementData_confirmAmicableAgreement))!
              as GconfirmAmicableAgreementData_confirmAmicableAgreement);
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreementSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.errorMessage;
    if (value != null) {
      result
        ..add('errorMessage')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.dispute;
    if (value != null) {
      result
        ..add('dispute')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'errorMessage':
          result.errorMessage = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'dispute':
          result.dispute.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute))!
              as GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute);
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.reservationId;
    if (value != null) {
      result
        ..add('reservationId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.version;
    if (value != null) {
      result
        ..add('version')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.openedBy;
    if (value != null) {
      result
        ..add('openedBy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.openedByName;
    if (value != null) {
      result
        ..add('openedByName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.openedByRole;
    if (value != null) {
      result
        ..add('openedByRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.reasonCode;
    if (value != null) {
      result
        ..add('reasonCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.motive;
    if (value != null) {
      result
        ..add('motive')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.outcome;
    if (value != null) {
      result
        ..add('outcome')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.isActive;
    if (value != null) {
      result
        ..add('isActive')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.readOnly;
    if (value != null) {
      result
        ..add('readOnly')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.hasDeposit;
    if (value != null) {
      result
        ..add('hasDeposit')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.depositAmount;
    if (value != null) {
      result
        ..add('depositAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.depositStatus;
    if (value != null) {
      result
        ..add('depositStatus')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.depositRefundAmount;
    if (value != null) {
      result
        ..add('depositRefundAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.depositRetainedAmount;
    if (value != null) {
      result
        ..add('depositRetainedAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.claimAmount;
    if (value != null) {
      result
        ..add('claimAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.currency;
    if (value != null) {
      result
        ..add('currency')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('createdAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.reviewStartedAt;
    if (value != null) {
      result
        ..add('reviewStartedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.interventionRequestedAt;
    if (value != null) {
      result
        ..add('interventionRequestedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.interventionRequestedByRole;
    if (value != null) {
      result
        ..add('interventionRequestedByRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.closedAt;
    if (value != null) {
      result
        ..add('closedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.closedByRole;
    if (value != null) {
      result
        ..add('closedByRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.canAddStatement;
    if (value != null) {
      result
        ..add('canAddStatement')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canProposeAmicable;
    if (value != null) {
      result
        ..add('canProposeAmicable')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canConfirmAmicable;
    if (value != null) {
      result
        ..add('canConfirmAmicable')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canRequestIntervention;
    if (value != null) {
      result
        ..add('canRequestIntervention')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canStartReview;
    if (value != null) {
      result
        ..add('canStartReview')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canDecide;
    if (value != null) {
      result
        ..add('canDecide')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.decisionTypes;
    if (value != null) {
      result
        ..add('decisionTypes')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType.nullable(String)])));
    }
    value = object.timeline;
    if (value != null) {
      result
        ..add('timeline')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline)
            ])));
    }
    value = object.amicableAgreement;
    if (value != null) {
      result
        ..add('amicableAgreement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement)));
    }
    value = object.statements;
    if (value != null) {
      result
        ..add('statements')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements)
            ])));
    }
    value = object.decisions;
    if (value != null) {
      result
        ..add('decisions')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions)
            ])));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'version':
          result.version = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'openedBy':
          result.openedBy = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'openedByName':
          result.openedByName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'openedByRole':
          result.openedByRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'reasonCode':
          result.reasonCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'motive':
          result.motive = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'outcome':
          result.outcome = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'isActive':
          result.isActive = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'readOnly':
          result.readOnly = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'hasDeposit':
          result.hasDeposit = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'depositAmount':
          result.depositAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'depositStatus':
          result.depositStatus = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'depositRefundAmount':
          result.depositRefundAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'depositRetainedAmount':
          result.depositRetainedAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'claimAmount':
          result.claimAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'reviewStartedAt':
          result.reviewStartedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'interventionRequestedAt':
          result.interventionRequestedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'interventionRequestedByRole':
          result.interventionRequestedByRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'closedAt':
          result.closedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'closedByRole':
          result.closedByRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'canAddStatement':
          result.canAddStatement = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canProposeAmicable':
          result.canProposeAmicable = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canConfirmAmicable':
          result.canConfirmAmicable = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canRequestIntervention':
          result.canRequestIntervention = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canStartReview':
          result.canStartReview = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canDecide':
          result.canDecide = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'decisionTypes':
          result.decisionTypes.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType.nullable(String)]))!
              as BuiltList<Object?>);
          break;
        case 'timeline':
          result.timeline.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline)
              ]))! as BuiltList<Object?>);
          break;
        case 'amicableAgreement':
          result.amicableAgreement.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement))!
              as GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement);
          break;
        case 'statements':
          result.statements.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements)
              ]))! as BuiltList<Object?>);
          break;
        case 'decisions':
          result.decisions.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.at;
    if (value != null) {
      result
        ..add('at')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'at':
          result.at = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.pending;
    if (value != null) {
      result
        ..add('pending')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.proposedByRole;
    if (value != null) {
      result
        ..add('proposedByRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.hostName;
    if (value != null) {
      result
        ..add('hostName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.hostConfirmedAt;
    if (value != null) {
      result
        ..add('hostConfirmedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.guestName;
    if (value != null) {
      result
        ..add('guestName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.guestConfirmedAt;
    if (value != null) {
      result
        ..add('guestConfirmedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'pending':
          result.pending = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'proposedByRole':
          result.proposedByRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'hostName':
          result.hostName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'hostConfirmedAt':
          result.hostConfirmedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'guestName':
          result.guestName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'guestConfirmedAt':
          result.guestConfirmedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.disputeId;
    if (value != null) {
      result
        ..add('disputeId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.userId;
    if (value != null) {
      result
        ..add('userId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.role;
    if (value != null) {
      result
        ..add('role')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.content;
    if (value != null) {
      result
        ..add('content')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.attachments;
    if (value != null) {
      result
        ..add('attachments')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType.nullable(int)])));
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('createdAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'disputeId':
          result.disputeId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'userId':
          result.userId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'role':
          result.role = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'content':
          result.content = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'attachments':
          result.attachments.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType.nullable(int)]))!
              as BuiltList<Object?>);
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsSerializer
    implements
        StructuredSerializer<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions,
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
  ];
  @override
  final String wireName =
      'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.type;
    if (value != null) {
      result
        ..add('type')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.outcome;
    if (value != null) {
      result
        ..add('outcome')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.retainedAmount;
    if (value != null) {
      result
        ..add('retainedAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.refundAmount;
    if (value != null) {
      result
        ..add('refundAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.requestedAmount;
    if (value != null) {
      result
        ..add('requestedAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.currency;
    if (value != null) {
      result
        ..add('currency')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.motive;
    if (value != null) {
      result
        ..add('motive')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.attachments;
    if (value != null) {
      result
        ..add('attachments')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType.nullable(int)])));
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('createdAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'type':
          result.type = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'outcome':
          result.outcome = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'retainedAmount':
          result.retainedAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'refundAmount':
          result.refundAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'requestedAmount':
          result.requestedAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'motive':
          result.motive = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'attachments':
          result.attachments.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType.nullable(int)]))!
              as BuiltList<Object?>);
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GconfirmAmicableAgreementData extends GconfirmAmicableAgreementData {
  @override
  final String G__typename;
  @override
  final GconfirmAmicableAgreementData_confirmAmicableAgreement?
      confirmAmicableAgreement;

  factory _$GconfirmAmicableAgreementData(
          [void Function(GconfirmAmicableAgreementDataBuilder)? updates]) =>
      (new GconfirmAmicableAgreementDataBuilder()..update(updates))._build();

  _$GconfirmAmicableAgreementData._(
      {required this.G__typename, this.confirmAmicableAgreement})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GconfirmAmicableAgreementData', 'G__typename');
  }

  @override
  GconfirmAmicableAgreementData rebuild(
          void Function(GconfirmAmicableAgreementDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementDataBuilder toBuilder() =>
      new GconfirmAmicableAgreementDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GconfirmAmicableAgreementData &&
        G__typename == other.G__typename &&
        confirmAmicableAgreement == other.confirmAmicableAgreement;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, confirmAmicableAgreement.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GconfirmAmicableAgreementData')
          ..add('G__typename', G__typename)
          ..add('confirmAmicableAgreement', confirmAmicableAgreement))
        .toString();
  }
}

class GconfirmAmicableAgreementDataBuilder
    implements
        Builder<GconfirmAmicableAgreementData,
            GconfirmAmicableAgreementDataBuilder> {
  _$GconfirmAmicableAgreementData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder?
      _confirmAmicableAgreement;
  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder
      get confirmAmicableAgreement => _$this._confirmAmicableAgreement ??=
          new GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder();
  set confirmAmicableAgreement(
          GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder?
              confirmAmicableAgreement) =>
      _$this._confirmAmicableAgreement = confirmAmicableAgreement;

  GconfirmAmicableAgreementDataBuilder() {
    GconfirmAmicableAgreementData._initializeBuilder(this);
  }

  GconfirmAmicableAgreementDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _confirmAmicableAgreement = $v.confirmAmicableAgreement?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GconfirmAmicableAgreementData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GconfirmAmicableAgreementData;
  }

  @override
  void update(void Function(GconfirmAmicableAgreementDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData build() => _build();

  _$GconfirmAmicableAgreementData _build() {
    _$GconfirmAmicableAgreementData _$result;
    try {
      _$result = _$v ??
          new _$GconfirmAmicableAgreementData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GconfirmAmicableAgreementData', 'G__typename'),
              confirmAmicableAgreement: _confirmAmicableAgreement?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'confirmAmicableAgreement';
        _confirmAmicableAgreement?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GconfirmAmicableAgreementData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement {
  @override
  final String G__typename;
  @override
  final int? status;
  @override
  final String? errorMessage;
  @override
  final GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute? dispute;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement._(
      {required this.G__typename, this.status, this.errorMessage, this.dispute})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement rebuild(
          void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder toBuilder() =>
      new GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GconfirmAmicableAgreementData_confirmAmicableAgreement &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorMessage == other.errorMessage &&
        dispute == other.dispute;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, dispute.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorMessage', errorMessage)
          ..add('dispute', dispute))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder
    implements
        Builder<GconfirmAmicableAgreementData_confirmAmicableAgreement,
            GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _status;
  int? get status => _$this._status;
  set status(int? status) => _$this._status = status;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder?
      _dispute;
  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
      get dispute => _$this._dispute ??=
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder();
  set dispute(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder?
              dispute) =>
      _$this._dispute = dispute;

  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement._initializeBuilder(
        this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorMessage = $v.errorMessage;
      _dispute = $v.dispute?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GconfirmAmicableAgreementData_confirmAmicableAgreement other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GconfirmAmicableAgreementData_confirmAmicableAgreement;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreementBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement build() => _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement _build() {
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement _$result;
    try {
      _$result = _$v ??
          new _$GconfirmAmicableAgreementData_confirmAmicableAgreement._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GconfirmAmicableAgreementData_confirmAmicableAgreement',
                  'G__typename'),
              status: status,
              errorMessage: errorMessage,
              dispute: _dispute?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dispute';
        _dispute?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final int? reservationId;
  @override
  final int? version;
  @override
  final String? openedBy;
  @override
  final String? openedByName;
  @override
  final String? openedByRole;
  @override
  final String? reasonCode;
  @override
  final String? motive;
  @override
  final String? status;
  @override
  final String? outcome;
  @override
  final bool? isActive;
  @override
  final bool? readOnly;
  @override
  final bool? hasDeposit;
  @override
  final double? depositAmount;
  @override
  final String? depositStatus;
  @override
  final double? depositRefundAmount;
  @override
  final double? depositRetainedAmount;
  @override
  final double? claimAmount;
  @override
  final String? currency;
  @override
  final String? createdAt;
  @override
  final String? reviewStartedAt;
  @override
  final String? interventionRequestedAt;
  @override
  final String? interventionRequestedByRole;
  @override
  final String? closedAt;
  @override
  final String? closedByRole;
  @override
  final bool? canAddStatement;
  @override
  final bool? canProposeAmicable;
  @override
  final bool? canConfirmAmicable;
  @override
  final bool? canRequestIntervention;
  @override
  final bool? canStartReview;
  @override
  final bool? canDecide;
  @override
  final BuiltList<String?>? decisionTypes;
  @override
  final BuiltList<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>?
      timeline;
  @override
  final GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement?
      amicableAgreement;
  @override
  final BuiltList<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>?
      statements;
  @override
  final BuiltList<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>?
      decisions;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute._(
      {required this.G__typename,
      this.id,
      this.reservationId,
      this.version,
      this.openedBy,
      this.openedByName,
      this.openedByRole,
      this.reasonCode,
      this.motive,
      this.status,
      this.outcome,
      this.isActive,
      this.readOnly,
      this.hasDeposit,
      this.depositAmount,
      this.depositStatus,
      this.depositRefundAmount,
      this.depositRetainedAmount,
      this.claimAmount,
      this.currency,
      this.createdAt,
      this.reviewStartedAt,
      this.interventionRequestedAt,
      this.interventionRequestedByRole,
      this.closedAt,
      this.closedByRole,
      this.canAddStatement,
      this.canProposeAmicable,
      this.canConfirmAmicable,
      this.canRequestIntervention,
      this.canStartReview,
      this.canDecide,
      this.decisionTypes,
      this.timeline,
      this.amicableAgreement,
      this.statements,
      this.decisions})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute rebuild(
          void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
      toBuilder() =>
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute &&
        G__typename == other.G__typename &&
        id == other.id &&
        reservationId == other.reservationId &&
        version == other.version &&
        openedBy == other.openedBy &&
        openedByName == other.openedByName &&
        openedByRole == other.openedByRole &&
        reasonCode == other.reasonCode &&
        motive == other.motive &&
        status == other.status &&
        outcome == other.outcome &&
        isActive == other.isActive &&
        readOnly == other.readOnly &&
        hasDeposit == other.hasDeposit &&
        depositAmount == other.depositAmount &&
        depositStatus == other.depositStatus &&
        depositRefundAmount == other.depositRefundAmount &&
        depositRetainedAmount == other.depositRetainedAmount &&
        claimAmount == other.claimAmount &&
        currency == other.currency &&
        createdAt == other.createdAt &&
        reviewStartedAt == other.reviewStartedAt &&
        interventionRequestedAt == other.interventionRequestedAt &&
        interventionRequestedByRole == other.interventionRequestedByRole &&
        closedAt == other.closedAt &&
        closedByRole == other.closedByRole &&
        canAddStatement == other.canAddStatement &&
        canProposeAmicable == other.canProposeAmicable &&
        canConfirmAmicable == other.canConfirmAmicable &&
        canRequestIntervention == other.canRequestIntervention &&
        canStartReview == other.canStartReview &&
        canDecide == other.canDecide &&
        decisionTypes == other.decisionTypes &&
        timeline == other.timeline &&
        amicableAgreement == other.amicableAgreement &&
        statements == other.statements &&
        decisions == other.decisions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, openedBy.hashCode);
    _$hash = $jc(_$hash, openedByName.hashCode);
    _$hash = $jc(_$hash, openedByRole.hashCode);
    _$hash = $jc(_$hash, reasonCode.hashCode);
    _$hash = $jc(_$hash, motive.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, outcome.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jc(_$hash, readOnly.hashCode);
    _$hash = $jc(_$hash, hasDeposit.hashCode);
    _$hash = $jc(_$hash, depositAmount.hashCode);
    _$hash = $jc(_$hash, depositStatus.hashCode);
    _$hash = $jc(_$hash, depositRefundAmount.hashCode);
    _$hash = $jc(_$hash, depositRetainedAmount.hashCode);
    _$hash = $jc(_$hash, claimAmount.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, reviewStartedAt.hashCode);
    _$hash = $jc(_$hash, interventionRequestedAt.hashCode);
    _$hash = $jc(_$hash, interventionRequestedByRole.hashCode);
    _$hash = $jc(_$hash, closedAt.hashCode);
    _$hash = $jc(_$hash, closedByRole.hashCode);
    _$hash = $jc(_$hash, canAddStatement.hashCode);
    _$hash = $jc(_$hash, canProposeAmicable.hashCode);
    _$hash = $jc(_$hash, canConfirmAmicable.hashCode);
    _$hash = $jc(_$hash, canRequestIntervention.hashCode);
    _$hash = $jc(_$hash, canStartReview.hashCode);
    _$hash = $jc(_$hash, canDecide.hashCode);
    _$hash = $jc(_$hash, decisionTypes.hashCode);
    _$hash = $jc(_$hash, timeline.hashCode);
    _$hash = $jc(_$hash, amicableAgreement.hashCode);
    _$hash = $jc(_$hash, statements.hashCode);
    _$hash = $jc(_$hash, decisions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('reservationId', reservationId)
          ..add('version', version)
          ..add('openedBy', openedBy)
          ..add('openedByName', openedByName)
          ..add('openedByRole', openedByRole)
          ..add('reasonCode', reasonCode)
          ..add('motive', motive)
          ..add('status', status)
          ..add('outcome', outcome)
          ..add('isActive', isActive)
          ..add('readOnly', readOnly)
          ..add('hasDeposit', hasDeposit)
          ..add('depositAmount', depositAmount)
          ..add('depositStatus', depositStatus)
          ..add('depositRefundAmount', depositRefundAmount)
          ..add('depositRetainedAmount', depositRetainedAmount)
          ..add('claimAmount', claimAmount)
          ..add('currency', currency)
          ..add('createdAt', createdAt)
          ..add('reviewStartedAt', reviewStartedAt)
          ..add('interventionRequestedAt', interventionRequestedAt)
          ..add('interventionRequestedByRole', interventionRequestedByRole)
          ..add('closedAt', closedAt)
          ..add('closedByRole', closedByRole)
          ..add('canAddStatement', canAddStatement)
          ..add('canProposeAmicable', canProposeAmicable)
          ..add('canConfirmAmicable', canConfirmAmicable)
          ..add('canRequestIntervention', canRequestIntervention)
          ..add('canStartReview', canStartReview)
          ..add('canDecide', canDecide)
          ..add('decisionTypes', decisionTypes)
          ..add('timeline', timeline)
          ..add('amicableAgreement', amicableAgreement)
          ..add('statements', statements)
          ..add('decisions', decisions))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
    implements
        Builder<GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _openedBy;
  String? get openedBy => _$this._openedBy;
  set openedBy(String? openedBy) => _$this._openedBy = openedBy;

  String? _openedByName;
  String? get openedByName => _$this._openedByName;
  set openedByName(String? openedByName) => _$this._openedByName = openedByName;

  String? _openedByRole;
  String? get openedByRole => _$this._openedByRole;
  set openedByRole(String? openedByRole) => _$this._openedByRole = openedByRole;

  String? _reasonCode;
  String? get reasonCode => _$this._reasonCode;
  set reasonCode(String? reasonCode) => _$this._reasonCode = reasonCode;

  String? _motive;
  String? get motive => _$this._motive;
  set motive(String? motive) => _$this._motive = motive;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _outcome;
  String? get outcome => _$this._outcome;
  set outcome(String? outcome) => _$this._outcome = outcome;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(bool? isActive) => _$this._isActive = isActive;

  bool? _readOnly;
  bool? get readOnly => _$this._readOnly;
  set readOnly(bool? readOnly) => _$this._readOnly = readOnly;

  bool? _hasDeposit;
  bool? get hasDeposit => _$this._hasDeposit;
  set hasDeposit(bool? hasDeposit) => _$this._hasDeposit = hasDeposit;

  double? _depositAmount;
  double? get depositAmount => _$this._depositAmount;
  set depositAmount(double? depositAmount) =>
      _$this._depositAmount = depositAmount;

  String? _depositStatus;
  String? get depositStatus => _$this._depositStatus;
  set depositStatus(String? depositStatus) =>
      _$this._depositStatus = depositStatus;

  double? _depositRefundAmount;
  double? get depositRefundAmount => _$this._depositRefundAmount;
  set depositRefundAmount(double? depositRefundAmount) =>
      _$this._depositRefundAmount = depositRefundAmount;

  double? _depositRetainedAmount;
  double? get depositRetainedAmount => _$this._depositRetainedAmount;
  set depositRetainedAmount(double? depositRetainedAmount) =>
      _$this._depositRetainedAmount = depositRetainedAmount;

  double? _claimAmount;
  double? get claimAmount => _$this._claimAmount;
  set claimAmount(double? claimAmount) => _$this._claimAmount = claimAmount;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _reviewStartedAt;
  String? get reviewStartedAt => _$this._reviewStartedAt;
  set reviewStartedAt(String? reviewStartedAt) =>
      _$this._reviewStartedAt = reviewStartedAt;

  String? _interventionRequestedAt;
  String? get interventionRequestedAt => _$this._interventionRequestedAt;
  set interventionRequestedAt(String? interventionRequestedAt) =>
      _$this._interventionRequestedAt = interventionRequestedAt;

  String? _interventionRequestedByRole;
  String? get interventionRequestedByRole =>
      _$this._interventionRequestedByRole;
  set interventionRequestedByRole(String? interventionRequestedByRole) =>
      _$this._interventionRequestedByRole = interventionRequestedByRole;

  String? _closedAt;
  String? get closedAt => _$this._closedAt;
  set closedAt(String? closedAt) => _$this._closedAt = closedAt;

  String? _closedByRole;
  String? get closedByRole => _$this._closedByRole;
  set closedByRole(String? closedByRole) => _$this._closedByRole = closedByRole;

  bool? _canAddStatement;
  bool? get canAddStatement => _$this._canAddStatement;
  set canAddStatement(bool? canAddStatement) =>
      _$this._canAddStatement = canAddStatement;

  bool? _canProposeAmicable;
  bool? get canProposeAmicable => _$this._canProposeAmicable;
  set canProposeAmicable(bool? canProposeAmicable) =>
      _$this._canProposeAmicable = canProposeAmicable;

  bool? _canConfirmAmicable;
  bool? get canConfirmAmicable => _$this._canConfirmAmicable;
  set canConfirmAmicable(bool? canConfirmAmicable) =>
      _$this._canConfirmAmicable = canConfirmAmicable;

  bool? _canRequestIntervention;
  bool? get canRequestIntervention => _$this._canRequestIntervention;
  set canRequestIntervention(bool? canRequestIntervention) =>
      _$this._canRequestIntervention = canRequestIntervention;

  bool? _canStartReview;
  bool? get canStartReview => _$this._canStartReview;
  set canStartReview(bool? canStartReview) =>
      _$this._canStartReview = canStartReview;

  bool? _canDecide;
  bool? get canDecide => _$this._canDecide;
  set canDecide(bool? canDecide) => _$this._canDecide = canDecide;

  ListBuilder<String?>? _decisionTypes;
  ListBuilder<String?> get decisionTypes =>
      _$this._decisionTypes ??= new ListBuilder<String?>();
  set decisionTypes(ListBuilder<String?>? decisionTypes) =>
      _$this._decisionTypes = decisionTypes;

  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>?
      _timeline;
  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>
      get timeline => _$this._timeline ??= new ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>();
  set timeline(
          ListBuilder<
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?>?
              timeline) =>
      _$this._timeline = timeline;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder?
      _amicableAgreement;
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
      get amicableAgreement => _$this._amicableAgreement ??=
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder();
  set amicableAgreement(
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder?
              amicableAgreement) =>
      _$this._amicableAgreement = amicableAgreement;

  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>?
      _statements;
  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>
      get statements => _$this._statements ??= new ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>();
  set statements(
          ListBuilder<
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?>?
              statements) =>
      _$this._statements = statements;

  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>?
      _decisions;
  ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>
      get decisions => _$this._decisions ??= new ListBuilder<
          GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>();
  set decisions(
          ListBuilder<
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?>?
              decisions) =>
      _$this._decisions = decisions;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
        ._initializeBuilder(this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _reservationId = $v.reservationId;
      _version = $v.version;
      _openedBy = $v.openedBy;
      _openedByName = $v.openedByName;
      _openedByRole = $v.openedByRole;
      _reasonCode = $v.reasonCode;
      _motive = $v.motive;
      _status = $v.status;
      _outcome = $v.outcome;
      _isActive = $v.isActive;
      _readOnly = $v.readOnly;
      _hasDeposit = $v.hasDeposit;
      _depositAmount = $v.depositAmount;
      _depositStatus = $v.depositStatus;
      _depositRefundAmount = $v.depositRefundAmount;
      _depositRetainedAmount = $v.depositRetainedAmount;
      _claimAmount = $v.claimAmount;
      _currency = $v.currency;
      _createdAt = $v.createdAt;
      _reviewStartedAt = $v.reviewStartedAt;
      _interventionRequestedAt = $v.interventionRequestedAt;
      _interventionRequestedByRole = $v.interventionRequestedByRole;
      _closedAt = $v.closedAt;
      _closedByRole = $v.closedByRole;
      _canAddStatement = $v.canAddStatement;
      _canProposeAmicable = $v.canProposeAmicable;
      _canConfirmAmicable = $v.canConfirmAmicable;
      _canRequestIntervention = $v.canRequestIntervention;
      _canStartReview = $v.canStartReview;
      _canDecide = $v.canDecide;
      _decisionTypes = $v.decisionTypes?.toBuilder();
      _timeline = $v.timeline?.toBuilder();
      _amicableAgreement = $v.amicableAgreement?.toBuilder();
      _statements = $v.statements?.toBuilder();
      _decisions = $v.decisions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreement_disputeBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute build() =>
      _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute _build() {
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute _$result;
    try {
      _$result = _$v ??
          new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute',
                  'G__typename'),
              id: id,
              reservationId: reservationId,
              version: version,
              openedBy: openedBy,
              openedByName: openedByName,
              openedByRole: openedByRole,
              reasonCode: reasonCode,
              motive: motive,
              status: status,
              outcome: outcome,
              isActive: isActive,
              readOnly: readOnly,
              hasDeposit: hasDeposit,
              depositAmount: depositAmount,
              depositStatus: depositStatus,
              depositRefundAmount: depositRefundAmount,
              depositRetainedAmount: depositRetainedAmount,
              claimAmount: claimAmount,
              currency: currency,
              createdAt: createdAt,
              reviewStartedAt: reviewStartedAt,
              interventionRequestedAt: interventionRequestedAt,
              interventionRequestedByRole: interventionRequestedByRole,
              closedAt: closedAt,
              closedByRole: closedByRole,
              canAddStatement: canAddStatement,
              canProposeAmicable: canProposeAmicable,
              canConfirmAmicable: canConfirmAmicable,
              canRequestIntervention: canRequestIntervention,
              canStartReview: canStartReview,
              canDecide: canDecide,
              decisionTypes: _decisionTypes?.build(),
              timeline: _timeline?.build(),
              amicableAgreement: _amicableAgreement?.build(),
              statements: _statements?.build(),
              decisions: _decisions?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'decisionTypes';
        _decisionTypes?.build();
        _$failedField = 'timeline';
        _timeline?.build();
        _$failedField = 'amicableAgreement';
        _amicableAgreement?.build();
        _$failedField = 'statements';
        _statements?.build();
        _$failedField = 'decisions';
        _decisions?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? at;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline._(
      {required this.G__typename, this.status, this.at})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline rebuild(
          void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder
      toBuilder() =>
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline &&
        G__typename == other.G__typename &&
        status == other.status &&
        at == other.at;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('at', at))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder
    implements
        Builder<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _at;
  String? get at => _$this._at;
  set at(String? at) => _$this._at = at;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
        ._initializeBuilder(this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _at = $v.at;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timelineBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
      build() => _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
      _build() {
    final _$result = _$v ??
        new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_timeline',
                'G__typename'),
            status: status,
            at: at);
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement {
  @override
  final String G__typename;
  @override
  final bool? pending;
  @override
  final String? proposedByRole;
  @override
  final String? hostName;
  @override
  final String? hostConfirmedAt;
  @override
  final String? guestName;
  @override
  final String? guestConfirmedAt;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement._(
      {required this.G__typename,
      this.pending,
      this.proposedByRole,
      this.hostName,
      this.hostConfirmedAt,
      this.guestName,
      this.guestConfirmedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
      rebuild(
              void Function(
                      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
      toBuilder() =>
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement &&
        G__typename == other.G__typename &&
        pending == other.pending &&
        proposedByRole == other.proposedByRole &&
        hostName == other.hostName &&
        hostConfirmedAt == other.hostConfirmedAt &&
        guestName == other.guestName &&
        guestConfirmedAt == other.guestConfirmedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, pending.hashCode);
    _$hash = $jc(_$hash, proposedByRole.hashCode);
    _$hash = $jc(_$hash, hostName.hashCode);
    _$hash = $jc(_$hash, hostConfirmedAt.hashCode);
    _$hash = $jc(_$hash, guestName.hashCode);
    _$hash = $jc(_$hash, guestConfirmedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement')
          ..add('G__typename', G__typename)
          ..add('pending', pending)
          ..add('proposedByRole', proposedByRole)
          ..add('hostName', hostName)
          ..add('hostConfirmedAt', hostConfirmedAt)
          ..add('guestName', guestName)
          ..add('guestConfirmedAt', guestConfirmedAt))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
    implements
        Builder<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _pending;
  bool? get pending => _$this._pending;
  set pending(bool? pending) => _$this._pending = pending;

  String? _proposedByRole;
  String? get proposedByRole => _$this._proposedByRole;
  set proposedByRole(String? proposedByRole) =>
      _$this._proposedByRole = proposedByRole;

  String? _hostName;
  String? get hostName => _$this._hostName;
  set hostName(String? hostName) => _$this._hostName = hostName;

  String? _hostConfirmedAt;
  String? get hostConfirmedAt => _$this._hostConfirmedAt;
  set hostConfirmedAt(String? hostConfirmedAt) =>
      _$this._hostConfirmedAt = hostConfirmedAt;

  String? _guestName;
  String? get guestName => _$this._guestName;
  set guestName(String? guestName) => _$this._guestName = guestName;

  String? _guestConfirmedAt;
  String? get guestConfirmedAt => _$this._guestConfirmedAt;
  set guestConfirmedAt(String? guestConfirmedAt) =>
      _$this._guestConfirmedAt = guestConfirmedAt;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
        ._initializeBuilder(this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _pending = $v.pending;
      _proposedByRole = $v.proposedByRole;
      _hostName = $v.hostName;
      _hostConfirmedAt = $v.hostConfirmedAt;
      _guestName = $v.guestName;
      _guestConfirmedAt = $v.guestConfirmedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreementBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
      build() => _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
      _build() {
    final _$result = _$v ??
        new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_amicableAgreement',
                'G__typename'),
            pending: pending,
            proposedByRole: proposedByRole,
            hostName: hostName,
            hostConfirmedAt: hostConfirmedAt,
            guestName: guestName,
            guestConfirmedAt: guestConfirmedAt);
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final int? disputeId;
  @override
  final String? userId;
  @override
  final String? role;
  @override
  final String? content;
  @override
  final BuiltList<int?>? attachments;
  @override
  final String? createdAt;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements._(
      {required this.G__typename,
      this.id,
      this.disputeId,
      this.userId,
      this.role,
      this.content,
      this.attachments,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements rebuild(
          void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder
      toBuilder() =>
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements &&
        G__typename == other.G__typename &&
        id == other.id &&
        disputeId == other.disputeId &&
        userId == other.userId &&
        role == other.role &&
        content == other.content &&
        attachments == other.attachments &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, disputeId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, content.hashCode);
    _$hash = $jc(_$hash, attachments.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('disputeId', disputeId)
          ..add('userId', userId)
          ..add('role', role)
          ..add('content', content)
          ..add('attachments', attachments)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder
    implements
        Builder<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _role;
  String? get role => _$this._role;
  set role(String? role) => _$this._role = role;

  String? _content;
  String? get content => _$this._content;
  set content(String? content) => _$this._content = content;

  ListBuilder<int?>? _attachments;
  ListBuilder<int?> get attachments =>
      _$this._attachments ??= new ListBuilder<int?>();
  set attachments(ListBuilder<int?>? attachments) =>
      _$this._attachments = attachments;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
        ._initializeBuilder(this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _disputeId = $v.disputeId;
      _userId = $v.userId;
      _role = $v.role;
      _content = $v.content;
      _attachments = $v.attachments?.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statementsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
      build() => _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
      _build() {
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
        _$result;
    try {
      _$result = _$v ??
          new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements',
                  'G__typename'),
              id: id,
              disputeId: disputeId,
              userId: userId,
              role: role,
              content: content,
              attachments: _attachments?.build(),
              createdAt: createdAt);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attachments';
        _attachments?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_statements',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
    extends GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? type;
  @override
  final String? outcome;
  @override
  final double? retainedAmount;
  @override
  final double? refundAmount;
  @override
  final double? requestedAmount;
  @override
  final String? currency;
  @override
  final String? motive;
  @override
  final BuiltList<int?>? attachments;
  @override
  final String? createdAt;

  factory _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions(
          [void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder)?
              updates]) =>
      (new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder()
            ..update(updates))
          ._build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions._(
      {required this.G__typename,
      this.id,
      this.type,
      this.outcome,
      this.retainedAmount,
      this.refundAmount,
      this.requestedAmount,
      this.currency,
      this.motive,
      this.attachments,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions',
        'G__typename');
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions rebuild(
          void Function(
                  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder
      toBuilder() =>
          new GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions &&
        G__typename == other.G__typename &&
        id == other.id &&
        type == other.type &&
        outcome == other.outcome &&
        retainedAmount == other.retainedAmount &&
        refundAmount == other.refundAmount &&
        requestedAmount == other.requestedAmount &&
        currency == other.currency &&
        motive == other.motive &&
        attachments == other.attachments &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, outcome.hashCode);
    _$hash = $jc(_$hash, retainedAmount.hashCode);
    _$hash = $jc(_$hash, refundAmount.hashCode);
    _$hash = $jc(_$hash, requestedAmount.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, motive.hashCode);
    _$hash = $jc(_$hash, attachments.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('type', type)
          ..add('outcome', outcome)
          ..add('retainedAmount', retainedAmount)
          ..add('refundAmount', refundAmount)
          ..add('requestedAmount', requestedAmount)
          ..add('currency', currency)
          ..add('motive', motive)
          ..add('attachments', attachments)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder
    implements
        Builder<
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions,
            GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder> {
  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _outcome;
  String? get outcome => _$this._outcome;
  set outcome(String? outcome) => _$this._outcome = outcome;

  double? _retainedAmount;
  double? get retainedAmount => _$this._retainedAmount;
  set retainedAmount(double? retainedAmount) =>
      _$this._retainedAmount = retainedAmount;

  double? _refundAmount;
  double? get refundAmount => _$this._refundAmount;
  set refundAmount(double? refundAmount) => _$this._refundAmount = refundAmount;

  double? _requestedAmount;
  double? get requestedAmount => _$this._requestedAmount;
  set requestedAmount(double? requestedAmount) =>
      _$this._requestedAmount = requestedAmount;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _motive;
  String? get motive => _$this._motive;
  set motive(String? motive) => _$this._motive = motive;

  ListBuilder<int?>? _attachments;
  ListBuilder<int?> get attachments =>
      _$this._attachments ??= new ListBuilder<int?>();
  set attachments(ListBuilder<int?>? attachments) =>
      _$this._attachments = attachments;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder() {
    GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
        ._initializeBuilder(this);
  }

  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _type = $v.type;
      _outcome = $v.outcome;
      _retainedAmount = $v.retainedAmount;
      _refundAmount = $v.refundAmount;
      _requestedAmount = $v.requestedAmount;
      _currency = $v.currency;
      _motive = $v.motive;
      _attachments = $v.attachments?.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions;
  }

  @override
  void update(
      void Function(
              GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisionsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
      build() => _build();

  _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
      _build() {
    _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
        _$result;
    try {
      _$result = _$v ??
          new _$GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions',
                  'G__typename'),
              id: id,
              type: type,
              outcome: outcome,
              retainedAmount: retainedAmount,
              refundAmount: refundAmount,
              requestedAmount: requestedAmount,
              currency: currency,
              motive: motive,
              attachments: _attachments?.build(),
              createdAt: createdAt);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attachments';
        _attachments?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GconfirmAmicableAgreementData_confirmAmicableAgreement_dispute_decisions',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
