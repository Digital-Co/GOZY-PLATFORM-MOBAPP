// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_kyc.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetMyKycData> _$ggetMyKycDataSerializer =
    new _$GgetMyKycDataSerializer();
Serializer<GgetMyKycData_getMyKyc> _$ggetMyKycDataGetMyKycSerializer =
    new _$GgetMyKycData_getMyKycSerializer();
Serializer<GgetMyKycData_getMyKyc_state>
    _$ggetMyKycDataGetMyKycStateSerializer =
    new _$GgetMyKycData_getMyKyc_stateSerializer();
Serializer<GgetMyKycData_getMyKyc_requirements>
    _$ggetMyKycDataGetMyKycRequirementsSerializer =
    new _$GgetMyKycData_getMyKyc_requirementsSerializer();
Serializer<GgetMyKycData_getMyKyc_requirements_document>
    _$ggetMyKycDataGetMyKycRequirementsDocumentSerializer =
    new _$GgetMyKycData_getMyKyc_requirements_documentSerializer();
Serializer<GgetMyKycData_getMyKyc_requirements_replacement>
    _$ggetMyKycDataGetMyKycRequirementsReplacementSerializer =
    new _$GgetMyKycData_getMyKyc_requirements_replacementSerializer();
Serializer<GgetMyKycData_getMyKyc_documents>
    _$ggetMyKycDataGetMyKycDocumentsSerializer =
    new _$GgetMyKycData_getMyKyc_documentsSerializer();
Serializer<GgetMyKycData_getMyKyc_profile>
    _$ggetMyKycDataGetMyKycProfileSerializer =
    new _$GgetMyKycData_getMyKyc_profileSerializer();

class _$GgetMyKycDataSerializer implements StructuredSerializer<GgetMyKycData> {
  @override
  final Iterable<Type> types = const [GgetMyKycData, _$GgetMyKycData];
  @override
  final String wireName = 'GgetMyKycData';

  @override
  Iterable<Object?> serialize(Serializers serializers, GgetMyKycData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.getMyKyc;
    if (value != null) {
      result
        ..add('getMyKyc')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GgetMyKycData_getMyKyc)));
    }
    return result;
  }

  @override
  GgetMyKycData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycDataBuilder();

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
        case 'getMyKyc':
          result.getMyKyc.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GgetMyKycData_getMyKyc))!
              as GgetMyKycData_getMyKyc);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKycSerializer
    implements StructuredSerializer<GgetMyKycData_getMyKyc> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc,
    _$GgetMyKycData_getMyKyc
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetMyKycData_getMyKyc object,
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
    value = object.errorCode;
    if (value != null) {
      result
        ..add('errorCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.errorMessage;
    if (value != null) {
      result
        ..add('errorMessage')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.audience;
    if (value != null) {
      result
        ..add('audience')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.countryCode;
    if (value != null) {
      result
        ..add('countryCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.state;
    if (value != null) {
      result
        ..add('state')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GgetMyKycData_getMyKyc_state)));
    }
    value = object.requirements;
    if (value != null) {
      result
        ..add('requirements')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(GgetMyKycData_getMyKyc_requirements)
            ])));
    }
    value = object.documents;
    if (value != null) {
      result
        ..add('documents')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(GgetMyKycData_getMyKyc_documents)
            ])));
    }
    value = object.profile;
    if (value != null) {
      result
        ..add('profile')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GgetMyKycData_getMyKyc_profile)));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKycBuilder();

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
        case 'errorCode':
          result.errorCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'errorMessage':
          result.errorMessage = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'audience':
          result.audience = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'countryCode':
          result.countryCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'state':
          result.state.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GgetMyKycData_getMyKyc_state))!
              as GgetMyKycData_getMyKyc_state);
          break;
        case 'requirements':
          result.requirements.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(GgetMyKycData_getMyKyc_requirements)
              ]))! as BuiltList<Object?>);
          break;
        case 'documents':
          result.documents.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(GgetMyKycData_getMyKyc_documents)
              ]))! as BuiltList<Object?>);
          break;
        case 'profile':
          result.profile.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GgetMyKycData_getMyKyc_profile))!
              as GgetMyKycData_getMyKyc_profile);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKyc_stateSerializer
    implements StructuredSerializer<GgetMyKycData_getMyKyc_state> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_state,
    _$GgetMyKycData_getMyKyc_state
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_state';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetMyKycData_getMyKyc_state object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.state;
    if (value != null) {
      result
        ..add('state')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.missingTypeCodes;
    if (value != null) {
      result
        ..add('missingTypeCodes')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType.nullable(String)])));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc_state deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_stateBuilder();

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
        case 'state':
          result.state = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'missingTypeCodes':
          result.missingTypeCodes.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType.nullable(String)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKyc_requirementsSerializer
    implements StructuredSerializer<GgetMyKycData_getMyKyc_requirements> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_requirements,
    _$GgetMyKycData_getMyKyc_requirements
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_requirements';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetMyKycData_getMyKyc_requirements object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.documentTypeId;
    if (value != null) {
      result
        ..add('documentTypeId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.typeCode;
    if (value != null) {
      result
        ..add('typeCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.requirement;
    if (value != null) {
      result
        ..add('requirement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.expiryMode;
    if (value != null) {
      result
        ..add('expiryMode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.expiryEffect;
    if (value != null) {
      result
        ..add('expiryEffect')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.requested;
    if (value != null) {
      result
        ..add('requested')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.displayStatus;
    if (value != null) {
      result
        ..add('displayStatus')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.document;
    if (value != null) {
      result
        ..add('document')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GgetMyKycData_getMyKyc_requirements_document)));
    }
    value = object.replacement;
    if (value != null) {
      result
        ..add('replacement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GgetMyKycData_getMyKyc_requirements_replacement)));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc_requirements deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_requirementsBuilder();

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
        case 'documentTypeId':
          result.documentTypeId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'typeCode':
          result.typeCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'requirement':
          result.requirement = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'expiryMode':
          result.expiryMode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'expiryEffect':
          result.expiryEffect = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'requested':
          result.requested = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'displayStatus':
          result.displayStatus = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'document':
          result.document.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetMyKycData_getMyKyc_requirements_document))!
              as GgetMyKycData_getMyKyc_requirements_document);
          break;
        case 'replacement':
          result.replacement.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetMyKycData_getMyKyc_requirements_replacement))!
              as GgetMyKycData_getMyKyc_requirements_replacement);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKyc_requirements_documentSerializer
    implements
        StructuredSerializer<GgetMyKycData_getMyKyc_requirements_document> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_requirements_document,
    _$GgetMyKycData_getMyKyc_requirements_document
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_requirements_document';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetMyKycData_getMyKyc_requirements_document object,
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
    value = object.typeCode;
    if (value != null) {
      result
        ..add('typeCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.customLabel;
    if (value != null) {
      result
        ..add('customLabel')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.fileType;
    if (value != null) {
      result
        ..add('fileType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.expiresAt;
    if (value != null) {
      result
        ..add('expiresAt')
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
    value = object.effectiveStatus;
    if (value != null) {
      result
        ..add('effectiveStatus')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.daysLeft;
    if (value != null) {
      result
        ..add('daysLeft')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.rejectionReasonCode;
    if (value != null) {
      result
        ..add('rejectionReasonCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.rejectionComment;
    if (value != null) {
      result
        ..add('rejectionComment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.reviewedAt;
    if (value != null) {
      result
        ..add('reviewedAt')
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
    value = object.replacesDocumentId;
    if (value != null) {
      result
        ..add('replacesDocumentId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.documentNumber;
    if (value != null) {
      result
        ..add('documentNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.birthDate;
    if (value != null) {
      result
        ..add('birthDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.needsNumber;
    if (value != null) {
      result
        ..add('needsNumber')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.needsBirthDate;
    if (value != null) {
      result
        ..add('needsBirthDate')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc_requirements_document deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_requirements_documentBuilder();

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
        case 'typeCode':
          result.typeCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'customLabel':
          result.customLabel = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'fileType':
          result.fileType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'expiresAt':
          result.expiresAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'effectiveStatus':
          result.effectiveStatus = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'daysLeft':
          result.daysLeft = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'rejectionReasonCode':
          result.rejectionReasonCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'rejectionComment':
          result.rejectionComment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'reviewedAt':
          result.reviewedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'replacesDocumentId':
          result.replacesDocumentId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'documentNumber':
          result.documentNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'birthDate':
          result.birthDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'needsNumber':
          result.needsNumber = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'needsBirthDate':
          result.needsBirthDate = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKyc_requirements_replacementSerializer
    implements
        StructuredSerializer<GgetMyKycData_getMyKyc_requirements_replacement> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_requirements_replacement,
    _$GgetMyKycData_getMyKyc_requirements_replacement
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_requirements_replacement';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetMyKycData_getMyKyc_requirements_replacement object,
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
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.effectiveStatus;
    if (value != null) {
      result
        ..add('effectiveStatus')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.rejectionReasonCode;
    if (value != null) {
      result
        ..add('rejectionReasonCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.rejectionComment;
    if (value != null) {
      result
        ..add('rejectionComment')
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
  GgetMyKycData_getMyKyc_requirements_replacement deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_requirements_replacementBuilder();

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
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'effectiveStatus':
          result.effectiveStatus = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'rejectionReasonCode':
          result.rejectionReasonCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'rejectionComment':
          result.rejectionComment = serializers.deserialize(value,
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

class _$GgetMyKycData_getMyKyc_documentsSerializer
    implements StructuredSerializer<GgetMyKycData_getMyKyc_documents> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_documents,
    _$GgetMyKycData_getMyKyc_documents
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_documents';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetMyKycData_getMyKyc_documents object,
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
    value = object.typeCode;
    if (value != null) {
      result
        ..add('typeCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.customLabel;
    if (value != null) {
      result
        ..add('customLabel')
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
    value = object.effectiveStatus;
    if (value != null) {
      result
        ..add('effectiveStatus')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.expiresAt;
    if (value != null) {
      result
        ..add('expiresAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc_documents deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_documentsBuilder();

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
        case 'typeCode':
          result.typeCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'customLabel':
          result.customLabel = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'effectiveStatus':
          result.effectiveStatus = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'expiresAt':
          result.expiresAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData_getMyKyc_profileSerializer
    implements StructuredSerializer<GgetMyKycData_getMyKyc_profile> {
  @override
  final Iterable<Type> types = const [
    GgetMyKycData_getMyKyc_profile,
    _$GgetMyKycData_getMyKyc_profile
  ];
  @override
  final String wireName = 'GgetMyKycData_getMyKyc_profile';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetMyKycData_getMyKyc_profile object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.accountType;
    if (value != null) {
      result
        ..add('accountType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.operatingCountry;
    if (value != null) {
      result
        ..add('operatingCountry')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.companyName;
    if (value != null) {
      result
        ..add('companyName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.registrationCountry;
    if (value != null) {
      result
        ..add('registrationCountry')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.registrationNumber;
    if (value != null) {
      result
        ..add('registrationNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepName;
    if (value != null) {
      result
        ..add('legalRepName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepRole;
    if (value != null) {
      result
        ..add('legalRepRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepPhone;
    if (value != null) {
      result
        ..add('legalRepPhone')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepEmail;
    if (value != null) {
      result
        ..add('legalRepEmail')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.headquartersAddress;
    if (value != null) {
      result
        ..add('headquartersAddress')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.certifiedAt;
    if (value != null) {
      result
        ..add('certifiedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GgetMyKycData_getMyKyc_profile deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycData_getMyKyc_profileBuilder();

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
        case 'accountType':
          result.accountType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'operatingCountry':
          result.operatingCountry = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'companyName':
          result.companyName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'registrationCountry':
          result.registrationCountry = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'registrationNumber':
          result.registrationNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepName':
          result.legalRepName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepRole':
          result.legalRepRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepPhone':
          result.legalRepPhone = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepEmail':
          result.legalRepEmail = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'headquartersAddress':
          result.headquartersAddress = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'certifiedAt':
          result.certifiedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycData extends GgetMyKycData {
  @override
  final String G__typename;
  @override
  final GgetMyKycData_getMyKyc? getMyKyc;

  factory _$GgetMyKycData([void Function(GgetMyKycDataBuilder)? updates]) =>
      (new GgetMyKycDataBuilder()..update(updates))._build();

  _$GgetMyKycData._({required this.G__typename, this.getMyKyc}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData', 'G__typename');
  }

  @override
  GgetMyKycData rebuild(void Function(GgetMyKycDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycDataBuilder toBuilder() => new GgetMyKycDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData &&
        G__typename == other.G__typename &&
        getMyKyc == other.getMyKyc;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, getMyKyc.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData')
          ..add('G__typename', G__typename)
          ..add('getMyKyc', getMyKyc))
        .toString();
  }
}

class GgetMyKycDataBuilder
    implements Builder<GgetMyKycData, GgetMyKycDataBuilder> {
  _$GgetMyKycData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GgetMyKycData_getMyKycBuilder? _getMyKyc;
  GgetMyKycData_getMyKycBuilder get getMyKyc =>
      _$this._getMyKyc ??= new GgetMyKycData_getMyKycBuilder();
  set getMyKyc(GgetMyKycData_getMyKycBuilder? getMyKyc) =>
      _$this._getMyKyc = getMyKyc;

  GgetMyKycDataBuilder() {
    GgetMyKycData._initializeBuilder(this);
  }

  GgetMyKycDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _getMyKyc = $v.getMyKyc?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData;
  }

  @override
  void update(void Function(GgetMyKycDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData build() => _build();

  _$GgetMyKycData _build() {
    _$GgetMyKycData _$result;
    try {
      _$result = _$v ??
          new _$GgetMyKycData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GgetMyKycData', 'G__typename'),
              getMyKyc: _getMyKyc?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'getMyKyc';
        _getMyKyc?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetMyKycData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc extends GgetMyKycData_getMyKyc {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final String? audience;
  @override
  final String? countryCode;
  @override
  final GgetMyKycData_getMyKyc_state? state;
  @override
  final BuiltList<GgetMyKycData_getMyKyc_requirements?>? requirements;
  @override
  final BuiltList<GgetMyKycData_getMyKyc_documents?>? documents;
  @override
  final GgetMyKycData_getMyKyc_profile? profile;

  factory _$GgetMyKycData_getMyKyc(
          [void Function(GgetMyKycData_getMyKycBuilder)? updates]) =>
      (new GgetMyKycData_getMyKycBuilder()..update(updates))._build();

  _$GgetMyKycData_getMyKyc._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.audience,
      this.countryCode,
      this.state,
      this.requirements,
      this.documents,
      this.profile})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData_getMyKyc', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc rebuild(
          void Function(GgetMyKycData_getMyKycBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKycBuilder toBuilder() =>
      new GgetMyKycData_getMyKycBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage &&
        audience == other.audience &&
        countryCode == other.countryCode &&
        state == other.state &&
        requirements == other.requirements &&
        documents == other.documents &&
        profile == other.profile;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, audience.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, requirements.hashCode);
    _$hash = $jc(_$hash, documents.hashCode);
    _$hash = $jc(_$hash, profile.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData_getMyKyc')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('audience', audience)
          ..add('countryCode', countryCode)
          ..add('state', state)
          ..add('requirements', requirements)
          ..add('documents', documents)
          ..add('profile', profile))
        .toString();
  }
}

class GgetMyKycData_getMyKycBuilder
    implements Builder<GgetMyKycData_getMyKyc, GgetMyKycData_getMyKycBuilder> {
  _$GgetMyKycData_getMyKyc? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _errorCode;
  String? get errorCode => _$this._errorCode;
  set errorCode(String? errorCode) => _$this._errorCode = errorCode;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  String? _audience;
  String? get audience => _$this._audience;
  set audience(String? audience) => _$this._audience = audience;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  GgetMyKycData_getMyKyc_stateBuilder? _state;
  GgetMyKycData_getMyKyc_stateBuilder get state =>
      _$this._state ??= new GgetMyKycData_getMyKyc_stateBuilder();
  set state(GgetMyKycData_getMyKyc_stateBuilder? state) =>
      _$this._state = state;

  ListBuilder<GgetMyKycData_getMyKyc_requirements?>? _requirements;
  ListBuilder<GgetMyKycData_getMyKyc_requirements?> get requirements =>
      _$this._requirements ??=
          new ListBuilder<GgetMyKycData_getMyKyc_requirements?>();
  set requirements(
          ListBuilder<GgetMyKycData_getMyKyc_requirements?>? requirements) =>
      _$this._requirements = requirements;

  ListBuilder<GgetMyKycData_getMyKyc_documents?>? _documents;
  ListBuilder<GgetMyKycData_getMyKyc_documents?> get documents =>
      _$this._documents ??=
          new ListBuilder<GgetMyKycData_getMyKyc_documents?>();
  set documents(ListBuilder<GgetMyKycData_getMyKyc_documents?>? documents) =>
      _$this._documents = documents;

  GgetMyKycData_getMyKyc_profileBuilder? _profile;
  GgetMyKycData_getMyKyc_profileBuilder get profile =>
      _$this._profile ??= new GgetMyKycData_getMyKyc_profileBuilder();
  set profile(GgetMyKycData_getMyKyc_profileBuilder? profile) =>
      _$this._profile = profile;

  GgetMyKycData_getMyKycBuilder() {
    GgetMyKycData_getMyKyc._initializeBuilder(this);
  }

  GgetMyKycData_getMyKycBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorCode = $v.errorCode;
      _errorMessage = $v.errorMessage;
      _audience = $v.audience;
      _countryCode = $v.countryCode;
      _state = $v.state?.toBuilder();
      _requirements = $v.requirements?.toBuilder();
      _documents = $v.documents?.toBuilder();
      _profile = $v.profile?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc;
  }

  @override
  void update(void Function(GgetMyKycData_getMyKycBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc build() => _build();

  _$GgetMyKycData_getMyKyc _build() {
    _$GgetMyKycData_getMyKyc _$result;
    try {
      _$result = _$v ??
          new _$GgetMyKycData_getMyKyc._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GgetMyKycData_getMyKyc', 'G__typename'),
              status: status,
              errorCode: errorCode,
              errorMessage: errorMessage,
              audience: audience,
              countryCode: countryCode,
              state: _state?.build(),
              requirements: _requirements?.build(),
              documents: _documents?.build(),
              profile: _profile?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'state';
        _state?.build();
        _$failedField = 'requirements';
        _requirements?.build();
        _$failedField = 'documents';
        _documents?.build();
        _$failedField = 'profile';
        _profile?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetMyKycData_getMyKyc', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_state extends GgetMyKycData_getMyKyc_state {
  @override
  final String G__typename;
  @override
  final String? state;
  @override
  final BuiltList<String?>? missingTypeCodes;

  factory _$GgetMyKycData_getMyKyc_state(
          [void Function(GgetMyKycData_getMyKyc_stateBuilder)? updates]) =>
      (new GgetMyKycData_getMyKyc_stateBuilder()..update(updates))._build();

  _$GgetMyKycData_getMyKyc_state._(
      {required this.G__typename, this.state, this.missingTypeCodes})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData_getMyKyc_state', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_state rebuild(
          void Function(GgetMyKycData_getMyKyc_stateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_stateBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_stateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_state &&
        G__typename == other.G__typename &&
        state == other.state &&
        missingTypeCodes == other.missingTypeCodes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, missingTypeCodes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData_getMyKyc_state')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingTypeCodes', missingTypeCodes))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_stateBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_state,
            GgetMyKycData_getMyKyc_stateBuilder> {
  _$GgetMyKycData_getMyKyc_state? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _state;
  String? get state => _$this._state;
  set state(String? state) => _$this._state = state;

  ListBuilder<String?>? _missingTypeCodes;
  ListBuilder<String?> get missingTypeCodes =>
      _$this._missingTypeCodes ??= new ListBuilder<String?>();
  set missingTypeCodes(ListBuilder<String?>? missingTypeCodes) =>
      _$this._missingTypeCodes = missingTypeCodes;

  GgetMyKycData_getMyKyc_stateBuilder() {
    GgetMyKycData_getMyKyc_state._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_stateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _state = $v.state;
      _missingTypeCodes = $v.missingTypeCodes?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_state other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_state;
  }

  @override
  void update(void Function(GgetMyKycData_getMyKyc_stateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_state build() => _build();

  _$GgetMyKycData_getMyKyc_state _build() {
    _$GgetMyKycData_getMyKyc_state _$result;
    try {
      _$result = _$v ??
          new _$GgetMyKycData_getMyKyc_state._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GgetMyKycData_getMyKyc_state', 'G__typename'),
              state: state,
              missingTypeCodes: _missingTypeCodes?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingTypeCodes';
        _missingTypeCodes?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetMyKycData_getMyKyc_state', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_requirements
    extends GgetMyKycData_getMyKyc_requirements {
  @override
  final String G__typename;
  @override
  final int? documentTypeId;
  @override
  final String? typeCode;
  @override
  final String? requirement;
  @override
  final String? expiryMode;
  @override
  final String? expiryEffect;
  @override
  final bool? requested;
  @override
  final String? displayStatus;
  @override
  final GgetMyKycData_getMyKyc_requirements_document? document;
  @override
  final GgetMyKycData_getMyKyc_requirements_replacement? replacement;

  factory _$GgetMyKycData_getMyKyc_requirements(
          [void Function(GgetMyKycData_getMyKyc_requirementsBuilder)?
              updates]) =>
      (new GgetMyKycData_getMyKyc_requirementsBuilder()..update(updates))
          ._build();

  _$GgetMyKycData_getMyKyc_requirements._(
      {required this.G__typename,
      this.documentTypeId,
      this.typeCode,
      this.requirement,
      this.expiryMode,
      this.expiryEffect,
      this.requested,
      this.displayStatus,
      this.document,
      this.replacement})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData_getMyKyc_requirements', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_requirements rebuild(
          void Function(GgetMyKycData_getMyKyc_requirementsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_requirementsBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_requirementsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_requirements &&
        G__typename == other.G__typename &&
        documentTypeId == other.documentTypeId &&
        typeCode == other.typeCode &&
        requirement == other.requirement &&
        expiryMode == other.expiryMode &&
        expiryEffect == other.expiryEffect &&
        requested == other.requested &&
        displayStatus == other.displayStatus &&
        document == other.document &&
        replacement == other.replacement;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, documentTypeId.hashCode);
    _$hash = $jc(_$hash, typeCode.hashCode);
    _$hash = $jc(_$hash, requirement.hashCode);
    _$hash = $jc(_$hash, expiryMode.hashCode);
    _$hash = $jc(_$hash, expiryEffect.hashCode);
    _$hash = $jc(_$hash, requested.hashCode);
    _$hash = $jc(_$hash, displayStatus.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, replacement.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData_getMyKyc_requirements')
          ..add('G__typename', G__typename)
          ..add('documentTypeId', documentTypeId)
          ..add('typeCode', typeCode)
          ..add('requirement', requirement)
          ..add('expiryMode', expiryMode)
          ..add('expiryEffect', expiryEffect)
          ..add('requested', requested)
          ..add('displayStatus', displayStatus)
          ..add('document', document)
          ..add('replacement', replacement))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_requirementsBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_requirements,
            GgetMyKycData_getMyKyc_requirementsBuilder> {
  _$GgetMyKycData_getMyKyc_requirements? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _documentTypeId;
  int? get documentTypeId => _$this._documentTypeId;
  set documentTypeId(int? documentTypeId) =>
      _$this._documentTypeId = documentTypeId;

  String? _typeCode;
  String? get typeCode => _$this._typeCode;
  set typeCode(String? typeCode) => _$this._typeCode = typeCode;

  String? _requirement;
  String? get requirement => _$this._requirement;
  set requirement(String? requirement) => _$this._requirement = requirement;

  String? _expiryMode;
  String? get expiryMode => _$this._expiryMode;
  set expiryMode(String? expiryMode) => _$this._expiryMode = expiryMode;

  String? _expiryEffect;
  String? get expiryEffect => _$this._expiryEffect;
  set expiryEffect(String? expiryEffect) => _$this._expiryEffect = expiryEffect;

  bool? _requested;
  bool? get requested => _$this._requested;
  set requested(bool? requested) => _$this._requested = requested;

  String? _displayStatus;
  String? get displayStatus => _$this._displayStatus;
  set displayStatus(String? displayStatus) =>
      _$this._displayStatus = displayStatus;

  GgetMyKycData_getMyKyc_requirements_documentBuilder? _document;
  GgetMyKycData_getMyKyc_requirements_documentBuilder get document =>
      _$this._document ??=
          new GgetMyKycData_getMyKyc_requirements_documentBuilder();
  set document(GgetMyKycData_getMyKyc_requirements_documentBuilder? document) =>
      _$this._document = document;

  GgetMyKycData_getMyKyc_requirements_replacementBuilder? _replacement;
  GgetMyKycData_getMyKyc_requirements_replacementBuilder get replacement =>
      _$this._replacement ??=
          new GgetMyKycData_getMyKyc_requirements_replacementBuilder();
  set replacement(
          GgetMyKycData_getMyKyc_requirements_replacementBuilder?
              replacement) =>
      _$this._replacement = replacement;

  GgetMyKycData_getMyKyc_requirementsBuilder() {
    GgetMyKycData_getMyKyc_requirements._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_requirementsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _documentTypeId = $v.documentTypeId;
      _typeCode = $v.typeCode;
      _requirement = $v.requirement;
      _expiryMode = $v.expiryMode;
      _expiryEffect = $v.expiryEffect;
      _requested = $v.requested;
      _displayStatus = $v.displayStatus;
      _document = $v.document?.toBuilder();
      _replacement = $v.replacement?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_requirements other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_requirements;
  }

  @override
  void update(
      void Function(GgetMyKycData_getMyKyc_requirementsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_requirements build() => _build();

  _$GgetMyKycData_getMyKyc_requirements _build() {
    _$GgetMyKycData_getMyKyc_requirements _$result;
    try {
      _$result = _$v ??
          new _$GgetMyKycData_getMyKyc_requirements._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GgetMyKycData_getMyKyc_requirements', 'G__typename'),
              documentTypeId: documentTypeId,
              typeCode: typeCode,
              requirement: requirement,
              expiryMode: expiryMode,
              expiryEffect: expiryEffect,
              requested: requested,
              displayStatus: displayStatus,
              document: _document?.build(),
              replacement: _replacement?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'document';
        _document?.build();
        _$failedField = 'replacement';
        _replacement?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetMyKycData_getMyKyc_requirements',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_requirements_document
    extends GgetMyKycData_getMyKyc_requirements_document {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? typeCode;
  @override
  final String? customLabel;
  @override
  final String? fileType;
  @override
  final String? expiresAt;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final int? daysLeft;
  @override
  final String? rejectionReasonCode;
  @override
  final String? rejectionComment;
  @override
  final String? reviewedAt;
  @override
  final String? createdAt;
  @override
  final int? replacesDocumentId;
  @override
  final String? documentNumber;
  @override
  final String? birthDate;
  @override
  final bool? needsNumber;
  @override
  final bool? needsBirthDate;

  factory _$GgetMyKycData_getMyKyc_requirements_document(
          [void Function(GgetMyKycData_getMyKyc_requirements_documentBuilder)?
              updates]) =>
      (new GgetMyKycData_getMyKyc_requirements_documentBuilder()
            ..update(updates))
          ._build();

  _$GgetMyKycData_getMyKyc_requirements_document._(
      {required this.G__typename,
      this.id,
      this.typeCode,
      this.customLabel,
      this.fileType,
      this.expiresAt,
      this.status,
      this.effectiveStatus,
      this.daysLeft,
      this.rejectionReasonCode,
      this.rejectionComment,
      this.reviewedAt,
      this.createdAt,
      this.replacesDocumentId,
      this.documentNumber,
      this.birthDate,
      this.needsNumber,
      this.needsBirthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetMyKycData_getMyKyc_requirements_document', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_requirements_document rebuild(
          void Function(GgetMyKycData_getMyKyc_requirements_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_requirements_documentBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_requirements_documentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_requirements_document &&
        G__typename == other.G__typename &&
        id == other.id &&
        typeCode == other.typeCode &&
        customLabel == other.customLabel &&
        fileType == other.fileType &&
        expiresAt == other.expiresAt &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        daysLeft == other.daysLeft &&
        rejectionReasonCode == other.rejectionReasonCode &&
        rejectionComment == other.rejectionComment &&
        reviewedAt == other.reviewedAt &&
        createdAt == other.createdAt &&
        replacesDocumentId == other.replacesDocumentId &&
        documentNumber == other.documentNumber &&
        birthDate == other.birthDate &&
        needsNumber == other.needsNumber &&
        needsBirthDate == other.needsBirthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, typeCode.hashCode);
    _$hash = $jc(_$hash, customLabel.hashCode);
    _$hash = $jc(_$hash, fileType.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, daysLeft.hashCode);
    _$hash = $jc(_$hash, rejectionReasonCode.hashCode);
    _$hash = $jc(_$hash, rejectionComment.hashCode);
    _$hash = $jc(_$hash, reviewedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, replacesDocumentId.hashCode);
    _$hash = $jc(_$hash, documentNumber.hashCode);
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jc(_$hash, needsNumber.hashCode);
    _$hash = $jc(_$hash, needsBirthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetMyKycData_getMyKyc_requirements_document')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('typeCode', typeCode)
          ..add('customLabel', customLabel)
          ..add('fileType', fileType)
          ..add('expiresAt', expiresAt)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('daysLeft', daysLeft)
          ..add('rejectionReasonCode', rejectionReasonCode)
          ..add('rejectionComment', rejectionComment)
          ..add('reviewedAt', reviewedAt)
          ..add('createdAt', createdAt)
          ..add('replacesDocumentId', replacesDocumentId)
          ..add('documentNumber', documentNumber)
          ..add('birthDate', birthDate)
          ..add('needsNumber', needsNumber)
          ..add('needsBirthDate', needsBirthDate))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_requirements_documentBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_requirements_document,
            GgetMyKycData_getMyKyc_requirements_documentBuilder> {
  _$GgetMyKycData_getMyKyc_requirements_document? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _typeCode;
  String? get typeCode => _$this._typeCode;
  set typeCode(String? typeCode) => _$this._typeCode = typeCode;

  String? _customLabel;
  String? get customLabel => _$this._customLabel;
  set customLabel(String? customLabel) => _$this._customLabel = customLabel;

  String? _fileType;
  String? get fileType => _$this._fileType;
  set fileType(String? fileType) => _$this._fileType = fileType;

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _effectiveStatus;
  String? get effectiveStatus => _$this._effectiveStatus;
  set effectiveStatus(String? effectiveStatus) =>
      _$this._effectiveStatus = effectiveStatus;

  int? _daysLeft;
  int? get daysLeft => _$this._daysLeft;
  set daysLeft(int? daysLeft) => _$this._daysLeft = daysLeft;

  String? _rejectionReasonCode;
  String? get rejectionReasonCode => _$this._rejectionReasonCode;
  set rejectionReasonCode(String? rejectionReasonCode) =>
      _$this._rejectionReasonCode = rejectionReasonCode;

  String? _rejectionComment;
  String? get rejectionComment => _$this._rejectionComment;
  set rejectionComment(String? rejectionComment) =>
      _$this._rejectionComment = rejectionComment;

  String? _reviewedAt;
  String? get reviewedAt => _$this._reviewedAt;
  set reviewedAt(String? reviewedAt) => _$this._reviewedAt = reviewedAt;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  int? _replacesDocumentId;
  int? get replacesDocumentId => _$this._replacesDocumentId;
  set replacesDocumentId(int? replacesDocumentId) =>
      _$this._replacesDocumentId = replacesDocumentId;

  String? _documentNumber;
  String? get documentNumber => _$this._documentNumber;
  set documentNumber(String? documentNumber) =>
      _$this._documentNumber = documentNumber;

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  bool? _needsNumber;
  bool? get needsNumber => _$this._needsNumber;
  set needsNumber(bool? needsNumber) => _$this._needsNumber = needsNumber;

  bool? _needsBirthDate;
  bool? get needsBirthDate => _$this._needsBirthDate;
  set needsBirthDate(bool? needsBirthDate) =>
      _$this._needsBirthDate = needsBirthDate;

  GgetMyKycData_getMyKyc_requirements_documentBuilder() {
    GgetMyKycData_getMyKyc_requirements_document._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_requirements_documentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _typeCode = $v.typeCode;
      _customLabel = $v.customLabel;
      _fileType = $v.fileType;
      _expiresAt = $v.expiresAt;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _daysLeft = $v.daysLeft;
      _rejectionReasonCode = $v.rejectionReasonCode;
      _rejectionComment = $v.rejectionComment;
      _reviewedAt = $v.reviewedAt;
      _createdAt = $v.createdAt;
      _replacesDocumentId = $v.replacesDocumentId;
      _documentNumber = $v.documentNumber;
      _birthDate = $v.birthDate;
      _needsNumber = $v.needsNumber;
      _needsBirthDate = $v.needsBirthDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_requirements_document other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_requirements_document;
  }

  @override
  void update(
      void Function(GgetMyKycData_getMyKyc_requirements_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_requirements_document build() => _build();

  _$GgetMyKycData_getMyKyc_requirements_document _build() {
    final _$result = _$v ??
        new _$GgetMyKycData_getMyKyc_requirements_document._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GgetMyKycData_getMyKyc_requirements_document', 'G__typename'),
            id: id,
            typeCode: typeCode,
            customLabel: customLabel,
            fileType: fileType,
            expiresAt: expiresAt,
            status: status,
            effectiveStatus: effectiveStatus,
            daysLeft: daysLeft,
            rejectionReasonCode: rejectionReasonCode,
            rejectionComment: rejectionComment,
            reviewedAt: reviewedAt,
            createdAt: createdAt,
            replacesDocumentId: replacesDocumentId,
            documentNumber: documentNumber,
            birthDate: birthDate,
            needsNumber: needsNumber,
            needsBirthDate: needsBirthDate);
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_requirements_replacement
    extends GgetMyKycData_getMyKyc_requirements_replacement {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? rejectionReasonCode;
  @override
  final String? rejectionComment;
  @override
  final String? createdAt;

  factory _$GgetMyKycData_getMyKyc_requirements_replacement(
          [void Function(
                  GgetMyKycData_getMyKyc_requirements_replacementBuilder)?
              updates]) =>
      (new GgetMyKycData_getMyKyc_requirements_replacementBuilder()
            ..update(updates))
          ._build();

  _$GgetMyKycData_getMyKyc_requirements_replacement._(
      {required this.G__typename,
      this.id,
      this.status,
      this.effectiveStatus,
      this.rejectionReasonCode,
      this.rejectionComment,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetMyKycData_getMyKyc_requirements_replacement', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_requirements_replacement rebuild(
          void Function(GgetMyKycData_getMyKyc_requirements_replacementBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_requirements_replacementBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_requirements_replacementBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_requirements_replacement &&
        G__typename == other.G__typename &&
        id == other.id &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        rejectionReasonCode == other.rejectionReasonCode &&
        rejectionComment == other.rejectionComment &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, rejectionReasonCode.hashCode);
    _$hash = $jc(_$hash, rejectionComment.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetMyKycData_getMyKyc_requirements_replacement')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('rejectionReasonCode', rejectionReasonCode)
          ..add('rejectionComment', rejectionComment)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_requirements_replacementBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_requirements_replacement,
            GgetMyKycData_getMyKyc_requirements_replacementBuilder> {
  _$GgetMyKycData_getMyKyc_requirements_replacement? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _effectiveStatus;
  String? get effectiveStatus => _$this._effectiveStatus;
  set effectiveStatus(String? effectiveStatus) =>
      _$this._effectiveStatus = effectiveStatus;

  String? _rejectionReasonCode;
  String? get rejectionReasonCode => _$this._rejectionReasonCode;
  set rejectionReasonCode(String? rejectionReasonCode) =>
      _$this._rejectionReasonCode = rejectionReasonCode;

  String? _rejectionComment;
  String? get rejectionComment => _$this._rejectionComment;
  set rejectionComment(String? rejectionComment) =>
      _$this._rejectionComment = rejectionComment;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  GgetMyKycData_getMyKyc_requirements_replacementBuilder() {
    GgetMyKycData_getMyKyc_requirements_replacement._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_requirements_replacementBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _rejectionReasonCode = $v.rejectionReasonCode;
      _rejectionComment = $v.rejectionComment;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_requirements_replacement other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_requirements_replacement;
  }

  @override
  void update(
      void Function(GgetMyKycData_getMyKyc_requirements_replacementBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_requirements_replacement build() => _build();

  _$GgetMyKycData_getMyKyc_requirements_replacement _build() {
    final _$result = _$v ??
        new _$GgetMyKycData_getMyKyc_requirements_replacement._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetMyKycData_getMyKyc_requirements_replacement',
                'G__typename'),
            id: id,
            status: status,
            effectiveStatus: effectiveStatus,
            rejectionReasonCode: rejectionReasonCode,
            rejectionComment: rejectionComment,
            createdAt: createdAt);
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_documents
    extends GgetMyKycData_getMyKyc_documents {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? typeCode;
  @override
  final String? customLabel;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? expiresAt;

  factory _$GgetMyKycData_getMyKyc_documents(
          [void Function(GgetMyKycData_getMyKyc_documentsBuilder)? updates]) =>
      (new GgetMyKycData_getMyKyc_documentsBuilder()..update(updates))._build();

  _$GgetMyKycData_getMyKyc_documents._(
      {required this.G__typename,
      this.id,
      this.typeCode,
      this.customLabel,
      this.status,
      this.effectiveStatus,
      this.expiresAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData_getMyKyc_documents', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_documents rebuild(
          void Function(GgetMyKycData_getMyKyc_documentsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_documentsBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_documentsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_documents &&
        G__typename == other.G__typename &&
        id == other.id &&
        typeCode == other.typeCode &&
        customLabel == other.customLabel &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, typeCode.hashCode);
    _$hash = $jc(_$hash, customLabel.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData_getMyKyc_documents')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('typeCode', typeCode)
          ..add('customLabel', customLabel)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_documentsBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_documents,
            GgetMyKycData_getMyKyc_documentsBuilder> {
  _$GgetMyKycData_getMyKyc_documents? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _typeCode;
  String? get typeCode => _$this._typeCode;
  set typeCode(String? typeCode) => _$this._typeCode = typeCode;

  String? _customLabel;
  String? get customLabel => _$this._customLabel;
  set customLabel(String? customLabel) => _$this._customLabel = customLabel;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _effectiveStatus;
  String? get effectiveStatus => _$this._effectiveStatus;
  set effectiveStatus(String? effectiveStatus) =>
      _$this._effectiveStatus = effectiveStatus;

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  GgetMyKycData_getMyKyc_documentsBuilder() {
    GgetMyKycData_getMyKyc_documents._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_documentsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _typeCode = $v.typeCode;
      _customLabel = $v.customLabel;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_documents other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_documents;
  }

  @override
  void update(void Function(GgetMyKycData_getMyKyc_documentsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_documents build() => _build();

  _$GgetMyKycData_getMyKyc_documents _build() {
    final _$result = _$v ??
        new _$GgetMyKycData_getMyKyc_documents._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GgetMyKycData_getMyKyc_documents', 'G__typename'),
            id: id,
            typeCode: typeCode,
            customLabel: customLabel,
            status: status,
            effectiveStatus: effectiveStatus,
            expiresAt: expiresAt);
    replace(_$result);
    return _$result;
  }
}

class _$GgetMyKycData_getMyKyc_profile extends GgetMyKycData_getMyKyc_profile {
  @override
  final String G__typename;
  @override
  final String? accountType;
  @override
  final String? operatingCountry;
  @override
  final String? companyName;
  @override
  final String? registrationCountry;
  @override
  final String? registrationNumber;
  @override
  final String? legalRepName;
  @override
  final String? legalRepRole;
  @override
  final String? legalRepPhone;
  @override
  final String? legalRepEmail;
  @override
  final String? headquartersAddress;
  @override
  final String? certifiedAt;

  factory _$GgetMyKycData_getMyKyc_profile(
          [void Function(GgetMyKycData_getMyKyc_profileBuilder)? updates]) =>
      (new GgetMyKycData_getMyKyc_profileBuilder()..update(updates))._build();

  _$GgetMyKycData_getMyKyc_profile._(
      {required this.G__typename,
      this.accountType,
      this.operatingCountry,
      this.companyName,
      this.registrationCountry,
      this.registrationNumber,
      this.legalRepName,
      this.legalRepRole,
      this.legalRepPhone,
      this.legalRepEmail,
      this.headquartersAddress,
      this.certifiedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetMyKycData_getMyKyc_profile', 'G__typename');
  }

  @override
  GgetMyKycData_getMyKyc_profile rebuild(
          void Function(GgetMyKycData_getMyKyc_profileBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycData_getMyKyc_profileBuilder toBuilder() =>
      new GgetMyKycData_getMyKyc_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycData_getMyKyc_profile &&
        G__typename == other.G__typename &&
        accountType == other.accountType &&
        operatingCountry == other.operatingCountry &&
        companyName == other.companyName &&
        registrationCountry == other.registrationCountry &&
        registrationNumber == other.registrationNumber &&
        legalRepName == other.legalRepName &&
        legalRepRole == other.legalRepRole &&
        legalRepPhone == other.legalRepPhone &&
        legalRepEmail == other.legalRepEmail &&
        headquartersAddress == other.headquartersAddress &&
        certifiedAt == other.certifiedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, accountType.hashCode);
    _$hash = $jc(_$hash, operatingCountry.hashCode);
    _$hash = $jc(_$hash, companyName.hashCode);
    _$hash = $jc(_$hash, registrationCountry.hashCode);
    _$hash = $jc(_$hash, registrationNumber.hashCode);
    _$hash = $jc(_$hash, legalRepName.hashCode);
    _$hash = $jc(_$hash, legalRepRole.hashCode);
    _$hash = $jc(_$hash, legalRepPhone.hashCode);
    _$hash = $jc(_$hash, legalRepEmail.hashCode);
    _$hash = $jc(_$hash, headquartersAddress.hashCode);
    _$hash = $jc(_$hash, certifiedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycData_getMyKyc_profile')
          ..add('G__typename', G__typename)
          ..add('accountType', accountType)
          ..add('operatingCountry', operatingCountry)
          ..add('companyName', companyName)
          ..add('registrationCountry', registrationCountry)
          ..add('registrationNumber', registrationNumber)
          ..add('legalRepName', legalRepName)
          ..add('legalRepRole', legalRepRole)
          ..add('legalRepPhone', legalRepPhone)
          ..add('legalRepEmail', legalRepEmail)
          ..add('headquartersAddress', headquartersAddress)
          ..add('certifiedAt', certifiedAt))
        .toString();
  }
}

class GgetMyKycData_getMyKyc_profileBuilder
    implements
        Builder<GgetMyKycData_getMyKyc_profile,
            GgetMyKycData_getMyKyc_profileBuilder> {
  _$GgetMyKycData_getMyKyc_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _accountType;
  String? get accountType => _$this._accountType;
  set accountType(String? accountType) => _$this._accountType = accountType;

  String? _operatingCountry;
  String? get operatingCountry => _$this._operatingCountry;
  set operatingCountry(String? operatingCountry) =>
      _$this._operatingCountry = operatingCountry;

  String? _companyName;
  String? get companyName => _$this._companyName;
  set companyName(String? companyName) => _$this._companyName = companyName;

  String? _registrationCountry;
  String? get registrationCountry => _$this._registrationCountry;
  set registrationCountry(String? registrationCountry) =>
      _$this._registrationCountry = registrationCountry;

  String? _registrationNumber;
  String? get registrationNumber => _$this._registrationNumber;
  set registrationNumber(String? registrationNumber) =>
      _$this._registrationNumber = registrationNumber;

  String? _legalRepName;
  String? get legalRepName => _$this._legalRepName;
  set legalRepName(String? legalRepName) => _$this._legalRepName = legalRepName;

  String? _legalRepRole;
  String? get legalRepRole => _$this._legalRepRole;
  set legalRepRole(String? legalRepRole) => _$this._legalRepRole = legalRepRole;

  String? _legalRepPhone;
  String? get legalRepPhone => _$this._legalRepPhone;
  set legalRepPhone(String? legalRepPhone) =>
      _$this._legalRepPhone = legalRepPhone;

  String? _legalRepEmail;
  String? get legalRepEmail => _$this._legalRepEmail;
  set legalRepEmail(String? legalRepEmail) =>
      _$this._legalRepEmail = legalRepEmail;

  String? _headquartersAddress;
  String? get headquartersAddress => _$this._headquartersAddress;
  set headquartersAddress(String? headquartersAddress) =>
      _$this._headquartersAddress = headquartersAddress;

  String? _certifiedAt;
  String? get certifiedAt => _$this._certifiedAt;
  set certifiedAt(String? certifiedAt) => _$this._certifiedAt = certifiedAt;

  GgetMyKycData_getMyKyc_profileBuilder() {
    GgetMyKycData_getMyKyc_profile._initializeBuilder(this);
  }

  GgetMyKycData_getMyKyc_profileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _accountType = $v.accountType;
      _operatingCountry = $v.operatingCountry;
      _companyName = $v.companyName;
      _registrationCountry = $v.registrationCountry;
      _registrationNumber = $v.registrationNumber;
      _legalRepName = $v.legalRepName;
      _legalRepRole = $v.legalRepRole;
      _legalRepPhone = $v.legalRepPhone;
      _legalRepEmail = $v.legalRepEmail;
      _headquartersAddress = $v.headquartersAddress;
      _certifiedAt = $v.certifiedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycData_getMyKyc_profile other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycData_getMyKyc_profile;
  }

  @override
  void update(void Function(GgetMyKycData_getMyKyc_profileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycData_getMyKyc_profile build() => _build();

  _$GgetMyKycData_getMyKyc_profile _build() {
    final _$result = _$v ??
        new _$GgetMyKycData_getMyKyc_profile._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GgetMyKycData_getMyKyc_profile', 'G__typename'),
            accountType: accountType,
            operatingCountry: operatingCountry,
            companyName: companyName,
            registrationCountry: registrationCountry,
            registrationNumber: registrationNumber,
            legalRepName: legalRepName,
            legalRepRole: legalRepRole,
            legalRepPhone: legalRepPhone,
            legalRepEmail: legalRepEmail,
            headquartersAddress: headquartersAddress,
            certifiedAt: certifiedAt);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
