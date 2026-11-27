// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'replace_document.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GreplaceDocumentData> _$greplaceDocumentDataSerializer =
    new _$GreplaceDocumentDataSerializer();
Serializer<GreplaceDocumentData_replaceDocument>
    _$greplaceDocumentDataReplaceDocumentSerializer =
    new _$GreplaceDocumentData_replaceDocumentSerializer();
Serializer<GreplaceDocumentData_replaceDocument_document>
    _$greplaceDocumentDataReplaceDocumentDocumentSerializer =
    new _$GreplaceDocumentData_replaceDocument_documentSerializer();

class _$GreplaceDocumentDataSerializer
    implements StructuredSerializer<GreplaceDocumentData> {
  @override
  final Iterable<Type> types = const [
    GreplaceDocumentData,
    _$GreplaceDocumentData
  ];
  @override
  final String wireName = 'GreplaceDocumentData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GreplaceDocumentData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.replaceDocument;
    if (value != null) {
      result
        ..add('replaceDocument')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GreplaceDocumentData_replaceDocument)));
    }
    return result;
  }

  @override
  GreplaceDocumentData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GreplaceDocumentDataBuilder();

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
        case 'replaceDocument':
          result.replaceDocument.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GreplaceDocumentData_replaceDocument))!
              as GreplaceDocumentData_replaceDocument);
          break;
      }
    }

    return result.build();
  }
}

class _$GreplaceDocumentData_replaceDocumentSerializer
    implements StructuredSerializer<GreplaceDocumentData_replaceDocument> {
  @override
  final Iterable<Type> types = const [
    GreplaceDocumentData_replaceDocument,
    _$GreplaceDocumentData_replaceDocument
  ];
  @override
  final String wireName = 'GreplaceDocumentData_replaceDocument';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GreplaceDocumentData_replaceDocument object,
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
                const FullType(GreplaceDocumentData_replaceDocument_document)));
    }
    return result;
  }

  @override
  GreplaceDocumentData_replaceDocument deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GreplaceDocumentData_replaceDocumentBuilder();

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
                      GreplaceDocumentData_replaceDocument_document))!
              as GreplaceDocumentData_replaceDocument_document);
          break;
      }
    }

    return result.build();
  }
}

class _$GreplaceDocumentData_replaceDocument_documentSerializer
    implements
        StructuredSerializer<GreplaceDocumentData_replaceDocument_document> {
  @override
  final Iterable<Type> types = const [
    GreplaceDocumentData_replaceDocument_document,
    _$GreplaceDocumentData_replaceDocument_document
  ];
  @override
  final String wireName = 'GreplaceDocumentData_replaceDocument_document';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GreplaceDocumentData_replaceDocument_document object,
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
  GreplaceDocumentData_replaceDocument_document deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GreplaceDocumentData_replaceDocument_documentBuilder();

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
        case 'expiresAt':
          result.expiresAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'daysLeft':
          result.daysLeft = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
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

class _$GreplaceDocumentData extends GreplaceDocumentData {
  @override
  final String G__typename;
  @override
  final GreplaceDocumentData_replaceDocument? replaceDocument;

  factory _$GreplaceDocumentData(
          [void Function(GreplaceDocumentDataBuilder)? updates]) =>
      (new GreplaceDocumentDataBuilder()..update(updates))._build();

  _$GreplaceDocumentData._({required this.G__typename, this.replaceDocument})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GreplaceDocumentData', 'G__typename');
  }

  @override
  GreplaceDocumentData rebuild(
          void Function(GreplaceDocumentDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GreplaceDocumentDataBuilder toBuilder() =>
      new GreplaceDocumentDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GreplaceDocumentData &&
        G__typename == other.G__typename &&
        replaceDocument == other.replaceDocument;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, replaceDocument.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GreplaceDocumentData')
          ..add('G__typename', G__typename)
          ..add('replaceDocument', replaceDocument))
        .toString();
  }
}

class GreplaceDocumentDataBuilder
    implements Builder<GreplaceDocumentData, GreplaceDocumentDataBuilder> {
  _$GreplaceDocumentData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GreplaceDocumentData_replaceDocumentBuilder? _replaceDocument;
  GreplaceDocumentData_replaceDocumentBuilder get replaceDocument =>
      _$this._replaceDocument ??=
          new GreplaceDocumentData_replaceDocumentBuilder();
  set replaceDocument(
          GreplaceDocumentData_replaceDocumentBuilder? replaceDocument) =>
      _$this._replaceDocument = replaceDocument;

  GreplaceDocumentDataBuilder() {
    GreplaceDocumentData._initializeBuilder(this);
  }

  GreplaceDocumentDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _replaceDocument = $v.replaceDocument?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GreplaceDocumentData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GreplaceDocumentData;
  }

  @override
  void update(void Function(GreplaceDocumentDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GreplaceDocumentData build() => _build();

  _$GreplaceDocumentData _build() {
    _$GreplaceDocumentData _$result;
    try {
      _$result = _$v ??
          new _$GreplaceDocumentData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GreplaceDocumentData', 'G__typename'),
              replaceDocument: _replaceDocument?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'replaceDocument';
        _replaceDocument?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GreplaceDocumentData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GreplaceDocumentData_replaceDocument
    extends GreplaceDocumentData_replaceDocument {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final GreplaceDocumentData_replaceDocument_document? document;

  factory _$GreplaceDocumentData_replaceDocument(
          [void Function(GreplaceDocumentData_replaceDocumentBuilder)?
              updates]) =>
      (new GreplaceDocumentData_replaceDocumentBuilder()..update(updates))
          ._build();

  _$GreplaceDocumentData_replaceDocument._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.document})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GreplaceDocumentData_replaceDocument', 'G__typename');
  }

  @override
  GreplaceDocumentData_replaceDocument rebuild(
          void Function(GreplaceDocumentData_replaceDocumentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GreplaceDocumentData_replaceDocumentBuilder toBuilder() =>
      new GreplaceDocumentData_replaceDocumentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GreplaceDocumentData_replaceDocument &&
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
    return (newBuiltValueToStringHelper(r'GreplaceDocumentData_replaceDocument')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('document', document))
        .toString();
  }
}

class GreplaceDocumentData_replaceDocumentBuilder
    implements
        Builder<GreplaceDocumentData_replaceDocument,
            GreplaceDocumentData_replaceDocumentBuilder> {
  _$GreplaceDocumentData_replaceDocument? _$v;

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

  GreplaceDocumentData_replaceDocument_documentBuilder? _document;
  GreplaceDocumentData_replaceDocument_documentBuilder get document =>
      _$this._document ??=
          new GreplaceDocumentData_replaceDocument_documentBuilder();
  set document(
          GreplaceDocumentData_replaceDocument_documentBuilder? document) =>
      _$this._document = document;

  GreplaceDocumentData_replaceDocumentBuilder() {
    GreplaceDocumentData_replaceDocument._initializeBuilder(this);
  }

  GreplaceDocumentData_replaceDocumentBuilder get _$this {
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
  void replace(GreplaceDocumentData_replaceDocument other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GreplaceDocumentData_replaceDocument;
  }

  @override
  void update(
      void Function(GreplaceDocumentData_replaceDocumentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GreplaceDocumentData_replaceDocument build() => _build();

  _$GreplaceDocumentData_replaceDocument _build() {
    _$GreplaceDocumentData_replaceDocument _$result;
    try {
      _$result = _$v ??
          new _$GreplaceDocumentData_replaceDocument._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GreplaceDocumentData_replaceDocument', 'G__typename'),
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
            r'GreplaceDocumentData_replaceDocument',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GreplaceDocumentData_replaceDocument_document
    extends GreplaceDocumentData_replaceDocument_document {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? expiresAt;
  @override
  final int? daysLeft;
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

  factory _$GreplaceDocumentData_replaceDocument_document(
          [void Function(GreplaceDocumentData_replaceDocument_documentBuilder)?
              updates]) =>
      (new GreplaceDocumentData_replaceDocument_documentBuilder()
            ..update(updates))
          ._build();

  _$GreplaceDocumentData_replaceDocument_document._(
      {required this.G__typename,
      this.id,
      this.status,
      this.effectiveStatus,
      this.expiresAt,
      this.daysLeft,
      this.replacesDocumentId,
      this.documentNumber,
      this.birthDate,
      this.needsNumber,
      this.needsBirthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GreplaceDocumentData_replaceDocument_document', 'G__typename');
  }

  @override
  GreplaceDocumentData_replaceDocument_document rebuild(
          void Function(GreplaceDocumentData_replaceDocument_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GreplaceDocumentData_replaceDocument_documentBuilder toBuilder() =>
      new GreplaceDocumentData_replaceDocument_documentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GreplaceDocumentData_replaceDocument_document &&
        G__typename == other.G__typename &&
        id == other.id &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        expiresAt == other.expiresAt &&
        daysLeft == other.daysLeft &&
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
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, daysLeft.hashCode);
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
            r'GreplaceDocumentData_replaceDocument_document')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('expiresAt', expiresAt)
          ..add('daysLeft', daysLeft)
          ..add('replacesDocumentId', replacesDocumentId)
          ..add('documentNumber', documentNumber)
          ..add('birthDate', birthDate)
          ..add('needsNumber', needsNumber)
          ..add('needsBirthDate', needsBirthDate))
        .toString();
  }
}

class GreplaceDocumentData_replaceDocument_documentBuilder
    implements
        Builder<GreplaceDocumentData_replaceDocument_document,
            GreplaceDocumentData_replaceDocument_documentBuilder> {
  _$GreplaceDocumentData_replaceDocument_document? _$v;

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

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  int? _daysLeft;
  int? get daysLeft => _$this._daysLeft;
  set daysLeft(int? daysLeft) => _$this._daysLeft = daysLeft;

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

  GreplaceDocumentData_replaceDocument_documentBuilder() {
    GreplaceDocumentData_replaceDocument_document._initializeBuilder(this);
  }

  GreplaceDocumentData_replaceDocument_documentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _expiresAt = $v.expiresAt;
      _daysLeft = $v.daysLeft;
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
  void replace(GreplaceDocumentData_replaceDocument_document other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GreplaceDocumentData_replaceDocument_document;
  }

  @override
  void update(
      void Function(GreplaceDocumentData_replaceDocument_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GreplaceDocumentData_replaceDocument_document build() => _build();

  _$GreplaceDocumentData_replaceDocument_document _build() {
    final _$result = _$v ??
        new _$GreplaceDocumentData_replaceDocument_document._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GreplaceDocumentData_replaceDocument_document',
                'G__typename'),
            id: id,
            status: status,
            effectiveStatus: effectiveStatus,
            expiresAt: expiresAt,
            daysLeft: daysLeft,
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
