// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inspection_fragment.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GinspectionFragmentData> _$ginspectionFragmentDataSerializer =
    new _$GinspectionFragmentDataSerializer();
Serializer<GinspectionFragmentData_checklist>
    _$ginspectionFragmentDataChecklistSerializer =
    new _$GinspectionFragmentData_checklistSerializer();
Serializer<GinspectionFragmentData_photos>
    _$ginspectionFragmentDataPhotosSerializer =
    new _$GinspectionFragmentData_photosSerializer();
Serializer<GinspectionFragmentData_changeRequest>
    _$ginspectionFragmentDataChangeRequestSerializer =
    new _$GinspectionFragmentData_changeRequestSerializer();
Serializer<GinspectionFragmentData_contest>
    _$ginspectionFragmentDataContestSerializer =
    new _$GinspectionFragmentData_contestSerializer();
Serializer<GinspectionFragmentData_validations>
    _$ginspectionFragmentDataValidationsSerializer =
    new _$GinspectionFragmentData_validationsSerializer();

class _$GinspectionFragmentDataSerializer
    implements StructuredSerializer<GinspectionFragmentData> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData,
    _$GinspectionFragmentData
  ];
  @override
  final String wireName = 'GinspectionFragmentData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData object,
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
              const FullType.nullable(GinspectionFragmentData_checklist)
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
              const FullType.nullable(GinspectionFragmentData_photos)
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
            specifiedType:
                const FullType(GinspectionFragmentData_changeRequest)));
    }
    value = object.contest;
    if (value != null) {
      result
        ..add('contest')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GinspectionFragmentData_contest)));
    }
    value = object.validations;
    if (value != null) {
      result
        ..add('validations')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(GinspectionFragmentData_validations)
            ])));
    }
    return result;
  }

  @override
  GinspectionFragmentData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentDataBuilder();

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
                const FullType.nullable(GinspectionFragmentData_checklist)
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
                const FullType.nullable(GinspectionFragmentData_photos)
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
                  specifiedType:
                      const FullType(GinspectionFragmentData_changeRequest))!
              as GinspectionFragmentData_changeRequest);
          break;
        case 'contest':
          result.contest.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GinspectionFragmentData_contest))!
              as GinspectionFragmentData_contest);
          break;
        case 'validations':
          result.validations.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(GinspectionFragmentData_validations)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GinspectionFragmentData_checklistSerializer
    implements StructuredSerializer<GinspectionFragmentData_checklist> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData_checklist,
    _$GinspectionFragmentData_checklist
  ];
  @override
  final String wireName = 'GinspectionFragmentData_checklist';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData_checklist object,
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
  GinspectionFragmentData_checklist deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentData_checklistBuilder();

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

class _$GinspectionFragmentData_photosSerializer
    implements StructuredSerializer<GinspectionFragmentData_photos> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData_photos,
    _$GinspectionFragmentData_photos
  ];
  @override
  final String wireName = 'GinspectionFragmentData_photos';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData_photos object,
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
  GinspectionFragmentData_photos deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentData_photosBuilder();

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

class _$GinspectionFragmentData_changeRequestSerializer
    implements StructuredSerializer<GinspectionFragmentData_changeRequest> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData_changeRequest,
    _$GinspectionFragmentData_changeRequest
  ];
  @override
  final String wireName = 'GinspectionFragmentData_changeRequest';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData_changeRequest object,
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
  GinspectionFragmentData_changeRequest deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentData_changeRequestBuilder();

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

class _$GinspectionFragmentData_contestSerializer
    implements StructuredSerializer<GinspectionFragmentData_contest> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData_contest,
    _$GinspectionFragmentData_contest
  ];
  @override
  final String wireName = 'GinspectionFragmentData_contest';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData_contest object,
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
  GinspectionFragmentData_contest deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentData_contestBuilder();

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

class _$GinspectionFragmentData_validationsSerializer
    implements StructuredSerializer<GinspectionFragmentData_validations> {
  @override
  final Iterable<Type> types = const [
    GinspectionFragmentData_validations,
    _$GinspectionFragmentData_validations
  ];
  @override
  final String wireName = 'GinspectionFragmentData_validations';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinspectionFragmentData_validations object,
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
  GinspectionFragmentData_validations deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinspectionFragmentData_validationsBuilder();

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

class _$GinspectionFragmentData extends GinspectionFragmentData {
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
  final BuiltList<GinspectionFragmentData_checklist?>? checklist;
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
  final BuiltList<GinspectionFragmentData_photos?>? photos;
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
  final GinspectionFragmentData_changeRequest? changeRequest;
  @override
  final GinspectionFragmentData_contest? contest;
  @override
  final BuiltList<GinspectionFragmentData_validations?>? validations;

  factory _$GinspectionFragmentData(
          [void Function(GinspectionFragmentDataBuilder)? updates]) =>
      (new GinspectionFragmentDataBuilder()..update(updates))._build();

  _$GinspectionFragmentData._(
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
        G__typename, r'GinspectionFragmentData', 'G__typename');
  }

  @override
  GinspectionFragmentData rebuild(
          void Function(GinspectionFragmentDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentDataBuilder toBuilder() =>
      new GinspectionFragmentDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData &&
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
    return (newBuiltValueToStringHelper(r'GinspectionFragmentData')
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

class GinspectionFragmentDataBuilder
    implements
        Builder<GinspectionFragmentData, GinspectionFragmentDataBuilder> {
  _$GinspectionFragmentData? _$v;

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

  ListBuilder<GinspectionFragmentData_checklist?>? _checklist;
  ListBuilder<GinspectionFragmentData_checklist?> get checklist =>
      _$this._checklist ??=
          new ListBuilder<GinspectionFragmentData_checklist?>();
  set checklist(ListBuilder<GinspectionFragmentData_checklist?>? checklist) =>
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

  ListBuilder<GinspectionFragmentData_photos?>? _photos;
  ListBuilder<GinspectionFragmentData_photos?> get photos =>
      _$this._photos ??= new ListBuilder<GinspectionFragmentData_photos?>();
  set photos(ListBuilder<GinspectionFragmentData_photos?>? photos) =>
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

  GinspectionFragmentData_changeRequestBuilder? _changeRequest;
  GinspectionFragmentData_changeRequestBuilder get changeRequest =>
      _$this._changeRequest ??=
          new GinspectionFragmentData_changeRequestBuilder();
  set changeRequest(
          GinspectionFragmentData_changeRequestBuilder? changeRequest) =>
      _$this._changeRequest = changeRequest;

  GinspectionFragmentData_contestBuilder? _contest;
  GinspectionFragmentData_contestBuilder get contest =>
      _$this._contest ??= new GinspectionFragmentData_contestBuilder();
  set contest(GinspectionFragmentData_contestBuilder? contest) =>
      _$this._contest = contest;

  ListBuilder<GinspectionFragmentData_validations?>? _validations;
  ListBuilder<GinspectionFragmentData_validations?> get validations =>
      _$this._validations ??=
          new ListBuilder<GinspectionFragmentData_validations?>();
  set validations(
          ListBuilder<GinspectionFragmentData_validations?>? validations) =>
      _$this._validations = validations;

  GinspectionFragmentDataBuilder() {
    GinspectionFragmentData._initializeBuilder(this);
  }

  GinspectionFragmentDataBuilder get _$this {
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
  void replace(GinspectionFragmentData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData;
  }

  @override
  void update(void Function(GinspectionFragmentDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData build() => _build();

  _$GinspectionFragmentData _build() {
    _$GinspectionFragmentData _$result;
    try {
      _$result = _$v ??
          new _$GinspectionFragmentData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GinspectionFragmentData', 'G__typename'),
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
            r'GinspectionFragmentData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GinspectionFragmentData_checklist
    extends GinspectionFragmentData_checklist {
  @override
  final String G__typename;
  @override
  final String? key;
  @override
  final bool? present;

  factory _$GinspectionFragmentData_checklist(
          [void Function(GinspectionFragmentData_checklistBuilder)? updates]) =>
      (new GinspectionFragmentData_checklistBuilder()..update(updates))
          ._build();

  _$GinspectionFragmentData_checklist._(
      {required this.G__typename, this.key, this.present})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GinspectionFragmentData_checklist', 'G__typename');
  }

  @override
  GinspectionFragmentData_checklist rebuild(
          void Function(GinspectionFragmentData_checklistBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentData_checklistBuilder toBuilder() =>
      new GinspectionFragmentData_checklistBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData_checklist &&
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
    return (newBuiltValueToStringHelper(r'GinspectionFragmentData_checklist')
          ..add('G__typename', G__typename)
          ..add('key', key)
          ..add('present', present))
        .toString();
  }
}

class GinspectionFragmentData_checklistBuilder
    implements
        Builder<GinspectionFragmentData_checklist,
            GinspectionFragmentData_checklistBuilder> {
  _$GinspectionFragmentData_checklist? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  bool? _present;
  bool? get present => _$this._present;
  set present(bool? present) => _$this._present = present;

  GinspectionFragmentData_checklistBuilder() {
    GinspectionFragmentData_checklist._initializeBuilder(this);
  }

  GinspectionFragmentData_checklistBuilder get _$this {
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
  void replace(GinspectionFragmentData_checklist other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData_checklist;
  }

  @override
  void update(
      void Function(GinspectionFragmentData_checklistBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData_checklist build() => _build();

  _$GinspectionFragmentData_checklist _build() {
    final _$result = _$v ??
        new _$GinspectionFragmentData_checklist._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GinspectionFragmentData_checklist', 'G__typename'),
            key: key,
            present: present);
    replace(_$result);
    return _$result;
  }
}

class _$GinspectionFragmentData_photos extends GinspectionFragmentData_photos {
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

  factory _$GinspectionFragmentData_photos(
          [void Function(GinspectionFragmentData_photosBuilder)? updates]) =>
      (new GinspectionFragmentData_photosBuilder()..update(updates))._build();

  _$GinspectionFragmentData_photos._(
      {required this.G__typename,
      this.id,
      this.kind,
      this.position,
      this.uploadedBy,
      this.uploadedByRole,
      this.createdAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GinspectionFragmentData_photos', 'G__typename');
  }

  @override
  GinspectionFragmentData_photos rebuild(
          void Function(GinspectionFragmentData_photosBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentData_photosBuilder toBuilder() =>
      new GinspectionFragmentData_photosBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData_photos &&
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
    return (newBuiltValueToStringHelper(r'GinspectionFragmentData_photos')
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

class GinspectionFragmentData_photosBuilder
    implements
        Builder<GinspectionFragmentData_photos,
            GinspectionFragmentData_photosBuilder> {
  _$GinspectionFragmentData_photos? _$v;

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

  GinspectionFragmentData_photosBuilder() {
    GinspectionFragmentData_photos._initializeBuilder(this);
  }

  GinspectionFragmentData_photosBuilder get _$this {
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
  void replace(GinspectionFragmentData_photos other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData_photos;
  }

  @override
  void update(void Function(GinspectionFragmentData_photosBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData_photos build() => _build();

  _$GinspectionFragmentData_photos _build() {
    final _$result = _$v ??
        new _$GinspectionFragmentData_photos._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GinspectionFragmentData_photos', 'G__typename'),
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

class _$GinspectionFragmentData_changeRequest
    extends GinspectionFragmentData_changeRequest {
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

  factory _$GinspectionFragmentData_changeRequest(
          [void Function(GinspectionFragmentData_changeRequestBuilder)?
              updates]) =>
      (new GinspectionFragmentData_changeRequestBuilder()..update(updates))
          ._build();

  _$GinspectionFragmentData_changeRequest._(
      {required this.G__typename,
      this.comment,
      this.byUserId,
      this.byName,
      this.at})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GinspectionFragmentData_changeRequest', 'G__typename');
  }

  @override
  GinspectionFragmentData_changeRequest rebuild(
          void Function(GinspectionFragmentData_changeRequestBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentData_changeRequestBuilder toBuilder() =>
      new GinspectionFragmentData_changeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData_changeRequest &&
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
            r'GinspectionFragmentData_changeRequest')
          ..add('G__typename', G__typename)
          ..add('comment', comment)
          ..add('byUserId', byUserId)
          ..add('byName', byName)
          ..add('at', at))
        .toString();
  }
}

class GinspectionFragmentData_changeRequestBuilder
    implements
        Builder<GinspectionFragmentData_changeRequest,
            GinspectionFragmentData_changeRequestBuilder> {
  _$GinspectionFragmentData_changeRequest? _$v;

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

  GinspectionFragmentData_changeRequestBuilder() {
    GinspectionFragmentData_changeRequest._initializeBuilder(this);
  }

  GinspectionFragmentData_changeRequestBuilder get _$this {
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
  void replace(GinspectionFragmentData_changeRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData_changeRequest;
  }

  @override
  void update(
      void Function(GinspectionFragmentData_changeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData_changeRequest build() => _build();

  _$GinspectionFragmentData_changeRequest _build() {
    final _$result = _$v ??
        new _$GinspectionFragmentData_changeRequest._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GinspectionFragmentData_changeRequest', 'G__typename'),
            comment: comment,
            byUserId: byUserId,
            byName: byName,
            at: at);
    replace(_$result);
    return _$result;
  }
}

class _$GinspectionFragmentData_contest
    extends GinspectionFragmentData_contest {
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

  factory _$GinspectionFragmentData_contest(
          [void Function(GinspectionFragmentData_contestBuilder)? updates]) =>
      (new GinspectionFragmentData_contestBuilder()..update(updates))._build();

  _$GinspectionFragmentData_contest._(
      {required this.G__typename,
      this.comment,
      this.byUserId,
      this.byName,
      this.at,
      this.photoIds,
      this.disputeId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GinspectionFragmentData_contest', 'G__typename');
  }

  @override
  GinspectionFragmentData_contest rebuild(
          void Function(GinspectionFragmentData_contestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentData_contestBuilder toBuilder() =>
      new GinspectionFragmentData_contestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData_contest &&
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
    return (newBuiltValueToStringHelper(r'GinspectionFragmentData_contest')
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

class GinspectionFragmentData_contestBuilder
    implements
        Builder<GinspectionFragmentData_contest,
            GinspectionFragmentData_contestBuilder> {
  _$GinspectionFragmentData_contest? _$v;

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

  GinspectionFragmentData_contestBuilder() {
    GinspectionFragmentData_contest._initializeBuilder(this);
  }

  GinspectionFragmentData_contestBuilder get _$this {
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
  void replace(GinspectionFragmentData_contest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData_contest;
  }

  @override
  void update(void Function(GinspectionFragmentData_contestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData_contest build() => _build();

  _$GinspectionFragmentData_contest _build() {
    _$GinspectionFragmentData_contest _$result;
    try {
      _$result = _$v ??
          new _$GinspectionFragmentData_contest._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GinspectionFragmentData_contest', 'G__typename'),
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
            r'GinspectionFragmentData_contest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GinspectionFragmentData_validations
    extends GinspectionFragmentData_validations {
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

  factory _$GinspectionFragmentData_validations(
          [void Function(GinspectionFragmentData_validationsBuilder)?
              updates]) =>
      (new GinspectionFragmentData_validationsBuilder()..update(updates))
          ._build();

  _$GinspectionFragmentData_validations._(
      {required this.G__typename,
      this.userId,
      this.name,
      this.role,
      this.validatedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GinspectionFragmentData_validations', 'G__typename');
  }

  @override
  GinspectionFragmentData_validations rebuild(
          void Function(GinspectionFragmentData_validationsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinspectionFragmentData_validationsBuilder toBuilder() =>
      new GinspectionFragmentData_validationsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinspectionFragmentData_validations &&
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
    return (newBuiltValueToStringHelper(r'GinspectionFragmentData_validations')
          ..add('G__typename', G__typename)
          ..add('userId', userId)
          ..add('name', name)
          ..add('role', role)
          ..add('validatedAt', validatedAt))
        .toString();
  }
}

class GinspectionFragmentData_validationsBuilder
    implements
        Builder<GinspectionFragmentData_validations,
            GinspectionFragmentData_validationsBuilder> {
  _$GinspectionFragmentData_validations? _$v;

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

  GinspectionFragmentData_validationsBuilder() {
    GinspectionFragmentData_validations._initializeBuilder(this);
  }

  GinspectionFragmentData_validationsBuilder get _$this {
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
  void replace(GinspectionFragmentData_validations other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinspectionFragmentData_validations;
  }

  @override
  void update(
      void Function(GinspectionFragmentData_validationsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinspectionFragmentData_validations build() => _build();

  _$GinspectionFragmentData_validations _build() {
    final _$result = _$v ??
        new _$GinspectionFragmentData_validations._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GinspectionFragmentData_validations', 'G__typename'),
            userId: userId,
            name: name,
            role: role,
            validatedAt: validatedAt);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
