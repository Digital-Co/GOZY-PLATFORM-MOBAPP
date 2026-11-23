// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_document.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsubmitDocumentData> _$gsubmitDocumentDataSerializer =
    new _$GsubmitDocumentDataSerializer();
Serializer<GsubmitDocumentData_submitDocument>
    _$gsubmitDocumentDataSubmitDocumentSerializer =
    new _$GsubmitDocumentData_submitDocumentSerializer();
Serializer<GsubmitDocumentData_submitDocument_document>
    _$gsubmitDocumentDataSubmitDocumentDocumentSerializer =
    new _$GsubmitDocumentData_submitDocument_documentSerializer();

class _$GsubmitDocumentDataSerializer
    implements StructuredSerializer<GsubmitDocumentData> {
  @override
  final Iterable<Type> types = const [
    GsubmitDocumentData,
    _$GsubmitDocumentData
  ];
  @override
  final String wireName = 'GsubmitDocumentData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsubmitDocumentData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.submitDocument;
    if (value != null) {
      result
        ..add('submitDocument')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GsubmitDocumentData_submitDocument)));
    }
    return result;
  }

  @override
  GsubmitDocumentData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitDocumentDataBuilder();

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
        case 'submitDocument':
          result.submitDocument.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GsubmitDocumentData_submitDocument))!
              as GsubmitDocumentData_submitDocument);
          break;
      }
    }

    return result.build();
  }
}

class _$GsubmitDocumentData_submitDocumentSerializer
    implements StructuredSerializer<GsubmitDocumentData_submitDocument> {
  @override
  final Iterable<Type> types = const [
    GsubmitDocumentData_submitDocument,
    _$GsubmitDocumentData_submitDocument
  ];
  @override
  final String wireName = 'GsubmitDocumentData_submitDocument';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsubmitDocumentData_submitDocument object,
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
    value = object.document;
    if (value != null) {
      result
        ..add('document')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GsubmitDocumentData_submitDocument_document)));
    }
    return result;
  }

  @override
  GsubmitDocumentData_submitDocument deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitDocumentData_submitDocumentBuilder();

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
        case 'document':
          result.document.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GsubmitDocumentData_submitDocument_document))!
              as GsubmitDocumentData_submitDocument_document);
          break;
      }
    }

    return result.build();
  }
}

class _$GsubmitDocumentData_submitDocument_documentSerializer
    implements
        StructuredSerializer<GsubmitDocumentData_submitDocument_document> {
  @override
  final Iterable<Type> types = const [
    GsubmitDocumentData_submitDocument_document,
    _$GsubmitDocumentData_submitDocument_document
  ];
  @override
  final String wireName = 'GsubmitDocumentData_submitDocument_document';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GsubmitDocumentData_submitDocument_document object,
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
    value = object.daysLeft;
    if (value != null) {
      result
        ..add('daysLeft')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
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
  GsubmitDocumentData_submitDocument_document deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitDocumentData_submitDocument_documentBuilder();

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
        case 'daysLeft':
          result.daysLeft = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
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

class _$GsubmitDocumentData extends GsubmitDocumentData {
  @override
  final String G__typename;
  @override
  final GsubmitDocumentData_submitDocument? submitDocument;

  factory _$GsubmitDocumentData(
          [void Function(GsubmitDocumentDataBuilder)? updates]) =>
      (new GsubmitDocumentDataBuilder()..update(updates))._build();

  _$GsubmitDocumentData._({required this.G__typename, this.submitDocument})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsubmitDocumentData', 'G__typename');
  }

  @override
  GsubmitDocumentData rebuild(
          void Function(GsubmitDocumentDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitDocumentDataBuilder toBuilder() =>
      new GsubmitDocumentDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitDocumentData &&
        G__typename == other.G__typename &&
        submitDocument == other.submitDocument;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, submitDocument.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsubmitDocumentData')
          ..add('G__typename', G__typename)
          ..add('submitDocument', submitDocument))
        .toString();
  }
}

class GsubmitDocumentDataBuilder
    implements Builder<GsubmitDocumentData, GsubmitDocumentDataBuilder> {
  _$GsubmitDocumentData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GsubmitDocumentData_submitDocumentBuilder? _submitDocument;
  GsubmitDocumentData_submitDocumentBuilder get submitDocument =>
      _$this._submitDocument ??=
          new GsubmitDocumentData_submitDocumentBuilder();
  set submitDocument(
          GsubmitDocumentData_submitDocumentBuilder? submitDocument) =>
      _$this._submitDocument = submitDocument;

  GsubmitDocumentDataBuilder() {
    GsubmitDocumentData._initializeBuilder(this);
  }

  GsubmitDocumentDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _submitDocument = $v.submitDocument?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitDocumentData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitDocumentData;
  }

  @override
  void update(void Function(GsubmitDocumentDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitDocumentData build() => _build();

  _$GsubmitDocumentData _build() {
    _$GsubmitDocumentData _$result;
    try {
      _$result = _$v ??
          new _$GsubmitDocumentData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsubmitDocumentData', 'G__typename'),
              submitDocument: _submitDocument?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submitDocument';
        _submitDocument?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsubmitDocumentData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsubmitDocumentData_submitDocument
    extends GsubmitDocumentData_submitDocument {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final GsubmitDocumentData_submitDocument_document? document;

  factory _$GsubmitDocumentData_submitDocument(
          [void Function(GsubmitDocumentData_submitDocumentBuilder)?
              updates]) =>
      (new GsubmitDocumentData_submitDocumentBuilder()..update(updates))
          ._build();

  _$GsubmitDocumentData_submitDocument._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.document})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsubmitDocumentData_submitDocument', 'G__typename');
  }

  @override
  GsubmitDocumentData_submitDocument rebuild(
          void Function(GsubmitDocumentData_submitDocumentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitDocumentData_submitDocumentBuilder toBuilder() =>
      new GsubmitDocumentData_submitDocumentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitDocumentData_submitDocument &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage &&
        document == other.document;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsubmitDocumentData_submitDocument')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('document', document))
        .toString();
  }
}

class GsubmitDocumentData_submitDocumentBuilder
    implements
        Builder<GsubmitDocumentData_submitDocument,
            GsubmitDocumentData_submitDocumentBuilder> {
  _$GsubmitDocumentData_submitDocument? _$v;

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

  GsubmitDocumentData_submitDocument_documentBuilder? _document;
  GsubmitDocumentData_submitDocument_documentBuilder get document =>
      _$this._document ??=
          new GsubmitDocumentData_submitDocument_documentBuilder();
  set document(GsubmitDocumentData_submitDocument_documentBuilder? document) =>
      _$this._document = document;

  GsubmitDocumentData_submitDocumentBuilder() {
    GsubmitDocumentData_submitDocument._initializeBuilder(this);
  }

  GsubmitDocumentData_submitDocumentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorCode = $v.errorCode;
      _errorMessage = $v.errorMessage;
      _document = $v.document?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitDocumentData_submitDocument other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitDocumentData_submitDocument;
  }

  @override
  void update(
      void Function(GsubmitDocumentData_submitDocumentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitDocumentData_submitDocument build() => _build();

  _$GsubmitDocumentData_submitDocument _build() {
    _$GsubmitDocumentData_submitDocument _$result;
    try {
      _$result = _$v ??
          new _$GsubmitDocumentData_submitDocument._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GsubmitDocumentData_submitDocument', 'G__typename'),
              status: status,
              errorCode: errorCode,
              errorMessage: errorMessage,
              document: _document?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'document';
        _document?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsubmitDocumentData_submitDocument', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsubmitDocumentData_submitDocument_document
    extends GsubmitDocumentData_submitDocument_document {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? typeCode;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? expiresAt;
  @override
  final int? daysLeft;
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

  factory _$GsubmitDocumentData_submitDocument_document(
          [void Function(GsubmitDocumentData_submitDocument_documentBuilder)?
              updates]) =>
      (new GsubmitDocumentData_submitDocument_documentBuilder()
            ..update(updates))
          ._build();

  _$GsubmitDocumentData_submitDocument_document._(
      {required this.G__typename,
      this.id,
      this.typeCode,
      this.status,
      this.effectiveStatus,
      this.expiresAt,
      this.daysLeft,
      this.createdAt,
      this.replacesDocumentId,
      this.documentNumber,
      this.birthDate,
      this.needsNumber,
      this.needsBirthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GsubmitDocumentData_submitDocument_document', 'G__typename');
  }

  @override
  GsubmitDocumentData_submitDocument_document rebuild(
          void Function(GsubmitDocumentData_submitDocument_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitDocumentData_submitDocument_documentBuilder toBuilder() =>
      new GsubmitDocumentData_submitDocument_documentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitDocumentData_submitDocument_document &&
        G__typename == other.G__typename &&
        id == other.id &&
        typeCode == other.typeCode &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        expiresAt == other.expiresAt &&
        daysLeft == other.daysLeft &&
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
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, daysLeft.hashCode);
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
            r'GsubmitDocumentData_submitDocument_document')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('typeCode', typeCode)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('expiresAt', expiresAt)
          ..add('daysLeft', daysLeft)
          ..add('createdAt', createdAt)
          ..add('replacesDocumentId', replacesDocumentId)
          ..add('documentNumber', documentNumber)
          ..add('birthDate', birthDate)
          ..add('needsNumber', needsNumber)
          ..add('needsBirthDate', needsBirthDate))
        .toString();
  }
}

class GsubmitDocumentData_submitDocument_documentBuilder
    implements
        Builder<GsubmitDocumentData_submitDocument_document,
            GsubmitDocumentData_submitDocument_documentBuilder> {
  _$GsubmitDocumentData_submitDocument_document? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _typeCode;
  String? get typeCode => _$this._typeCode;
  set typeCode(String? typeCode) => _$this._typeCode = typeCode;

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

  int? _daysLeft;
  int? get daysLeft => _$this._daysLeft;
  set daysLeft(int? daysLeft) => _$this._daysLeft = daysLeft;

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

  GsubmitDocumentData_submitDocument_documentBuilder() {
    GsubmitDocumentData_submitDocument_document._initializeBuilder(this);
  }

  GsubmitDocumentData_submitDocument_documentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _typeCode = $v.typeCode;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _expiresAt = $v.expiresAt;
      _daysLeft = $v.daysLeft;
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
  void replace(GsubmitDocumentData_submitDocument_document other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitDocumentData_submitDocument_document;
  }

  @override
  void update(
      void Function(GsubmitDocumentData_submitDocument_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitDocumentData_submitDocument_document build() => _build();

  _$GsubmitDocumentData_submitDocument_document _build() {
    final _$result = _$v ??
        new _$GsubmitDocumentData_submitDocument_document._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GsubmitDocumentData_submitDocument_document', 'G__typename'),
            id: id,
            typeCode: typeCode,
            status: status,
            effectiveStatus: effectiveStatus,
            expiresAt: expiresAt,
            daysLeft: daysLeft,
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

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
