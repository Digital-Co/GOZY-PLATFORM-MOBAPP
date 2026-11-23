// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_license_number.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveLicenseNumberData> _$gsaveLicenseNumberDataSerializer =
    new _$GsaveLicenseNumberDataSerializer();
Serializer<GsaveLicenseNumberData_saveLicenseNumber>
    _$gsaveLicenseNumberDataSaveLicenseNumberSerializer =
    new _$GsaveLicenseNumberData_saveLicenseNumberSerializer();
Serializer<GsaveLicenseNumberData_saveLicenseNumber_document>
    _$gsaveLicenseNumberDataSaveLicenseNumberDocumentSerializer =
    new _$GsaveLicenseNumberData_saveLicenseNumber_documentSerializer();

class _$GsaveLicenseNumberDataSerializer
    implements StructuredSerializer<GsaveLicenseNumberData> {
  @override
  final Iterable<Type> types = const [
    GsaveLicenseNumberData,
    _$GsaveLicenseNumberData
  ];
  @override
  final String wireName = 'GsaveLicenseNumberData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveLicenseNumberData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.saveLicenseNumber;
    if (value != null) {
      result
        ..add('saveLicenseNumber')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GsaveLicenseNumberData_saveLicenseNumber)));
    }
    return result;
  }

  @override
  GsaveLicenseNumberData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveLicenseNumberDataBuilder();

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
        case 'saveLicenseNumber':
          result.saveLicenseNumber.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GsaveLicenseNumberData_saveLicenseNumber))!
              as GsaveLicenseNumberData_saveLicenseNumber);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveLicenseNumberData_saveLicenseNumberSerializer
    implements StructuredSerializer<GsaveLicenseNumberData_saveLicenseNumber> {
  @override
  final Iterable<Type> types = const [
    GsaveLicenseNumberData_saveLicenseNumber,
    _$GsaveLicenseNumberData_saveLicenseNumber
  ];
  @override
  final String wireName = 'GsaveLicenseNumberData_saveLicenseNumber';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveLicenseNumberData_saveLicenseNumber object,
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
            specifiedType: const FullType(
                GsaveLicenseNumberData_saveLicenseNumber_document)));
    }
    return result;
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveLicenseNumberData_saveLicenseNumberBuilder();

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
                      GsaveLicenseNumberData_saveLicenseNumber_document))!
              as GsaveLicenseNumberData_saveLicenseNumber_document);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveLicenseNumberData_saveLicenseNumber_documentSerializer
    implements
        StructuredSerializer<
            GsaveLicenseNumberData_saveLicenseNumber_document> {
  @override
  final Iterable<Type> types = const [
    GsaveLicenseNumberData_saveLicenseNumber_document,
    _$GsaveLicenseNumberData_saveLicenseNumber_document
  ];
  @override
  final String wireName = 'GsaveLicenseNumberData_saveLicenseNumber_document';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GsaveLicenseNumberData_saveLicenseNumber_document object,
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
    value = object.documentNumber;
    if (value != null) {
      result
        ..add('documentNumber')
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
    return result;
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber_document deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GsaveLicenseNumberData_saveLicenseNumber_documentBuilder();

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
        case 'documentNumber':
          result.documentNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'needsNumber':
          result.needsNumber = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveLicenseNumberData extends GsaveLicenseNumberData {
  @override
  final String G__typename;
  @override
  final GsaveLicenseNumberData_saveLicenseNumber? saveLicenseNumber;

  factory _$GsaveLicenseNumberData(
          [void Function(GsaveLicenseNumberDataBuilder)? updates]) =>
      (new GsaveLicenseNumberDataBuilder()..update(updates))._build();

  _$GsaveLicenseNumberData._(
      {required this.G__typename, this.saveLicenseNumber})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsaveLicenseNumberData', 'G__typename');
  }

  @override
  GsaveLicenseNumberData rebuild(
          void Function(GsaveLicenseNumberDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveLicenseNumberDataBuilder toBuilder() =>
      new GsaveLicenseNumberDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveLicenseNumberData &&
        G__typename == other.G__typename &&
        saveLicenseNumber == other.saveLicenseNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, saveLicenseNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveLicenseNumberData')
          ..add('G__typename', G__typename)
          ..add('saveLicenseNumber', saveLicenseNumber))
        .toString();
  }
}

class GsaveLicenseNumberDataBuilder
    implements Builder<GsaveLicenseNumberData, GsaveLicenseNumberDataBuilder> {
  _$GsaveLicenseNumberData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GsaveLicenseNumberData_saveLicenseNumberBuilder? _saveLicenseNumber;
  GsaveLicenseNumberData_saveLicenseNumberBuilder get saveLicenseNumber =>
      _$this._saveLicenseNumber ??=
          new GsaveLicenseNumberData_saveLicenseNumberBuilder();
  set saveLicenseNumber(
          GsaveLicenseNumberData_saveLicenseNumberBuilder? saveLicenseNumber) =>
      _$this._saveLicenseNumber = saveLicenseNumber;

  GsaveLicenseNumberDataBuilder() {
    GsaveLicenseNumberData._initializeBuilder(this);
  }

  GsaveLicenseNumberDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _saveLicenseNumber = $v.saveLicenseNumber?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveLicenseNumberData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveLicenseNumberData;
  }

  @override
  void update(void Function(GsaveLicenseNumberDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveLicenseNumberData build() => _build();

  _$GsaveLicenseNumberData _build() {
    _$GsaveLicenseNumberData _$result;
    try {
      _$result = _$v ??
          new _$GsaveLicenseNumberData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsaveLicenseNumberData', 'G__typename'),
              saveLicenseNumber: _saveLicenseNumber?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'saveLicenseNumber';
        _saveLicenseNumber?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsaveLicenseNumberData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveLicenseNumberData_saveLicenseNumber
    extends GsaveLicenseNumberData_saveLicenseNumber {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final GsaveLicenseNumberData_saveLicenseNumber_document? document;

  factory _$GsaveLicenseNumberData_saveLicenseNumber(
          [void Function(GsaveLicenseNumberData_saveLicenseNumberBuilder)?
              updates]) =>
      (new GsaveLicenseNumberData_saveLicenseNumberBuilder()..update(updates))
          ._build();

  _$GsaveLicenseNumberData_saveLicenseNumber._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.document})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GsaveLicenseNumberData_saveLicenseNumber', 'G__typename');
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber rebuild(
          void Function(GsaveLicenseNumberData_saveLicenseNumberBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveLicenseNumberData_saveLicenseNumberBuilder toBuilder() =>
      new GsaveLicenseNumberData_saveLicenseNumberBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveLicenseNumberData_saveLicenseNumber &&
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
    return (newBuiltValueToStringHelper(
            r'GsaveLicenseNumberData_saveLicenseNumber')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('document', document))
        .toString();
  }
}

class GsaveLicenseNumberData_saveLicenseNumberBuilder
    implements
        Builder<GsaveLicenseNumberData_saveLicenseNumber,
            GsaveLicenseNumberData_saveLicenseNumberBuilder> {
  _$GsaveLicenseNumberData_saveLicenseNumber? _$v;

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

  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder? _document;
  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder get document =>
      _$this._document ??=
          new GsaveLicenseNumberData_saveLicenseNumber_documentBuilder();
  set document(
          GsaveLicenseNumberData_saveLicenseNumber_documentBuilder? document) =>
      _$this._document = document;

  GsaveLicenseNumberData_saveLicenseNumberBuilder() {
    GsaveLicenseNumberData_saveLicenseNumber._initializeBuilder(this);
  }

  GsaveLicenseNumberData_saveLicenseNumberBuilder get _$this {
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
  void replace(GsaveLicenseNumberData_saveLicenseNumber other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveLicenseNumberData_saveLicenseNumber;
  }

  @override
  void update(
      void Function(GsaveLicenseNumberData_saveLicenseNumberBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber build() => _build();

  _$GsaveLicenseNumberData_saveLicenseNumber _build() {
    _$GsaveLicenseNumberData_saveLicenseNumber _$result;
    try {
      _$result = _$v ??
          new _$GsaveLicenseNumberData_saveLicenseNumber._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GsaveLicenseNumberData_saveLicenseNumber', 'G__typename'),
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
            r'GsaveLicenseNumberData_saveLicenseNumber',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveLicenseNumberData_saveLicenseNumber_document
    extends GsaveLicenseNumberData_saveLicenseNumber_document {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? documentNumber;
  @override
  final bool? needsNumber;

  factory _$GsaveLicenseNumberData_saveLicenseNumber_document(
          [void Function(
                  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder)?
              updates]) =>
      (new GsaveLicenseNumberData_saveLicenseNumber_documentBuilder()
            ..update(updates))
          ._build();

  _$GsaveLicenseNumberData_saveLicenseNumber_document._(
      {required this.G__typename,
      this.id,
      this.status,
      this.effectiveStatus,
      this.documentNumber,
      this.needsNumber})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GsaveLicenseNumberData_saveLicenseNumber_document', 'G__typename');
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber_document rebuild(
          void Function(
                  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder toBuilder() =>
      new GsaveLicenseNumberData_saveLicenseNumber_documentBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveLicenseNumberData_saveLicenseNumber_document &&
        G__typename == other.G__typename &&
        id == other.id &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        documentNumber == other.documentNumber &&
        needsNumber == other.needsNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, documentNumber.hashCode);
    _$hash = $jc(_$hash, needsNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GsaveLicenseNumberData_saveLicenseNumber_document')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('documentNumber', documentNumber)
          ..add('needsNumber', needsNumber))
        .toString();
  }
}

class GsaveLicenseNumberData_saveLicenseNumber_documentBuilder
    implements
        Builder<GsaveLicenseNumberData_saveLicenseNumber_document,
            GsaveLicenseNumberData_saveLicenseNumber_documentBuilder> {
  _$GsaveLicenseNumberData_saveLicenseNumber_document? _$v;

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

  String? _documentNumber;
  String? get documentNumber => _$this._documentNumber;
  set documentNumber(String? documentNumber) =>
      _$this._documentNumber = documentNumber;

  bool? _needsNumber;
  bool? get needsNumber => _$this._needsNumber;
  set needsNumber(bool? needsNumber) => _$this._needsNumber = needsNumber;

  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder() {
    GsaveLicenseNumberData_saveLicenseNumber_document._initializeBuilder(this);
  }

  GsaveLicenseNumberData_saveLicenseNumber_documentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _documentNumber = $v.documentNumber;
      _needsNumber = $v.needsNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveLicenseNumberData_saveLicenseNumber_document other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveLicenseNumberData_saveLicenseNumber_document;
  }

  @override
  void update(
      void Function(GsaveLicenseNumberData_saveLicenseNumber_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveLicenseNumberData_saveLicenseNumber_document build() => _build();

  _$GsaveLicenseNumberData_saveLicenseNumber_document _build() {
    final _$result = _$v ??
        new _$GsaveLicenseNumberData_saveLicenseNumber_document._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GsaveLicenseNumberData_saveLicenseNumber_document',
                'G__typename'),
            id: id,
            status: status,
            effectiveStatus: effectiveStatus,
            documentNumber: documentNumber,
            needsNumber: needsNumber);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
