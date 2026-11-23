// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_inspection_changes.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GrequestInspectionChangesData>
    _$grequestInspectionChangesDataSerializer =
    new _$GrequestInspectionChangesDataSerializer();
Serializer<GrequestInspectionChangesData_requestInspectionChanges>
    _$grequestInspectionChangesDataRequestInspectionChangesSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChangesSerializer();
Serializer<GrequestInspectionChangesData_requestInspectionChanges_dispute>
    _$grequestInspectionChangesDataRequestInspectionChangesDisputeSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_disputeSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline>
    _$grequestInspectionChangesDataRequestInspectionChangesDisputeTimelineSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement>
    _$grequestInspectionChangesDataRequestInspectionChangesDisputeAmicableAgreementSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_dispute_statements>
    _$grequestInspectionChangesDataRequestInspectionChangesDisputeStatementsSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions>
    _$grequestInspectionChangesDataRequestInspectionChangesDisputeDecisionsSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsSerializer();
Serializer<GrequestInspectionChangesData_requestInspectionChanges_viewerReview>
    _$grequestInspectionChangesDataRequestInspectionChangesViewerReviewSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_viewerReviewSerializer();
Serializer<GrequestInspectionChangesData_requestInspectionChanges_inspection>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspectionSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionChecklistSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_inspection_photos>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionPhotosSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photosSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionChangeRequestSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_inspection_contest>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionContestSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contestSerializer();
Serializer<
        GrequestInspectionChangesData_requestInspectionChanges_inspection_validations>
    _$grequestInspectionChangesDataRequestInspectionChangesInspectionValidationsSerializer =
    new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsSerializer();

class _$GrequestInspectionChangesDataSerializer
    implements StructuredSerializer<GrequestInspectionChangesData> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData,
    _$GrequestInspectionChangesData
  ];
  @override
  final String wireName = 'GrequestInspectionChangesData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GrequestInspectionChangesData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.requestInspectionChanges;
    if (value != null) {
      result
        ..add('requestInspectionChanges')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GrequestInspectionChangesDataBuilder();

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
        case 'requestInspectionChanges':
          result.requestInspectionChanges.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges))!
              as GrequestInspectionChangesData_requestInspectionChanges);
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChangesSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges,
    _$GrequestInspectionChangesData_requestInspectionChanges
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges object,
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
    value = object.windowOpen;
    if (value != null) {
      result
        ..add('windowOpen')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.windowReason;
    if (value != null) {
      result
        ..add('windowReason')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.opensAt;
    if (value != null) {
      result
        ..add('opensAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.closesAt;
    if (value != null) {
      result
        ..add('closesAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.viewerRole;
    if (value != null) {
      result
        ..add('viewerRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.inspectionEnabled;
    if (value != null) {
      result
        ..add('inspectionEnabled')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.photoMin;
    if (value != null) {
      result
        ..add('photoMin')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.photoMax;
    if (value != null) {
      result
        ..add('photoMax')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.damagePhotoMin;
    if (value != null) {
      result
        ..add('damagePhotoMin')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.dispute;
    if (value != null) {
      result
        ..add('dispute')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_dispute)));
    }
    value = object.viewerReview;
    if (value != null) {
      result
        ..add('viewerReview')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_viewerReview)));
    }
    value = object.inspection;
    if (value != null) {
      result
        ..add('inspection')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_inspection)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChangesBuilder();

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
        case 'windowOpen':
          result.windowOpen = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'windowReason':
          result.windowReason = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'opensAt':
          result.opensAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'closesAt':
          result.closesAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'viewerRole':
          result.viewerRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'inspectionEnabled':
          result.inspectionEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'photoMin':
          result.photoMin = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'photoMax':
          result.photoMax = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'damagePhotoMin':
          result.damagePhotoMin = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'dispute':
          result.dispute.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_dispute))!
              as GrequestInspectionChangesData_requestInspectionChanges_dispute);
          break;
        case 'viewerReview':
          result.viewerReview.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_viewerReview))!
              as GrequestInspectionChangesData_requestInspectionChanges_viewerReview);
          break;
        case 'inspection':
          result.inspection.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection))!
              as GrequestInspectionChangesData_requestInspectionChanges_inspection);
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_disputeSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_dispute> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_dispute,
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_dispute';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_dispute object,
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
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline)
            ])));
    }
    value = object.amicableAgreement;
    if (value != null) {
      result
        ..add('amicableAgreement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement)));
    }
    value = object.statements;
    if (value != null) {
      result
        ..add('statements')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements)
            ])));
    }
    value = object.decisions;
    if (value != null) {
      result
        ..add('decisions')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions)
            ])));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder();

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
                    GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline)
              ]))! as BuiltList<Object?>);
          break;
        case 'amicableAgreement':
          result.amicableAgreement.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement))!
              as GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement);
          break;
        case 'statements':
          result.statements.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GrequestInspectionChangesData_requestInspectionChanges_dispute_statements)
              ]))! as BuiltList<Object?>);
          break;
        case 'decisions':
          result.decisions.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline,
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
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
  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder();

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

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement,
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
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
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder();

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

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statements> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_dispute_statements,
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_dispute_statements';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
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
  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder();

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

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions,
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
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
  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder();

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

class _$GrequestInspectionChangesData_requestInspectionChanges_viewerReviewSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_viewerReview> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_viewerReview,
    _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_viewerReview';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_viewerReview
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
    value = object.rating;
    if (value != null) {
      result
        ..add('rating')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.reviewContent;
    if (value != null) {
      result
        ..add('reviewContent')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_viewerReview
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder();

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
        case 'rating':
          result.rating = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'reviewContent':
          result.reviewContent = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspectionSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection object,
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
    value = object.type;
    if (value != null) {
      result
        ..add('type')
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
    value = object.version;
    if (value != null) {
      result
        ..add('version')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.authorId;
    if (value != null) {
      result
        ..add('authorId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.authorRole;
    if (value != null) {
      result
        ..add('authorRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.generalState;
    if (value != null) {
      result
        ..add('generalState')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.mileage;
    if (value != null) {
      result
        ..add('mileage')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.fuelLevel;
    if (value != null) {
      result
        ..add('fuelLevel')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.keysConfirmed;
    if (value != null) {
      result
        ..add('keysConfirmed')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.hasDamage;
    if (value != null) {
      result
        ..add('hasDamage')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.damageDescription;
    if (value != null) {
      result
        ..add('damageDescription')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.checklist;
    if (value != null) {
      result
        ..add('checklist')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist)
            ])));
    }
    value = object.hostValidatedAt;
    if (value != null) {
      result
        ..add('hostValidatedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.guestValidatedAt;
    if (value != null) {
      result
        ..add('guestValidatedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.contestedAt;
    if (value != null) {
      result
        ..add('contestedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.lockedAt;
    if (value != null) {
      result
        ..add('lockedAt')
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
    value = object.updatedAt;
    if (value != null) {
      result
        ..add('updatedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.photos;
    if (value != null) {
      result
        ..add('photos')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos)
            ])));
    }
    value = object.viewerRole;
    if (value != null) {
      result
        ..add('viewerRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.windowOpen;
    if (value != null) {
      result
        ..add('windowOpen')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.windowReason;
    if (value != null) {
      result
        ..add('windowReason')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.canEdit;
    if (value != null) {
      result
        ..add('canEdit')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canValidate;
    if (value != null) {
      result
        ..add('canValidate')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canContest;
    if (value != null) {
      result
        ..add('canContest')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canRequestChanges;
    if (value != null) {
      result
        ..add('canRequestChanges')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.canAddEvidence;
    if (value != null) {
      result
        ..add('canAddEvidence')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.contentHash;
    if (value != null) {
      result
        ..add('contentHash')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.changeRequest;
    if (value != null) {
      result
        ..add('changeRequest')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest)));
    }
    value = object.contest;
    if (value != null) {
      result
        ..add('contest')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GrequestInspectionChangesData_requestInspectionChanges_inspection_contest)));
    }
    value = object.validations;
    if (value != null) {
      result
        ..add('validations')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations)
            ])));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder();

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
        case 'type':
          result.type = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'version':
          result.version = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'authorId':
          result.authorId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'authorRole':
          result.authorRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'generalState':
          result.generalState = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'mileage':
          result.mileage = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'fuelLevel':
          result.fuelLevel = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'keysConfirmed':
          result.keysConfirmed = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'hasDamage':
          result.hasDamage = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'damageDescription':
          result.damageDescription = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'checklist':
          result.checklist.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist)
              ]))! as BuiltList<Object?>);
          break;
        case 'hostValidatedAt':
          result.hostValidatedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'guestValidatedAt':
          result.guestValidatedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'contestedAt':
          result.contestedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'lockedAt':
          result.lockedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updatedAt':
          result.updatedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'photos':
          result.photos.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GrequestInspectionChangesData_requestInspectionChanges_inspection_photos)
              ]))! as BuiltList<Object?>);
          break;
        case 'viewerRole':
          result.viewerRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'windowOpen':
          result.windowOpen = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'windowReason':
          result.windowReason = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'canEdit':
          result.canEdit = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canValidate':
          result.canValidate = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canContest':
          result.canContest = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canRequestChanges':
          result.canRequestChanges = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'canAddEvidence':
          result.canAddEvidence = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'contentHash':
          result.contentHash = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'changeRequest':
          result.changeRequest.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest))!
              as GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest);
          break;
        case 'contest':
          result.contest.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection_contest))!
              as GrequestInspectionChangesData_requestInspectionChanges_inspection_contest);
          break;
        case 'validations':
          result.validations.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GrequestInspectionChangesData_requestInspectionChanges_inspection_validations)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.key;
    if (value != null) {
      result
        ..add('key')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.present;
    if (value != null) {
      result
        ..add('present')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder();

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
        case 'key':
          result.key = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'present':
          result.present = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photosSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photos> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection_photos,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection_photos';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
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
    value = object.kind;
    if (value != null) {
      result
        ..add('kind')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.position;
    if (value != null) {
      result
        ..add('position')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.uploadedBy;
    if (value != null) {
      result
        ..add('uploadedBy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.uploadedByRole;
    if (value != null) {
      result
        ..add('uploadedByRole')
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
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder();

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
        case 'kind':
          result.kind = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'position':
          result.position = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'uploadedBy':
          result.uploadedBy = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'uploadedByRole':
          result.uploadedByRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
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

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.byUserId;
    if (value != null) {
      result
        ..add('byUserId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.byName;
    if (value != null) {
      result
        ..add('byName')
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
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder();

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
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'byUserId':
          result.byUserId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'byName':
          result.byName = serializers.deserialize(value,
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

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contestSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contest> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection_contest,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection_contest';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.byUserId;
    if (value != null) {
      result
        ..add('byUserId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.byName;
    if (value != null) {
      result
        ..add('byName')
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
    value = object.photoIds;
    if (value != null) {
      result
        ..add('photoIds')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType.nullable(int)])));
    }
    value = object.disputeId;
    if (value != null) {
      result
        ..add('disputeId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder();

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
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'byUserId':
          result.byUserId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'byName':
          result.byName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'at':
          result.at = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'photoIds':
          result.photoIds.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType.nullable(int)]))!
              as BuiltList<Object?>);
          break;
        case 'disputeId':
          result.disputeId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsSerializer
    implements
        StructuredSerializer<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validations> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesData_requestInspectionChanges_inspection_validations,
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
  ];
  @override
  final String wireName =
      'GrequestInspectionChangesData_requestInspectionChanges_inspection_validations';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
          object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.userId;
    if (value != null) {
      result
        ..add('userId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.name;
    if (value != null) {
      result
        ..add('name')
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
    value = object.validatedAt;
    if (value != null) {
      result
        ..add('validatedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder();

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
        case 'userId':
          result.userId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'name':
          result.name = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'role':
          result.role = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'validatedAt':
          result.validatedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesData extends GrequestInspectionChangesData {
  @override
  final String G__typename;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges?
      requestInspectionChanges;

  factory _$GrequestInspectionChangesData(
          [void Function(GrequestInspectionChangesDataBuilder)? updates]) =>
      (new GrequestInspectionChangesDataBuilder()..update(updates))._build();

  _$GrequestInspectionChangesData._(
      {required this.G__typename, this.requestInspectionChanges})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GrequestInspectionChangesData', 'G__typename');
  }

  @override
  GrequestInspectionChangesData rebuild(
          void Function(GrequestInspectionChangesDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesDataBuilder toBuilder() =>
      new GrequestInspectionChangesDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GrequestInspectionChangesData &&
        G__typename == other.G__typename &&
        requestInspectionChanges == other.requestInspectionChanges;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, requestInspectionChanges.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GrequestInspectionChangesData')
          ..add('G__typename', G__typename)
          ..add('requestInspectionChanges', requestInspectionChanges))
        .toString();
  }
}

class GrequestInspectionChangesDataBuilder
    implements
        Builder<GrequestInspectionChangesData,
            GrequestInspectionChangesDataBuilder> {
  _$GrequestInspectionChangesData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GrequestInspectionChangesData_requestInspectionChangesBuilder?
      _requestInspectionChanges;
  GrequestInspectionChangesData_requestInspectionChangesBuilder
      get requestInspectionChanges => _$this._requestInspectionChanges ??=
          new GrequestInspectionChangesData_requestInspectionChangesBuilder();
  set requestInspectionChanges(
          GrequestInspectionChangesData_requestInspectionChangesBuilder?
              requestInspectionChanges) =>
      _$this._requestInspectionChanges = requestInspectionChanges;

  GrequestInspectionChangesDataBuilder() {
    GrequestInspectionChangesData._initializeBuilder(this);
  }

  GrequestInspectionChangesDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _requestInspectionChanges = $v.requestInspectionChanges?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GrequestInspectionChangesData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GrequestInspectionChangesData;
  }

  @override
  void update(void Function(GrequestInspectionChangesDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData build() => _build();

  _$GrequestInspectionChangesData _build() {
    _$GrequestInspectionChangesData _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GrequestInspectionChangesData', 'G__typename'),
              requestInspectionChanges: _requestInspectionChanges?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'requestInspectionChanges';
        _requestInspectionChanges?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GrequestInspectionChangesData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges
    extends GrequestInspectionChangesData_requestInspectionChanges {
  @override
  final String G__typename;
  @override
  final int? status;
  @override
  final String? errorMessage;
  @override
  final bool? windowOpen;
  @override
  final String? windowReason;
  @override
  final String? opensAt;
  @override
  final String? closesAt;
  @override
  final String? viewerRole;
  @override
  final bool? inspectionEnabled;
  @override
  final int? photoMin;
  @override
  final int? photoMax;
  @override
  final int? damagePhotoMin;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_dispute? dispute;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_viewerReview?
      viewerReview;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_inspection?
      inspection;

  factory _$GrequestInspectionChangesData_requestInspectionChanges(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChangesBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChangesBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges._(
      {required this.G__typename,
      this.status,
      this.errorMessage,
      this.windowOpen,
      this.windowReason,
      this.opensAt,
      this.closesAt,
      this.viewerRole,
      this.inspectionEnabled,
      this.photoMin,
      this.photoMax,
      this.damagePhotoMin,
      this.dispute,
      this.viewerReview,
      this.inspection})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChangesBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChangesBuilder toBuilder() =>
      new GrequestInspectionChangesData_requestInspectionChangesBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GrequestInspectionChangesData_requestInspectionChanges &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorMessage == other.errorMessage &&
        windowOpen == other.windowOpen &&
        windowReason == other.windowReason &&
        opensAt == other.opensAt &&
        closesAt == other.closesAt &&
        viewerRole == other.viewerRole &&
        inspectionEnabled == other.inspectionEnabled &&
        photoMin == other.photoMin &&
        photoMax == other.photoMax &&
        damagePhotoMin == other.damagePhotoMin &&
        dispute == other.dispute &&
        viewerReview == other.viewerReview &&
        inspection == other.inspection;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, windowOpen.hashCode);
    _$hash = $jc(_$hash, windowReason.hashCode);
    _$hash = $jc(_$hash, opensAt.hashCode);
    _$hash = $jc(_$hash, closesAt.hashCode);
    _$hash = $jc(_$hash, viewerRole.hashCode);
    _$hash = $jc(_$hash, inspectionEnabled.hashCode);
    _$hash = $jc(_$hash, photoMin.hashCode);
    _$hash = $jc(_$hash, photoMax.hashCode);
    _$hash = $jc(_$hash, damagePhotoMin.hashCode);
    _$hash = $jc(_$hash, dispute.hashCode);
    _$hash = $jc(_$hash, viewerReview.hashCode);
    _$hash = $jc(_$hash, inspection.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorMessage', errorMessage)
          ..add('windowOpen', windowOpen)
          ..add('windowReason', windowReason)
          ..add('opensAt', opensAt)
          ..add('closesAt', closesAt)
          ..add('viewerRole', viewerRole)
          ..add('inspectionEnabled', inspectionEnabled)
          ..add('photoMin', photoMin)
          ..add('photoMax', photoMax)
          ..add('damagePhotoMin', damagePhotoMin)
          ..add('dispute', dispute)
          ..add('viewerReview', viewerReview)
          ..add('inspection', inspection))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChangesBuilder
    implements
        Builder<GrequestInspectionChangesData_requestInspectionChanges,
            GrequestInspectionChangesData_requestInspectionChangesBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _status;
  int? get status => _$this._status;
  set status(int? status) => _$this._status = status;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  bool? _windowOpen;
  bool? get windowOpen => _$this._windowOpen;
  set windowOpen(bool? windowOpen) => _$this._windowOpen = windowOpen;

  String? _windowReason;
  String? get windowReason => _$this._windowReason;
  set windowReason(String? windowReason) => _$this._windowReason = windowReason;

  String? _opensAt;
  String? get opensAt => _$this._opensAt;
  set opensAt(String? opensAt) => _$this._opensAt = opensAt;

  String? _closesAt;
  String? get closesAt => _$this._closesAt;
  set closesAt(String? closesAt) => _$this._closesAt = closesAt;

  String? _viewerRole;
  String? get viewerRole => _$this._viewerRole;
  set viewerRole(String? viewerRole) => _$this._viewerRole = viewerRole;

  bool? _inspectionEnabled;
  bool? get inspectionEnabled => _$this._inspectionEnabled;
  set inspectionEnabled(bool? inspectionEnabled) =>
      _$this._inspectionEnabled = inspectionEnabled;

  int? _photoMin;
  int? get photoMin => _$this._photoMin;
  set photoMin(int? photoMin) => _$this._photoMin = photoMin;

  int? _photoMax;
  int? get photoMax => _$this._photoMax;
  set photoMax(int? photoMax) => _$this._photoMax = photoMax;

  int? _damagePhotoMin;
  int? get damagePhotoMin => _$this._damagePhotoMin;
  set damagePhotoMin(int? damagePhotoMin) =>
      _$this._damagePhotoMin = damagePhotoMin;

  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder?
      _dispute;
  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
      get dispute => _$this._dispute ??=
          new GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder();
  set dispute(
          GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder?
              dispute) =>
      _$this._dispute = dispute;

  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder?
      _viewerReview;
  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
      get viewerReview => _$this._viewerReview ??=
          new GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder();
  set viewerReview(
          GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder?
              viewerReview) =>
      _$this._viewerReview = viewerReview;

  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder?
      _inspection;
  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
      get inspection => _$this._inspection ??=
          new GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder();
  set inspection(
          GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder?
              inspection) =>
      _$this._inspection = inspection;

  GrequestInspectionChangesData_requestInspectionChangesBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges._initializeBuilder(
        this);
  }

  GrequestInspectionChangesData_requestInspectionChangesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorMessage = $v.errorMessage;
      _windowOpen = $v.windowOpen;
      _windowReason = $v.windowReason;
      _opensAt = $v.opensAt;
      _closesAt = $v.closesAt;
      _viewerRole = $v.viewerRole;
      _inspectionEnabled = $v.inspectionEnabled;
      _photoMin = $v.photoMin;
      _photoMax = $v.photoMax;
      _damagePhotoMin = $v.damagePhotoMin;
      _dispute = $v.dispute?.toBuilder();
      _viewerReview = $v.viewerReview?.toBuilder();
      _inspection = $v.inspection?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GrequestInspectionChangesData_requestInspectionChanges other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GrequestInspectionChangesData_requestInspectionChanges;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChangesBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges',
                  'G__typename'),
              status: status,
              errorMessage: errorMessage,
              windowOpen: windowOpen,
              windowReason: windowReason,
              opensAt: opensAt,
              closesAt: closesAt,
              viewerRole: viewerRole,
              inspectionEnabled: inspectionEnabled,
              photoMin: photoMin,
              photoMax: photoMax,
              damagePhotoMin: damagePhotoMin,
              dispute: _dispute?.build(),
              viewerReview: _viewerReview?.build(),
              inspection: _inspection?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dispute';
        _dispute?.build();
        _$failedField = 'viewerReview';
        _viewerReview?.build();
        _$failedField = 'inspection';
        _inspection?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GrequestInspectionChangesData_requestInspectionChanges',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute
    extends GrequestInspectionChangesData_requestInspectionChanges_dispute {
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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>?
      timeline;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement?
      amicableAgreement;
  @override
  final BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>?
      statements;
  @override
  final BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>?
      decisions;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_dispute(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute._(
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
        r'GrequestInspectionChangesData_requestInspectionChanges_dispute',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_dispute &&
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute')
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

class GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
    implements
        Builder<GrequestInspectionChangesData_requestInspectionChanges_dispute,
            GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_dispute? _$v;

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
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>?
      _timeline;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>
      get timeline => _$this._timeline ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>();
  set timeline(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?>?
              timeline) =>
      _$this._timeline = timeline;

  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder?
      _amicableAgreement;
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
      get amicableAgreement => _$this._amicableAgreement ??=
          new GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder();
  set amicableAgreement(
          GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder?
              amicableAgreement) =>
      _$this._amicableAgreement = amicableAgreement;

  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>?
      _statements;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>
      get statements => _$this._statements ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>();
  set statements(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?>?
              statements) =>
      _$this._statements = statements;

  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>?
      _decisions;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>
      get decisions => _$this._decisions ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>();
  set decisions(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?>?
              decisions) =>
      _$this._decisions = decisions;

  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_dispute
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder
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
      GrequestInspectionChangesData_requestInspectionChanges_dispute other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_dispute;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_disputeBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute build() =>
      _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges_dispute
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges_dispute',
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
    extends GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? at;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline._(
      {required this.G__typename, this.status, this.at})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline &&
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('at', at))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline?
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

  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder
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
      GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_dispute_timelineBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_dispute_timeline',
                'G__typename'),
            status: status,
            at: at);
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
    extends GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement {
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

  factory _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement._(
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
        r'GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
      rebuild(
              void Function(
                      GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement &&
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement')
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

class GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement?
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

  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder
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
      GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreementBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_dispute_amicableAgreement',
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

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
    extends GrequestInspectionChangesData_requestInspectionChanges_dispute_statements {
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

  factory _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements._(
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
        r'GrequestInspectionChangesData_requestInspectionChanges_dispute_statements',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_dispute_statements &&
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_statements')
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

class GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statements,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements?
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

  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder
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
      GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_dispute_statementsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
      _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
        _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_statements
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges_dispute_statements',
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_statements',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
    extends GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions {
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

  factory _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions._(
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
        r'GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions &&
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions')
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

class GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions,
            GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions?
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

  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder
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
      GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_dispute_decisionsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
      _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
        _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions',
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
            r'GrequestInspectionChangesData_requestInspectionChanges_dispute_decisions',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview
    extends GrequestInspectionChangesData_requestInspectionChanges_viewerReview {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final double? rating;
  @override
  final String? reviewContent;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview._(
      {required this.G__typename, this.id, this.rating, this.reviewContent})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_viewerReview',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_viewerReview rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_viewerReview &&
        G__typename == other.G__typename &&
        id == other.id &&
        rating == other.rating &&
        reviewContent == other.reviewContent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, rating.hashCode);
    _$hash = $jc(_$hash, reviewContent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_viewerReview')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('rating', rating)
          ..add('reviewContent', reviewContent))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_viewerReview,
            GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  double? _rating;
  double? get rating => _$this._rating;
  set rating(double? rating) => _$this._rating = rating;

  String? _reviewContent;
  String? get reviewContent => _$this._reviewContent;
  set reviewContent(String? reviewContent) =>
      _$this._reviewContent = reviewContent;

  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_viewerReview
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _rating = $v.rating;
      _reviewContent = $v.reviewContent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_viewerReview
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_viewerReviewBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_viewerReview build() =>
      _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_viewerReview
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_viewerReview',
                'G__typename'),
            id: id,
            rating: rating,
            reviewContent: reviewContent);
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final int? reservationId;
  @override
  final String? type;
  @override
  final String? status;
  @override
  final int? version;
  @override
  final String? authorId;
  @override
  final String? authorRole;
  @override
  final String? generalState;
  @override
  final int? mileage;
  @override
  final String? fuelLevel;
  @override
  final bool? keysConfirmed;
  @override
  final bool? hasDamage;
  @override
  final String? damageDescription;
  @override
  final String? comment;
  @override
  final BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>?
      checklist;
  @override
  final String? hostValidatedAt;
  @override
  final String? guestValidatedAt;
  @override
  final String? contestedAt;
  @override
  final String? lockedAt;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  final BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>?
      photos;
  @override
  final String? viewerRole;
  @override
  final bool? windowOpen;
  @override
  final String? windowReason;
  @override
  final bool? canEdit;
  @override
  final bool? canValidate;
  @override
  final bool? canContest;
  @override
  final bool? canRequestChanges;
  @override
  final bool? canAddEvidence;
  @override
  final String? contentHash;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest?
      changeRequest;
  @override
  final GrequestInspectionChangesData_requestInspectionChanges_inspection_contest?
      contest;
  @override
  final BuiltList<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>?
      validations;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection._(
      {required this.G__typename,
      this.id,
      this.reservationId,
      this.type,
      this.status,
      this.version,
      this.authorId,
      this.authorRole,
      this.generalState,
      this.mileage,
      this.fuelLevel,
      this.keysConfirmed,
      this.hasDamage,
      this.damageDescription,
      this.comment,
      this.checklist,
      this.hostValidatedAt,
      this.guestValidatedAt,
      this.contestedAt,
      this.lockedAt,
      this.createdAt,
      this.updatedAt,
      this.photos,
      this.viewerRole,
      this.windowOpen,
      this.windowReason,
      this.canEdit,
      this.canValidate,
      this.canContest,
      this.canRequestChanges,
      this.canAddEvidence,
      this.contentHash,
      this.changeRequest,
      this.contest,
      this.validations})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection &&
        G__typename == other.G__typename &&
        id == other.id &&
        reservationId == other.reservationId &&
        type == other.type &&
        status == other.status &&
        version == other.version &&
        authorId == other.authorId &&
        authorRole == other.authorRole &&
        generalState == other.generalState &&
        mileage == other.mileage &&
        fuelLevel == other.fuelLevel &&
        keysConfirmed == other.keysConfirmed &&
        hasDamage == other.hasDamage &&
        damageDescription == other.damageDescription &&
        comment == other.comment &&
        checklist == other.checklist &&
        hostValidatedAt == other.hostValidatedAt &&
        guestValidatedAt == other.guestValidatedAt &&
        contestedAt == other.contestedAt &&
        lockedAt == other.lockedAt &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        photos == other.photos &&
        viewerRole == other.viewerRole &&
        windowOpen == other.windowOpen &&
        windowReason == other.windowReason &&
        canEdit == other.canEdit &&
        canValidate == other.canValidate &&
        canContest == other.canContest &&
        canRequestChanges == other.canRequestChanges &&
        canAddEvidence == other.canAddEvidence &&
        contentHash == other.contentHash &&
        changeRequest == other.changeRequest &&
        contest == other.contest &&
        validations == other.validations;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, authorId.hashCode);
    _$hash = $jc(_$hash, authorRole.hashCode);
    _$hash = $jc(_$hash, generalState.hashCode);
    _$hash = $jc(_$hash, mileage.hashCode);
    _$hash = $jc(_$hash, fuelLevel.hashCode);
    _$hash = $jc(_$hash, keysConfirmed.hashCode);
    _$hash = $jc(_$hash, hasDamage.hashCode);
    _$hash = $jc(_$hash, damageDescription.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, checklist.hashCode);
    _$hash = $jc(_$hash, hostValidatedAt.hashCode);
    _$hash = $jc(_$hash, guestValidatedAt.hashCode);
    _$hash = $jc(_$hash, contestedAt.hashCode);
    _$hash = $jc(_$hash, lockedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, photos.hashCode);
    _$hash = $jc(_$hash, viewerRole.hashCode);
    _$hash = $jc(_$hash, windowOpen.hashCode);
    _$hash = $jc(_$hash, windowReason.hashCode);
    _$hash = $jc(_$hash, canEdit.hashCode);
    _$hash = $jc(_$hash, canValidate.hashCode);
    _$hash = $jc(_$hash, canContest.hashCode);
    _$hash = $jc(_$hash, canRequestChanges.hashCode);
    _$hash = $jc(_$hash, canAddEvidence.hashCode);
    _$hash = $jc(_$hash, contentHash.hashCode);
    _$hash = $jc(_$hash, changeRequest.hashCode);
    _$hash = $jc(_$hash, contest.hashCode);
    _$hash = $jc(_$hash, validations.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('reservationId', reservationId)
          ..add('type', type)
          ..add('status', status)
          ..add('version', version)
          ..add('authorId', authorId)
          ..add('authorRole', authorRole)
          ..add('generalState', generalState)
          ..add('mileage', mileage)
          ..add('fuelLevel', fuelLevel)
          ..add('keysConfirmed', keysConfirmed)
          ..add('hasDamage', hasDamage)
          ..add('damageDescription', damageDescription)
          ..add('comment', comment)
          ..add('checklist', checklist)
          ..add('hostValidatedAt', hostValidatedAt)
          ..add('guestValidatedAt', guestValidatedAt)
          ..add('contestedAt', contestedAt)
          ..add('lockedAt', lockedAt)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('photos', photos)
          ..add('viewerRole', viewerRole)
          ..add('windowOpen', windowOpen)
          ..add('windowReason', windowReason)
          ..add('canEdit', canEdit)
          ..add('canValidate', canValidate)
          ..add('canContest', canContest)
          ..add('canRequestChanges', canRequestChanges)
          ..add('canAddEvidence', canAddEvidence)
          ..add('contentHash', contentHash)
          ..add('changeRequest', changeRequest)
          ..add('contest', contest)
          ..add('validations', validations))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection,
            GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection? _$v;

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

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _authorId;
  String? get authorId => _$this._authorId;
  set authorId(String? authorId) => _$this._authorId = authorId;

  String? _authorRole;
  String? get authorRole => _$this._authorRole;
  set authorRole(String? authorRole) => _$this._authorRole = authorRole;

  String? _generalState;
  String? get generalState => _$this._generalState;
  set generalState(String? generalState) => _$this._generalState = generalState;

  int? _mileage;
  int? get mileage => _$this._mileage;
  set mileage(int? mileage) => _$this._mileage = mileage;

  String? _fuelLevel;
  String? get fuelLevel => _$this._fuelLevel;
  set fuelLevel(String? fuelLevel) => _$this._fuelLevel = fuelLevel;

  bool? _keysConfirmed;
  bool? get keysConfirmed => _$this._keysConfirmed;
  set keysConfirmed(bool? keysConfirmed) =>
      _$this._keysConfirmed = keysConfirmed;

  bool? _hasDamage;
  bool? get hasDamage => _$this._hasDamage;
  set hasDamage(bool? hasDamage) => _$this._hasDamage = hasDamage;

  String? _damageDescription;
  String? get damageDescription => _$this._damageDescription;
  set damageDescription(String? damageDescription) =>
      _$this._damageDescription = damageDescription;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>?
      _checklist;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>
      get checklist => _$this._checklist ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>();
  set checklist(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?>?
              checklist) =>
      _$this._checklist = checklist;

  String? _hostValidatedAt;
  String? get hostValidatedAt => _$this._hostValidatedAt;
  set hostValidatedAt(String? hostValidatedAt) =>
      _$this._hostValidatedAt = hostValidatedAt;

  String? _guestValidatedAt;
  String? get guestValidatedAt => _$this._guestValidatedAt;
  set guestValidatedAt(String? guestValidatedAt) =>
      _$this._guestValidatedAt = guestValidatedAt;

  String? _contestedAt;
  String? get contestedAt => _$this._contestedAt;
  set contestedAt(String? contestedAt) => _$this._contestedAt = contestedAt;

  String? _lockedAt;
  String? get lockedAt => _$this._lockedAt;
  set lockedAt(String? lockedAt) => _$this._lockedAt = lockedAt;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>?
      _photos;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>
      get photos => _$this._photos ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>();
  set photos(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?>?
              photos) =>
      _$this._photos = photos;

  String? _viewerRole;
  String? get viewerRole => _$this._viewerRole;
  set viewerRole(String? viewerRole) => _$this._viewerRole = viewerRole;

  bool? _windowOpen;
  bool? get windowOpen => _$this._windowOpen;
  set windowOpen(bool? windowOpen) => _$this._windowOpen = windowOpen;

  String? _windowReason;
  String? get windowReason => _$this._windowReason;
  set windowReason(String? windowReason) => _$this._windowReason = windowReason;

  bool? _canEdit;
  bool? get canEdit => _$this._canEdit;
  set canEdit(bool? canEdit) => _$this._canEdit = canEdit;

  bool? _canValidate;
  bool? get canValidate => _$this._canValidate;
  set canValidate(bool? canValidate) => _$this._canValidate = canValidate;

  bool? _canContest;
  bool? get canContest => _$this._canContest;
  set canContest(bool? canContest) => _$this._canContest = canContest;

  bool? _canRequestChanges;
  bool? get canRequestChanges => _$this._canRequestChanges;
  set canRequestChanges(bool? canRequestChanges) =>
      _$this._canRequestChanges = canRequestChanges;

  bool? _canAddEvidence;
  bool? get canAddEvidence => _$this._canAddEvidence;
  set canAddEvidence(bool? canAddEvidence) =>
      _$this._canAddEvidence = canAddEvidence;

  String? _contentHash;
  String? get contentHash => _$this._contentHash;
  set contentHash(String? contentHash) => _$this._contentHash = contentHash;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder?
      _changeRequest;
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
      get changeRequest => _$this._changeRequest ??=
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder();
  set changeRequest(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder?
              changeRequest) =>
      _$this._changeRequest = changeRequest;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder?
      _contest;
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
      get contest => _$this._contest ??=
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder();
  set contest(
          GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder?
              contest) =>
      _$this._contest = contest;

  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>?
      _validations;
  ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>
      get validations => _$this._validations ??= new ListBuilder<
          GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>();
  set validations(
          ListBuilder<
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?>?
              validations) =>
      _$this._validations = validations;

  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _reservationId = $v.reservationId;
      _type = $v.type;
      _status = $v.status;
      _version = $v.version;
      _authorId = $v.authorId;
      _authorRole = $v.authorRole;
      _generalState = $v.generalState;
      _mileage = $v.mileage;
      _fuelLevel = $v.fuelLevel;
      _keysConfirmed = $v.keysConfirmed;
      _hasDamage = $v.hasDamage;
      _damageDescription = $v.damageDescription;
      _comment = $v.comment;
      _checklist = $v.checklist?.toBuilder();
      _hostValidatedAt = $v.hostValidatedAt;
      _guestValidatedAt = $v.guestValidatedAt;
      _contestedAt = $v.contestedAt;
      _lockedAt = $v.lockedAt;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _photos = $v.photos?.toBuilder();
      _viewerRole = $v.viewerRole;
      _windowOpen = $v.windowOpen;
      _windowReason = $v.windowReason;
      _canEdit = $v.canEdit;
      _canValidate = $v.canValidate;
      _canContest = $v.canContest;
      _canRequestChanges = $v.canRequestChanges;
      _canAddEvidence = $v.canAddEvidence;
      _contentHash = $v.contentHash;
      _changeRequest = $v.changeRequest?.toBuilder();
      _contest = $v.contest?.toBuilder();
      _validations = $v.validations?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspectionBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection build() =>
      _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection
        _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges_inspection
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges_inspection',
                  'G__typename'),
              id: id,
              reservationId: reservationId,
              type: type,
              status: status,
              version: version,
              authorId: authorId,
              authorRole: authorRole,
              generalState: generalState,
              mileage: mileage,
              fuelLevel: fuelLevel,
              keysConfirmed: keysConfirmed,
              hasDamage: hasDamage,
              damageDescription: damageDescription,
              comment: comment,
              checklist: _checklist?.build(),
              hostValidatedAt: hostValidatedAt,
              guestValidatedAt: guestValidatedAt,
              contestedAt: contestedAt,
              lockedAt: lockedAt,
              createdAt: createdAt,
              updatedAt: updatedAt,
              photos: _photos?.build(),
              viewerRole: viewerRole,
              windowOpen: windowOpen,
              windowReason: windowReason,
              canEdit: canEdit,
              canValidate: canValidate,
              canContest: canContest,
              canRequestChanges: canRequestChanges,
              canAddEvidence: canAddEvidence,
              contentHash: contentHash,
              changeRequest: _changeRequest?.build(),
              contest: _contest?.build(),
              validations: _validations?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'checklist';
        _checklist?.build();

        _$failedField = 'photos';
        _photos?.build();

        _$failedField = 'changeRequest';
        _changeRequest?.build();
        _$failedField = 'contest';
        _contest?.build();
        _$failedField = 'validations';
        _validations?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist {
  @override
  final String G__typename;
  @override
  final String? key;
  @override
  final bool? present;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist._(
      {required this.G__typename, this.key, this.present})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
      rebuild(
              void Function(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist &&
        G__typename == other.G__typename &&
        key == other.key &&
        present == other.present;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, present.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist')
          ..add('G__typename', G__typename)
          ..add('key', key)
          ..add('present', present))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  bool? _present;
  bool? get present => _$this._present;
  set present(bool? present) => _$this._present = present;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _key = $v.key;
      _present = $v.present;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspection_checklistBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_inspection_checklist',
                'G__typename'),
            key: key,
            present: present);
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection_photos {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? kind;
  @override
  final int? position;
  @override
  final String? uploadedBy;
  @override
  final String? uploadedByRole;
  @override
  final String? createdAt;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos._(
      {required this.G__typename,
      this.id,
      this.kind,
      this.position,
      this.uploadedBy,
      this.uploadedByRole,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection_photos',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection_photos &&
        G__typename == other.G__typename &&
        id == other.id &&
        kind == other.kind &&
        position == other.position &&
        uploadedBy == other.uploadedBy &&
        uploadedByRole == other.uploadedByRole &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, uploadedBy.hashCode);
    _$hash = $jc(_$hash, uploadedByRole.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_photos')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('kind', kind)
          ..add('position', position)
          ..add('uploadedBy', uploadedBy)
          ..add('uploadedByRole', uploadedByRole)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photos,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  int? _position;
  int? get position => _$this._position;
  set position(int? position) => _$this._position = position;

  String? _uploadedBy;
  String? get uploadedBy => _$this._uploadedBy;
  set uploadedBy(String? uploadedBy) => _$this._uploadedBy = uploadedBy;

  String? _uploadedByRole;
  String? get uploadedByRole => _$this._uploadedByRole;
  set uploadedByRole(String? uploadedByRole) =>
      _$this._uploadedByRole = uploadedByRole;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _kind = $v.kind;
      _position = $v.position;
      _uploadedBy = $v.uploadedBy;
      _uploadedByRole = $v.uploadedByRole;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspection_photosBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_photos
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_inspection_photos',
                'G__typename'),
            id: id,
            kind: kind,
            position: position,
            uploadedBy: uploadedBy,
            uploadedByRole: uploadedByRole,
            createdAt: createdAt);
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest {
  @override
  final String G__typename;
  @override
  final String? comment;
  @override
  final String? byUserId;
  @override
  final String? byName;
  @override
  final String? at;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest._(
      {required this.G__typename,
      this.comment,
      this.byUserId,
      this.byName,
      this.at})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
      rebuild(
              void Function(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest &&
        G__typename == other.G__typename &&
        comment == other.comment &&
        byUserId == other.byUserId &&
        byName == other.byName &&
        at == other.at;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, byUserId.hashCode);
    _$hash = $jc(_$hash, byName.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest')
          ..add('G__typename', G__typename)
          ..add('comment', comment)
          ..add('byUserId', byUserId)
          ..add('byName', byName)
          ..add('at', at))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  String? _byUserId;
  String? get byUserId => _$this._byUserId;
  set byUserId(String? byUserId) => _$this._byUserId = byUserId;

  String? _byName;
  String? get byName => _$this._byName;
  set byName(String? byName) => _$this._byName = byName;

  String? _at;
  String? get at => _$this._at;
  set at(String? at) => _$this._at = at;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _comment = $v.comment;
      _byUserId = $v.byUserId;
      _byName = $v.byName;
      _at = $v.at;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequestBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_inspection_changeRequest',
                'G__typename'),
            comment: comment,
            byUserId: byUserId,
            byName: byName,
            at: at);
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection_contest {
  @override
  final String G__typename;
  @override
  final String? comment;
  @override
  final String? byUserId;
  @override
  final String? byName;
  @override
  final String? at;
  @override
  final BuiltList<int?>? photoIds;
  @override
  final int? disputeId;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest._(
      {required this.G__typename,
      this.comment,
      this.byUserId,
      this.byName,
      this.at,
      this.photoIds,
      this.disputeId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection_contest',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contest rebuild(
          void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection_contest &&
        G__typename == other.G__typename &&
        comment == other.comment &&
        byUserId == other.byUserId &&
        byName == other.byName &&
        at == other.at &&
        photoIds == other.photoIds &&
        disputeId == other.disputeId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, byUserId.hashCode);
    _$hash = $jc(_$hash, byName.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jc(_$hash, photoIds.hashCode);
    _$hash = $jc(_$hash, disputeId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_contest')
          ..add('G__typename', G__typename)
          ..add('comment', comment)
          ..add('byUserId', byUserId)
          ..add('byName', byName)
          ..add('at', at)
          ..add('photoIds', photoIds)
          ..add('disputeId', disputeId))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contest,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  String? _byUserId;
  String? get byUserId => _$this._byUserId;
  set byUserId(String? byUserId) => _$this._byUserId = byUserId;

  String? _byName;
  String? get byName => _$this._byName;
  set byName(String? byName) => _$this._byName = byName;

  String? _at;
  String? get at => _$this._at;
  set at(String? at) => _$this._at = at;

  ListBuilder<int?>? _photoIds;
  ListBuilder<int?> get photoIds =>
      _$this._photoIds ??= new ListBuilder<int?>();
  set photoIds(ListBuilder<int?>? photoIds) => _$this._photoIds = photoIds;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _comment = $v.comment;
      _byUserId = $v.byUserId;
      _byName = $v.byName;
      _at = $v.at;
      _photoIds = $v.photoIds?.toBuilder();
      _disputeId = $v.disputeId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspection_contestBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
      _build() {
    _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
        _$result;
    try {
      _$result = _$v ??
          new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_contest
              ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GrequestInspectionChangesData_requestInspectionChanges_inspection_contest',
                  'G__typename'),
              comment: comment,
              byUserId: byUserId,
              byName: byName,
              at: at,
              photoIds: _photoIds?.build(),
              disputeId: disputeId);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photoIds';
        _photoIds?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_contest',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
    extends GrequestInspectionChangesData_requestInspectionChanges_inspection_validations {
  @override
  final String G__typename;
  @override
  final String? userId;
  @override
  final String? name;
  @override
  final String? role;
  @override
  final String? validatedAt;

  factory _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations(
          [void Function(
                  GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder)?
              updates]) =>
      (new GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder()
            ..update(updates))
          ._build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations._(
      {required this.G__typename,
      this.userId,
      this.name,
      this.role,
      this.validatedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GrequestInspectionChangesData_requestInspectionChanges_inspection_validations',
        'G__typename');
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
      rebuild(
              void Function(
                      GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder
      toBuilder() =>
          new GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GrequestInspectionChangesData_requestInspectionChanges_inspection_validations &&
        G__typename == other.G__typename &&
        userId == other.userId &&
        name == other.name &&
        role == other.role &&
        validatedAt == other.validatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, validatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GrequestInspectionChangesData_requestInspectionChanges_inspection_validations')
          ..add('G__typename', G__typename)
          ..add('userId', userId)
          ..add('name', name)
          ..add('role', role)
          ..add('validatedAt', validatedAt))
        .toString();
  }
}

class GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder
    implements
        Builder<
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validations,
            GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder> {
  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations?
      _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _role;
  String? get role => _$this._role;
  set role(String? role) => _$this._role = role;

  String? _validatedAt;
  String? get validatedAt => _$this._validatedAt;
  set validatedAt(String? validatedAt) => _$this._validatedAt = validatedAt;

  GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder() {
    GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
        ._initializeBuilder(this);
  }

  GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _userId = $v.userId;
      _name = $v.name;
      _role = $v.role;
      _validatedAt = $v.validatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations;
  }

  @override
  void update(
      void Function(
              GrequestInspectionChangesData_requestInspectionChanges_inspection_validationsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
      build() => _build();

  _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
      _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesData_requestInspectionChanges_inspection_validations
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GrequestInspectionChangesData_requestInspectionChanges_inspection_validations',
                'G__typename'),
            userId: userId,
            name: name,
            role: role,
            validatedAt: validatedAt);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
