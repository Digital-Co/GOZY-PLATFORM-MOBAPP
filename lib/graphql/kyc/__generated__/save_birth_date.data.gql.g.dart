// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_birth_date.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveBirthDateData> _$gsaveBirthDateDataSerializer =
    new _$GsaveBirthDateDataSerializer();
Serializer<GsaveBirthDateData_saveBirthDate>
    _$gsaveBirthDateDataSaveBirthDateSerializer =
    new _$GsaveBirthDateData_saveBirthDateSerializer();
Serializer<GsaveBirthDateData_saveBirthDate_document>
    _$gsaveBirthDateDataSaveBirthDateDocumentSerializer =
    new _$GsaveBirthDateData_saveBirthDate_documentSerializer();

class _$GsaveBirthDateDataSerializer
    implements StructuredSerializer<GsaveBirthDateData> {
  @override
  final Iterable<Type> types = const [GsaveBirthDateData, _$GsaveBirthDateData];
  @override
  final String wireName = 'GsaveBirthDateData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveBirthDateData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.saveBirthDate;
    if (value != null) {
      result
        ..add('saveBirthDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GsaveBirthDateData_saveBirthDate)));
    }
    return result;
  }

  @override
  GsaveBirthDateData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveBirthDateDataBuilder();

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
        case 'saveBirthDate':
          result.saveBirthDate.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GsaveBirthDateData_saveBirthDate))!
              as GsaveBirthDateData_saveBirthDate);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveBirthDateData_saveBirthDateSerializer
    implements StructuredSerializer<GsaveBirthDateData_saveBirthDate> {
  @override
  final Iterable<Type> types = const [
    GsaveBirthDateData_saveBirthDate,
    _$GsaveBirthDateData_saveBirthDate
  ];
  @override
  final String wireName = 'GsaveBirthDateData_saveBirthDate';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveBirthDateData_saveBirthDate object,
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
                const FullType(GsaveBirthDateData_saveBirthDate_document)));
    }
    return result;
  }

  @override
  GsaveBirthDateData_saveBirthDate deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveBirthDateData_saveBirthDateBuilder();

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
                      GsaveBirthDateData_saveBirthDate_document))!
              as GsaveBirthDateData_saveBirthDate_document);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveBirthDateData_saveBirthDate_documentSerializer
    implements StructuredSerializer<GsaveBirthDateData_saveBirthDate_document> {
  @override
  final Iterable<Type> types = const [
    GsaveBirthDateData_saveBirthDate_document,
    _$GsaveBirthDateData_saveBirthDate_document
  ];
  @override
  final String wireName = 'GsaveBirthDateData_saveBirthDate_document';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveBirthDateData_saveBirthDate_document object,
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
    value = object.birthDate;
    if (value != null) {
      result
        ..add('birthDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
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
  GsaveBirthDateData_saveBirthDate_document deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveBirthDateData_saveBirthDate_documentBuilder();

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
        case 'birthDate':
          result.birthDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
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

class _$GsaveBirthDateData extends GsaveBirthDateData {
  @override
  final String G__typename;
  @override
  final GsaveBirthDateData_saveBirthDate? saveBirthDate;

  factory _$GsaveBirthDateData(
          [void Function(GsaveBirthDateDataBuilder)? updates]) =>
      (new GsaveBirthDateDataBuilder()..update(updates))._build();

  _$GsaveBirthDateData._({required this.G__typename, this.saveBirthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsaveBirthDateData', 'G__typename');
  }

  @override
  GsaveBirthDateData rebuild(
          void Function(GsaveBirthDateDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveBirthDateDataBuilder toBuilder() =>
      new GsaveBirthDateDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveBirthDateData &&
        G__typename == other.G__typename &&
        saveBirthDate == other.saveBirthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, saveBirthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveBirthDateData')
          ..add('G__typename', G__typename)
          ..add('saveBirthDate', saveBirthDate))
        .toString();
  }
}

class GsaveBirthDateDataBuilder
    implements Builder<GsaveBirthDateData, GsaveBirthDateDataBuilder> {
  _$GsaveBirthDateData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GsaveBirthDateData_saveBirthDateBuilder? _saveBirthDate;
  GsaveBirthDateData_saveBirthDateBuilder get saveBirthDate =>
      _$this._saveBirthDate ??= new GsaveBirthDateData_saveBirthDateBuilder();
  set saveBirthDate(GsaveBirthDateData_saveBirthDateBuilder? saveBirthDate) =>
      _$this._saveBirthDate = saveBirthDate;

  GsaveBirthDateDataBuilder() {
    GsaveBirthDateData._initializeBuilder(this);
  }

  GsaveBirthDateDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _saveBirthDate = $v.saveBirthDate?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveBirthDateData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveBirthDateData;
  }

  @override
  void update(void Function(GsaveBirthDateDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveBirthDateData build() => _build();

  _$GsaveBirthDateData _build() {
    _$GsaveBirthDateData _$result;
    try {
      _$result = _$v ??
          new _$GsaveBirthDateData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsaveBirthDateData', 'G__typename'),
              saveBirthDate: _saveBirthDate?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'saveBirthDate';
        _saveBirthDate?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsaveBirthDateData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveBirthDateData_saveBirthDate
    extends GsaveBirthDateData_saveBirthDate {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final GsaveBirthDateData_saveBirthDate_document? document;

  factory _$GsaveBirthDateData_saveBirthDate(
          [void Function(GsaveBirthDateData_saveBirthDateBuilder)? updates]) =>
      (new GsaveBirthDateData_saveBirthDateBuilder()..update(updates))._build();

  _$GsaveBirthDateData_saveBirthDate._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.document})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsaveBirthDateData_saveBirthDate', 'G__typename');
  }

  @override
  GsaveBirthDateData_saveBirthDate rebuild(
          void Function(GsaveBirthDateData_saveBirthDateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveBirthDateData_saveBirthDateBuilder toBuilder() =>
      new GsaveBirthDateData_saveBirthDateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveBirthDateData_saveBirthDate &&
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
    return (newBuiltValueToStringHelper(r'GsaveBirthDateData_saveBirthDate')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('document', document))
        .toString();
  }
}

class GsaveBirthDateData_saveBirthDateBuilder
    implements
        Builder<GsaveBirthDateData_saveBirthDate,
            GsaveBirthDateData_saveBirthDateBuilder> {
  _$GsaveBirthDateData_saveBirthDate? _$v;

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

  GsaveBirthDateData_saveBirthDate_documentBuilder? _document;
  GsaveBirthDateData_saveBirthDate_documentBuilder get document =>
      _$this._document ??=
          new GsaveBirthDateData_saveBirthDate_documentBuilder();
  set document(GsaveBirthDateData_saveBirthDate_documentBuilder? document) =>
      _$this._document = document;

  GsaveBirthDateData_saveBirthDateBuilder() {
    GsaveBirthDateData_saveBirthDate._initializeBuilder(this);
  }

  GsaveBirthDateData_saveBirthDateBuilder get _$this {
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
  void replace(GsaveBirthDateData_saveBirthDate other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveBirthDateData_saveBirthDate;
  }

  @override
  void update(void Function(GsaveBirthDateData_saveBirthDateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveBirthDateData_saveBirthDate build() => _build();

  _$GsaveBirthDateData_saveBirthDate _build() {
    _$GsaveBirthDateData_saveBirthDate _$result;
    try {
      _$result = _$v ??
          new _$GsaveBirthDateData_saveBirthDate._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GsaveBirthDateData_saveBirthDate', 'G__typename'),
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
            r'GsaveBirthDateData_saveBirthDate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveBirthDateData_saveBirthDate_document
    extends GsaveBirthDateData_saveBirthDate_document {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final String? status;
  @override
  final String? effectiveStatus;
  @override
  final String? birthDate;
  @override
  final bool? needsBirthDate;

  factory _$GsaveBirthDateData_saveBirthDate_document(
          [void Function(GsaveBirthDateData_saveBirthDate_documentBuilder)?
              updates]) =>
      (new GsaveBirthDateData_saveBirthDate_documentBuilder()..update(updates))
          ._build();

  _$GsaveBirthDateData_saveBirthDate_document._(
      {required this.G__typename,
      this.id,
      this.status,
      this.effectiveStatus,
      this.birthDate,
      this.needsBirthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GsaveBirthDateData_saveBirthDate_document', 'G__typename');
  }

  @override
  GsaveBirthDateData_saveBirthDate_document rebuild(
          void Function(GsaveBirthDateData_saveBirthDate_documentBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveBirthDateData_saveBirthDate_documentBuilder toBuilder() =>
      new GsaveBirthDateData_saveBirthDate_documentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveBirthDateData_saveBirthDate_document &&
        G__typename == other.G__typename &&
        id == other.id &&
        status == other.status &&
        effectiveStatus == other.effectiveStatus &&
        birthDate == other.birthDate &&
        needsBirthDate == other.needsBirthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, effectiveStatus.hashCode);
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jc(_$hash, needsBirthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GsaveBirthDateData_saveBirthDate_document')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('status', status)
          ..add('effectiveStatus', effectiveStatus)
          ..add('birthDate', birthDate)
          ..add('needsBirthDate', needsBirthDate))
        .toString();
  }
}

class GsaveBirthDateData_saveBirthDate_documentBuilder
    implements
        Builder<GsaveBirthDateData_saveBirthDate_document,
            GsaveBirthDateData_saveBirthDate_documentBuilder> {
  _$GsaveBirthDateData_saveBirthDate_document? _$v;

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

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  bool? _needsBirthDate;
  bool? get needsBirthDate => _$this._needsBirthDate;
  set needsBirthDate(bool? needsBirthDate) =>
      _$this._needsBirthDate = needsBirthDate;

  GsaveBirthDateData_saveBirthDate_documentBuilder() {
    GsaveBirthDateData_saveBirthDate_document._initializeBuilder(this);
  }

  GsaveBirthDateData_saveBirthDate_documentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _status = $v.status;
      _effectiveStatus = $v.effectiveStatus;
      _birthDate = $v.birthDate;
      _needsBirthDate = $v.needsBirthDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveBirthDateData_saveBirthDate_document other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveBirthDateData_saveBirthDate_document;
  }

  @override
  void update(
      void Function(GsaveBirthDateData_saveBirthDate_documentBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveBirthDateData_saveBirthDate_document build() => _build();

  _$GsaveBirthDateData_saveBirthDate_document _build() {
    final _$result = _$v ??
        new _$GsaveBirthDateData_saveBirthDate_document._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GsaveBirthDateData_saveBirthDate_document', 'G__typename'),
            id: id,
            status: status,
            effectiveStatus: effectiveStatus,
            birthDate: birthDate,
            needsBirthDate: needsBirthDate);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
