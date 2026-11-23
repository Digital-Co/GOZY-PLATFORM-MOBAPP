// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_listing_documents.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetListingDocumentsData> _$ggetListingDocumentsDataSerializer =
    new _$GgetListingDocumentsDataSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments>
    _$ggetListingDocumentsDataGetListingDocumentsSerializer =
    new _$GgetListingDocumentsData_getListingDocumentsSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments_state>
    _$ggetListingDocumentsDataGetListingDocumentsStateSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_stateSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments_requirements>
    _$ggetListingDocumentsDataGetListingDocumentsRequirementsSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_requirementsSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments_requirements_document>
    _$ggetListingDocumentsDataGetListingDocumentsRequirementsDocumentSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_requirements_documentSerializer();
Serializer<
        GgetListingDocumentsData_getListingDocuments_requirements_replacement>
    _$ggetListingDocumentsDataGetListingDocumentsRequirementsReplacementSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_requirements_replacementSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments_documents>
    _$ggetListingDocumentsDataGetListingDocumentsDocumentsSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_documentsSerializer();
Serializer<GgetListingDocumentsData_getListingDocuments_profile>
    _$ggetListingDocumentsDataGetListingDocumentsProfileSerializer =
    new _$GgetListingDocumentsData_getListingDocuments_profileSerializer();

class _$GgetListingDocumentsDataSerializer
    implements StructuredSerializer<GgetListingDocumentsData> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData,
    _$GgetListingDocumentsData
  ];
  @override
  final String wireName = 'GgetListingDocumentsData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetListingDocumentsData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.getListingDocuments;
    if (value != null) {
      result
        ..add('getListingDocuments')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GgetListingDocumentsData_getListingDocuments)));
    }
    return result;
  }

  @override
  GgetListingDocumentsData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetListingDocumentsDataBuilder();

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
        case 'getListingDocuments':
          result.getListingDocuments.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetListingDocumentsData_getListingDocuments))!
              as GgetListingDocumentsData_getListingDocuments);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetListingDocumentsData_getListingDocumentsSerializer
    implements
        StructuredSerializer<GgetListingDocumentsData_getListingDocuments> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments,
    _$GgetListingDocumentsData_getListingDocuments
  ];
  @override
  final String wireName = 'GgetListingDocumentsData_getListingDocuments';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments object,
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
            specifiedType: const FullType(
                GgetListingDocumentsData_getListingDocuments_state)));
    }
    value = object.requirements;
    if (value != null) {
      result
        ..add('requirements')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GgetListingDocumentsData_getListingDocuments_requirements)
            ])));
    }
    value = object.documents;
    if (value != null) {
      result
        ..add('documents')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GgetListingDocumentsData_getListingDocuments_documents)
            ])));
    }
    value = object.profile;
    if (value != null) {
      result
        ..add('profile')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GgetListingDocumentsData_getListingDocuments_profile)));
    }
    return result;
  }

  @override
  GgetListingDocumentsData_getListingDocuments deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetListingDocumentsData_getListingDocumentsBuilder();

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
                  specifiedType: const FullType(
                      GgetListingDocumentsData_getListingDocuments_state))!
              as GgetListingDocumentsData_getListingDocuments_state);
          break;
        case 'requirements':
          result.requirements.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GgetListingDocumentsData_getListingDocuments_requirements)
              ]))! as BuiltList<Object?>);
          break;
        case 'documents':
          result.documents.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GgetListingDocumentsData_getListingDocuments_documents)
              ]))! as BuiltList<Object?>);
          break;
        case 'profile':
          result.profile.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetListingDocumentsData_getListingDocuments_profile))!
              as GgetListingDocumentsData_getListingDocuments_profile);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetListingDocumentsData_getListingDocuments_stateSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_state> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_state,
    _$GgetListingDocumentsData_getListingDocuments_state
  ];
  @override
  final String wireName = 'GgetListingDocumentsData_getListingDocuments_state';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_state object,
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
  GgetListingDocumentsData_getListingDocuments_state deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_stateBuilder();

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

class _$GgetListingDocumentsData_getListingDocuments_requirementsSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_requirements> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_requirements,
    _$GgetListingDocumentsData_getListingDocuments_requirements
  ];
  @override
  final String wireName =
      'GgetListingDocumentsData_getListingDocuments_requirements';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_requirements object,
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
            specifiedType: const FullType(
                GgetListingDocumentsData_getListingDocuments_requirements_document)));
    }
    value = object.replacement;
    if (value != null) {
      result
        ..add('replacement')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GgetListingDocumentsData_getListingDocuments_requirements_replacement)));
    }
    return result;
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_requirementsBuilder();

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
                      GgetListingDocumentsData_getListingDocuments_requirements_document))!
              as GgetListingDocumentsData_getListingDocuments_requirements_document);
          break;
        case 'replacement':
          result.replacement.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetListingDocumentsData_getListingDocuments_requirements_replacement))!
              as GgetListingDocumentsData_getListingDocuments_requirements_replacement);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetListingDocumentsData_getListingDocuments_requirements_documentSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_requirements_document> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_requirements_document,
    _$GgetListingDocumentsData_getListingDocuments_requirements_document
  ];
  @override
  final String wireName =
      'GgetListingDocumentsData_getListingDocuments_requirements_document';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_requirements_document object,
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
    return result;
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_document
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder();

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
      }
    }

    return result.build();
  }
}

class _$GgetListingDocumentsData_getListingDocuments_requirements_replacementSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_requirements_replacement> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_requirements_replacement,
    _$GgetListingDocumentsData_getListingDocuments_requirements_replacement
  ];
  @override
  final String wireName =
      'GgetListingDocumentsData_getListingDocuments_requirements_replacement';

  @override
  Iterable<Object?> serialize(
      Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_requirements_replacement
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
  GgetListingDocumentsData_getListingDocuments_requirements_replacement
      deserialize(Serializers serializers, Iterable<Object?> serialized,
          {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder();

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

class _$GgetListingDocumentsData_getListingDocuments_documentsSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_documents> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_documents,
    _$GgetListingDocumentsData_getListingDocuments_documents
  ];
  @override
  final String wireName =
      'GgetListingDocumentsData_getListingDocuments_documents';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_documents object,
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
  GgetListingDocumentsData_getListingDocuments_documents deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_documentsBuilder();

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

class _$GgetListingDocumentsData_getListingDocuments_profileSerializer
    implements
        StructuredSerializer<
            GgetListingDocumentsData_getListingDocuments_profile> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsData_getListingDocuments_profile,
    _$GgetListingDocumentsData_getListingDocuments_profile
  ];
  @override
  final String wireName =
      'GgetListingDocumentsData_getListingDocuments_profile';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetListingDocumentsData_getListingDocuments_profile object,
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
  GgetListingDocumentsData_getListingDocuments_profile deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetListingDocumentsData_getListingDocuments_profileBuilder();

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

class _$GgetListingDocumentsData extends GgetListingDocumentsData {
  @override
  final String G__typename;
  @override
  final GgetListingDocumentsData_getListingDocuments? getListingDocuments;

  factory _$GgetListingDocumentsData(
          [void Function(GgetListingDocumentsDataBuilder)? updates]) =>
      (new GgetListingDocumentsDataBuilder()..update(updates))._build();

  _$GgetListingDocumentsData._(
      {required this.G__typename, this.getListingDocuments})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetListingDocumentsData', 'G__typename');
  }

  @override
  GgetListingDocumentsData rebuild(
          void Function(GgetListingDocumentsDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsDataBuilder toBuilder() =>
      new GgetListingDocumentsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData &&
        G__typename == other.G__typename &&
        getListingDocuments == other.getListingDocuments;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, getListingDocuments.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetListingDocumentsData')
          ..add('G__typename', G__typename)
          ..add('getListingDocuments', getListingDocuments))
        .toString();
  }
}

class GgetListingDocumentsDataBuilder
    implements
        Builder<GgetListingDocumentsData, GgetListingDocumentsDataBuilder> {
  _$GgetListingDocumentsData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GgetListingDocumentsData_getListingDocumentsBuilder? _getListingDocuments;
  GgetListingDocumentsData_getListingDocumentsBuilder get getListingDocuments =>
      _$this._getListingDocuments ??=
          new GgetListingDocumentsData_getListingDocumentsBuilder();
  set getListingDocuments(
          GgetListingDocumentsData_getListingDocumentsBuilder?
              getListingDocuments) =>
      _$this._getListingDocuments = getListingDocuments;

  GgetListingDocumentsDataBuilder() {
    GgetListingDocumentsData._initializeBuilder(this);
  }

  GgetListingDocumentsDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _getListingDocuments = $v.getListingDocuments?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetListingDocumentsData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData;
  }

  @override
  void update(void Function(GgetListingDocumentsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData build() => _build();

  _$GgetListingDocumentsData _build() {
    _$GgetListingDocumentsData _$result;
    try {
      _$result = _$v ??
          new _$GgetListingDocumentsData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GgetListingDocumentsData', 'G__typename'),
              getListingDocuments: _getListingDocuments?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'getListingDocuments';
        _getListingDocuments?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetListingDocumentsData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetListingDocumentsData_getListingDocuments
    extends GgetListingDocumentsData_getListingDocuments {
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
  final GgetListingDocumentsData_getListingDocuments_state? state;
  @override
  final BuiltList<GgetListingDocumentsData_getListingDocuments_requirements?>?
      requirements;
  @override
  final BuiltList<GgetListingDocumentsData_getListingDocuments_documents?>?
      documents;
  @override
  final GgetListingDocumentsData_getListingDocuments_profile? profile;

  factory _$GgetListingDocumentsData_getListingDocuments(
          [void Function(GgetListingDocumentsData_getListingDocumentsBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocumentsBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments._(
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
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetListingDocumentsData_getListingDocuments', 'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments rebuild(
          void Function(GgetListingDocumentsData_getListingDocumentsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocumentsBuilder toBuilder() =>
      new GgetListingDocumentsData_getListingDocumentsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData_getListingDocuments &&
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
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments')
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

class GgetListingDocumentsData_getListingDocumentsBuilder
    implements
        Builder<GgetListingDocumentsData_getListingDocuments,
            GgetListingDocumentsData_getListingDocumentsBuilder> {
  _$GgetListingDocumentsData_getListingDocuments? _$v;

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

  GgetListingDocumentsData_getListingDocuments_stateBuilder? _state;
  GgetListingDocumentsData_getListingDocuments_stateBuilder get state =>
      _$this._state ??=
          new GgetListingDocumentsData_getListingDocuments_stateBuilder();
  set state(GgetListingDocumentsData_getListingDocuments_stateBuilder? state) =>
      _$this._state = state;

  ListBuilder<GgetListingDocumentsData_getListingDocuments_requirements?>?
      _requirements;
  ListBuilder<GgetListingDocumentsData_getListingDocuments_requirements?>
      get requirements => _$this._requirements ??= new ListBuilder<
          GgetListingDocumentsData_getListingDocuments_requirements?>();
  set requirements(
          ListBuilder<
                  GgetListingDocumentsData_getListingDocuments_requirements?>?
              requirements) =>
      _$this._requirements = requirements;

  ListBuilder<GgetListingDocumentsData_getListingDocuments_documents?>?
      _documents;
  ListBuilder<GgetListingDocumentsData_getListingDocuments_documents?>
      get documents => _$this._documents ??= new ListBuilder<
          GgetListingDocumentsData_getListingDocuments_documents?>();
  set documents(
          ListBuilder<GgetListingDocumentsData_getListingDocuments_documents?>?
              documents) =>
      _$this._documents = documents;

  GgetListingDocumentsData_getListingDocuments_profileBuilder? _profile;
  GgetListingDocumentsData_getListingDocuments_profileBuilder get profile =>
      _$this._profile ??=
          new GgetListingDocumentsData_getListingDocuments_profileBuilder();
  set profile(
          GgetListingDocumentsData_getListingDocuments_profileBuilder?
              profile) =>
      _$this._profile = profile;

  GgetListingDocumentsData_getListingDocumentsBuilder() {
    GgetListingDocumentsData_getListingDocuments._initializeBuilder(this);
  }

  GgetListingDocumentsData_getListingDocumentsBuilder get _$this {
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
  void replace(GgetListingDocumentsData_getListingDocuments other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData_getListingDocuments;
  }

  @override
  void update(
      void Function(GgetListingDocumentsData_getListingDocumentsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments build() => _build();

  _$GgetListingDocumentsData_getListingDocuments _build() {
    _$GgetListingDocumentsData_getListingDocuments _$result;
    try {
      _$result = _$v ??
          new _$GgetListingDocumentsData_getListingDocuments._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GgetListingDocumentsData_getListingDocuments',
                  'G__typename'),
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
            r'GgetListingDocumentsData_getListingDocuments',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetListingDocumentsData_getListingDocuments_state
    extends GgetListingDocumentsData_getListingDocuments_state {
  @override
  final String G__typename;
  @override
  final String? state;
  @override
  final BuiltList<String?>? missingTypeCodes;

  factory _$GgetListingDocumentsData_getListingDocuments_state(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_stateBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_stateBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_state._(
      {required this.G__typename, this.state, this.missingTypeCodes})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetListingDocumentsData_getListingDocuments_state', 'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_state rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_stateBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_stateBuilder toBuilder() =>
      new GgetListingDocumentsData_getListingDocuments_stateBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData_getListingDocuments_state &&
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
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments_state')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingTypeCodes', missingTypeCodes))
        .toString();
  }
}

class GgetListingDocumentsData_getListingDocuments_stateBuilder
    implements
        Builder<GgetListingDocumentsData_getListingDocuments_state,
            GgetListingDocumentsData_getListingDocuments_stateBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_state? _$v;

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

  GgetListingDocumentsData_getListingDocuments_stateBuilder() {
    GgetListingDocumentsData_getListingDocuments_state._initializeBuilder(this);
  }

  GgetListingDocumentsData_getListingDocuments_stateBuilder get _$this {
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
  void replace(GgetListingDocumentsData_getListingDocuments_state other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData_getListingDocuments_state;
  }

  @override
  void update(
      void Function(GgetListingDocumentsData_getListingDocuments_stateBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_state build() => _build();

  _$GgetListingDocumentsData_getListingDocuments_state _build() {
    _$GgetListingDocumentsData_getListingDocuments_state _$result;
    try {
      _$result = _$v ??
          new _$GgetListingDocumentsData_getListingDocuments_state._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GgetListingDocumentsData_getListingDocuments_state',
                  'G__typename'),
              state: state,
              missingTypeCodes: _missingTypeCodes?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingTypeCodes';
        _missingTypeCodes?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetListingDocumentsData_getListingDocuments_state',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetListingDocumentsData_getListingDocuments_requirements
    extends GgetListingDocumentsData_getListingDocuments_requirements {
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
  final GgetListingDocumentsData_getListingDocuments_requirements_document?
      document;
  @override
  final GgetListingDocumentsData_getListingDocuments_requirements_replacement?
      replacement;

  factory _$GgetListingDocumentsData_getListingDocuments_requirements(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_requirementsBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_requirementsBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_requirements._(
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
        G__typename,
        r'GgetListingDocumentsData_getListingDocuments_requirements',
        'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_requirementsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_requirementsBuilder
      toBuilder() =>
          new GgetListingDocumentsData_getListingDocuments_requirementsBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData_getListingDocuments_requirements &&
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
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments_requirements')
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

class GgetListingDocumentsData_getListingDocuments_requirementsBuilder
    implements
        Builder<GgetListingDocumentsData_getListingDocuments_requirements,
            GgetListingDocumentsData_getListingDocuments_requirementsBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_requirements? _$v;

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

  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder?
      _document;
  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
      get document => _$this._document ??=
          new GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder();
  set document(
          GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder?
              document) =>
      _$this._document = document;

  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder?
      _replacement;
  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
      get replacement => _$this._replacement ??=
          new GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder();
  set replacement(
          GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder?
              replacement) =>
      _$this._replacement = replacement;

  GgetListingDocumentsData_getListingDocuments_requirementsBuilder() {
    GgetListingDocumentsData_getListingDocuments_requirements
        ._initializeBuilder(this);
  }

  GgetListingDocumentsData_getListingDocuments_requirementsBuilder get _$this {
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
  void replace(
      GgetListingDocumentsData_getListingDocuments_requirements other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData_getListingDocuments_requirements;
  }

  @override
  void update(
      void Function(
              GgetListingDocumentsData_getListingDocuments_requirementsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements build() => _build();

  _$GgetListingDocumentsData_getListingDocuments_requirements _build() {
    _$GgetListingDocumentsData_getListingDocuments_requirements _$result;
    try {
      _$result = _$v ??
          new _$GgetListingDocumentsData_getListingDocuments_requirements._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GgetListingDocumentsData_getListingDocuments_requirements',
                  'G__typename'),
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
            r'GgetListingDocumentsData_getListingDocuments_requirements',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetListingDocumentsData_getListingDocuments_requirements_document
    extends GgetListingDocumentsData_getListingDocuments_requirements_document {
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

  factory _$GgetListingDocumentsData_getListingDocuments_requirements_document(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_requirements_document._(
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
      this.replacesDocumentId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GgetListingDocumentsData_getListingDocuments_requirements_document',
        'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_document rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
      toBuilder() =>
          new GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GgetListingDocumentsData_getListingDocuments_requirements_document &&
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
        replacesDocumentId == other.replacesDocumentId;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments_requirements_document')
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
          ..add('replacesDocumentId', replacesDocumentId))
        .toString();
  }
}

class GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
    implements
        Builder<
            GgetListingDocumentsData_getListingDocuments_requirements_document,
            GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_requirements_document? _$v;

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

  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder() {
    GgetListingDocumentsData_getListingDocuments_requirements_document
        ._initializeBuilder(this);
  }

  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
      get _$this {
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GgetListingDocumentsData_getListingDocuments_requirements_document
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GgetListingDocumentsData_getListingDocuments_requirements_document;
  }

  @override
  void update(
      void Function(
              GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_document build() =>
      _build();

  _$GgetListingDocumentsData_getListingDocuments_requirements_document
      _build() {
    final _$result = _$v ??
        new _$GgetListingDocumentsData_getListingDocuments_requirements_document
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetListingDocumentsData_getListingDocuments_requirements_document',
                'G__typename'),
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
            replacesDocumentId: replacesDocumentId);
    replace(_$result);
    return _$result;
  }
}

class _$GgetListingDocumentsData_getListingDocuments_requirements_replacement
    extends GgetListingDocumentsData_getListingDocuments_requirements_replacement {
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

  factory _$GgetListingDocumentsData_getListingDocuments_requirements_replacement(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_requirements_replacement._(
      {required this.G__typename,
      this.id,
      this.status,
      this.effectiveStatus,
      this.rejectionReasonCode,
      this.rejectionComment,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GgetListingDocumentsData_getListingDocuments_requirements_replacement',
        'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_replacement rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
      toBuilder() =>
          new GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GgetListingDocumentsData_getListingDocuments_requirements_replacement &&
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
            r'GgetListingDocumentsData_getListingDocuments_requirements_replacement')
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

class GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
    implements
        Builder<
            GgetListingDocumentsData_getListingDocuments_requirements_replacement,
            GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_requirements_replacement? _$v;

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

  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder() {
    GgetListingDocumentsData_getListingDocuments_requirements_replacement
        ._initializeBuilder(this);
  }

  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
      get _$this {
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
  void replace(
      GgetListingDocumentsData_getListingDocuments_requirements_replacement
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GgetListingDocumentsData_getListingDocuments_requirements_replacement;
  }

  @override
  void update(
      void Function(
              GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_requirements_replacement
      build() => _build();

  _$GgetListingDocumentsData_getListingDocuments_requirements_replacement
      _build() {
    final _$result = _$v ??
        new _$GgetListingDocumentsData_getListingDocuments_requirements_replacement
            ._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetListingDocumentsData_getListingDocuments_requirements_replacement',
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

class _$GgetListingDocumentsData_getListingDocuments_documents
    extends GgetListingDocumentsData_getListingDocuments_documents {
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

  factory _$GgetListingDocumentsData_getListingDocuments_documents(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_documentsBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_documentsBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_documents._(
      {required this.G__typename,
      this.id,
      this.typeCode,
      this.customLabel,
      this.status,
      this.effectiveStatus,
      this.expiresAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GgetListingDocumentsData_getListingDocuments_documents',
        'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_documents rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_documentsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_documentsBuilder toBuilder() =>
      new GgetListingDocumentsData_getListingDocuments_documentsBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData_getListingDocuments_documents &&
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
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments_documents')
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

class GgetListingDocumentsData_getListingDocuments_documentsBuilder
    implements
        Builder<GgetListingDocumentsData_getListingDocuments_documents,
            GgetListingDocumentsData_getListingDocuments_documentsBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_documents? _$v;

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

  GgetListingDocumentsData_getListingDocuments_documentsBuilder() {
    GgetListingDocumentsData_getListingDocuments_documents._initializeBuilder(
        this);
  }

  GgetListingDocumentsData_getListingDocuments_documentsBuilder get _$this {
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
  void replace(GgetListingDocumentsData_getListingDocuments_documents other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData_getListingDocuments_documents;
  }

  @override
  void update(
      void Function(
              GgetListingDocumentsData_getListingDocuments_documentsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_documents build() => _build();

  _$GgetListingDocumentsData_getListingDocuments_documents _build() {
    final _$result = _$v ??
        new _$GgetListingDocumentsData_getListingDocuments_documents._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetListingDocumentsData_getListingDocuments_documents',
                'G__typename'),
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

class _$GgetListingDocumentsData_getListingDocuments_profile
    extends GgetListingDocumentsData_getListingDocuments_profile {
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

  factory _$GgetListingDocumentsData_getListingDocuments_profile(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_profileBuilder)?
              updates]) =>
      (new GgetListingDocumentsData_getListingDocuments_profileBuilder()
            ..update(updates))
          ._build();

  _$GgetListingDocumentsData_getListingDocuments_profile._(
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
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetListingDocumentsData_getListingDocuments_profile', 'G__typename');
  }

  @override
  GgetListingDocumentsData_getListingDocuments_profile rebuild(
          void Function(
                  GgetListingDocumentsData_getListingDocuments_profileBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsData_getListingDocuments_profileBuilder toBuilder() =>
      new GgetListingDocumentsData_getListingDocuments_profileBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsData_getListingDocuments_profile &&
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
    return (newBuiltValueToStringHelper(
            r'GgetListingDocumentsData_getListingDocuments_profile')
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

class GgetListingDocumentsData_getListingDocuments_profileBuilder
    implements
        Builder<GgetListingDocumentsData_getListingDocuments_profile,
            GgetListingDocumentsData_getListingDocuments_profileBuilder> {
  _$GgetListingDocumentsData_getListingDocuments_profile? _$v;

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

  GgetListingDocumentsData_getListingDocuments_profileBuilder() {
    GgetListingDocumentsData_getListingDocuments_profile._initializeBuilder(
        this);
  }

  GgetListingDocumentsData_getListingDocuments_profileBuilder get _$this {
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
  void replace(GgetListingDocumentsData_getListingDocuments_profile other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsData_getListingDocuments_profile;
  }

  @override
  void update(
      void Function(
              GgetListingDocumentsData_getListingDocuments_profileBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsData_getListingDocuments_profile build() => _build();

  _$GgetListingDocumentsData_getListingDocuments_profile _build() {
    final _$result = _$v ??
        new _$GgetListingDocumentsData_getListingDocuments_profile._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetListingDocumentsData_getListingDocuments_profile',
                'G__typename'),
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
