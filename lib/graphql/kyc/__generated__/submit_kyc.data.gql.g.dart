// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_kyc.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsubmitKycData> _$gsubmitKycDataSerializer =
    new _$GsubmitKycDataSerializer();
Serializer<GsubmitKycData_submitKyc> _$gsubmitKycDataSubmitKycSerializer =
    new _$GsubmitKycData_submitKycSerializer();
Serializer<GsubmitKycData_submitKyc_state>
    _$gsubmitKycDataSubmitKycStateSerializer =
    new _$GsubmitKycData_submitKyc_stateSerializer();

class _$GsubmitKycDataSerializer
    implements StructuredSerializer<GsubmitKycData> {
  @override
  final Iterable<Type> types = const [GsubmitKycData, _$GsubmitKycData];
  @override
  final String wireName = 'GsubmitKycData';

  @override
  Iterable<Object?> serialize(Serializers serializers, GsubmitKycData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.submitKyc;
    if (value != null) {
      result
        ..add('submitKyc')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GsubmitKycData_submitKyc)));
    }
    return result;
  }

  @override
  GsubmitKycData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitKycDataBuilder();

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
        case 'submitKyc':
          result.submitKyc.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GsubmitKycData_submitKyc))!
              as GsubmitKycData_submitKyc);
          break;
      }
    }

    return result.build();
  }
}

class _$GsubmitKycData_submitKycSerializer
    implements StructuredSerializer<GsubmitKycData_submitKyc> {
  @override
  final Iterable<Type> types = const [
    GsubmitKycData_submitKyc,
    _$GsubmitKycData_submitKyc
  ];
  @override
  final String wireName = 'GsubmitKycData_submitKyc';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsubmitKycData_submitKyc object,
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
    value = object.state;
    if (value != null) {
      result
        ..add('state')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GsubmitKycData_submitKyc_state)));
    }
    return result;
  }

  @override
  GsubmitKycData_submitKyc deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitKycData_submitKycBuilder();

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
        case 'state':
          result.state.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GsubmitKycData_submitKyc_state))!
              as GsubmitKycData_submitKyc_state);
          break;
      }
    }

    return result.build();
  }
}

class _$GsubmitKycData_submitKyc_stateSerializer
    implements StructuredSerializer<GsubmitKycData_submitKyc_state> {
  @override
  final Iterable<Type> types = const [
    GsubmitKycData_submitKyc_state,
    _$GsubmitKycData_submitKyc_state
  ];
  @override
  final String wireName = 'GsubmitKycData_submitKyc_state';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsubmitKycData_submitKyc_state object,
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
  GsubmitKycData_submitKyc_state deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitKycData_submitKyc_stateBuilder();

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

class _$GsubmitKycData extends GsubmitKycData {
  @override
  final String G__typename;
  @override
  final GsubmitKycData_submitKyc? submitKyc;

  factory _$GsubmitKycData([void Function(GsubmitKycDataBuilder)? updates]) =>
      (new GsubmitKycDataBuilder()..update(updates))._build();

  _$GsubmitKycData._({required this.G__typename, this.submitKyc}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsubmitKycData', 'G__typename');
  }

  @override
  GsubmitKycData rebuild(void Function(GsubmitKycDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitKycDataBuilder toBuilder() =>
      new GsubmitKycDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitKycData &&
        G__typename == other.G__typename &&
        submitKyc == other.submitKyc;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, submitKyc.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsubmitKycData')
          ..add('G__typename', G__typename)
          ..add('submitKyc', submitKyc))
        .toString();
  }
}

class GsubmitKycDataBuilder
    implements Builder<GsubmitKycData, GsubmitKycDataBuilder> {
  _$GsubmitKycData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GsubmitKycData_submitKycBuilder? _submitKyc;
  GsubmitKycData_submitKycBuilder get submitKyc =>
      _$this._submitKyc ??= new GsubmitKycData_submitKycBuilder();
  set submitKyc(GsubmitKycData_submitKycBuilder? submitKyc) =>
      _$this._submitKyc = submitKyc;

  GsubmitKycDataBuilder() {
    GsubmitKycData._initializeBuilder(this);
  }

  GsubmitKycDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _submitKyc = $v.submitKyc?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitKycData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitKycData;
  }

  @override
  void update(void Function(GsubmitKycDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitKycData build() => _build();

  _$GsubmitKycData _build() {
    _$GsubmitKycData _$result;
    try {
      _$result = _$v ??
          new _$GsubmitKycData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsubmitKycData', 'G__typename'),
              submitKyc: _submitKyc?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submitKyc';
        _submitKyc?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsubmitKycData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsubmitKycData_submitKyc extends GsubmitKycData_submitKyc {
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
  final GsubmitKycData_submitKyc_state? state;

  factory _$GsubmitKycData_submitKyc(
          [void Function(GsubmitKycData_submitKycBuilder)? updates]) =>
      (new GsubmitKycData_submitKycBuilder()..update(updates))._build();

  _$GsubmitKycData_submitKyc._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.audience,
      this.state})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsubmitKycData_submitKyc', 'G__typename');
  }

  @override
  GsubmitKycData_submitKyc rebuild(
          void Function(GsubmitKycData_submitKycBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitKycData_submitKycBuilder toBuilder() =>
      new GsubmitKycData_submitKycBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitKycData_submitKyc &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage &&
        audience == other.audience &&
        state == other.state;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, audience.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsubmitKycData_submitKyc')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('audience', audience)
          ..add('state', state))
        .toString();
  }
}

class GsubmitKycData_submitKycBuilder
    implements
        Builder<GsubmitKycData_submitKyc, GsubmitKycData_submitKycBuilder> {
  _$GsubmitKycData_submitKyc? _$v;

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

  GsubmitKycData_submitKyc_stateBuilder? _state;
  GsubmitKycData_submitKyc_stateBuilder get state =>
      _$this._state ??= new GsubmitKycData_submitKyc_stateBuilder();
  set state(GsubmitKycData_submitKyc_stateBuilder? state) =>
      _$this._state = state;

  GsubmitKycData_submitKycBuilder() {
    GsubmitKycData_submitKyc._initializeBuilder(this);
  }

  GsubmitKycData_submitKycBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorCode = $v.errorCode;
      _errorMessage = $v.errorMessage;
      _audience = $v.audience;
      _state = $v.state?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitKycData_submitKyc other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitKycData_submitKyc;
  }

  @override
  void update(void Function(GsubmitKycData_submitKycBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitKycData_submitKyc build() => _build();

  _$GsubmitKycData_submitKyc _build() {
    _$GsubmitKycData_submitKyc _$result;
    try {
      _$result = _$v ??
          new _$GsubmitKycData_submitKyc._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsubmitKycData_submitKyc', 'G__typename'),
              status: status,
              errorCode: errorCode,
              errorMessage: errorMessage,
              audience: audience,
              state: _state?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'state';
        _state?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsubmitKycData_submitKyc', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsubmitKycData_submitKyc_state extends GsubmitKycData_submitKyc_state {
  @override
  final String G__typename;
  @override
  final String? state;
  @override
  final BuiltList<String?>? missingTypeCodes;

  factory _$GsubmitKycData_submitKyc_state(
          [void Function(GsubmitKycData_submitKyc_stateBuilder)? updates]) =>
      (new GsubmitKycData_submitKyc_stateBuilder()..update(updates))._build();

  _$GsubmitKycData_submitKyc_state._(
      {required this.G__typename, this.state, this.missingTypeCodes})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsubmitKycData_submitKyc_state', 'G__typename');
  }

  @override
  GsubmitKycData_submitKyc_state rebuild(
          void Function(GsubmitKycData_submitKyc_stateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitKycData_submitKyc_stateBuilder toBuilder() =>
      new GsubmitKycData_submitKyc_stateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitKycData_submitKyc_state &&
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
    return (newBuiltValueToStringHelper(r'GsubmitKycData_submitKyc_state')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingTypeCodes', missingTypeCodes))
        .toString();
  }
}

class GsubmitKycData_submitKyc_stateBuilder
    implements
        Builder<GsubmitKycData_submitKyc_state,
            GsubmitKycData_submitKyc_stateBuilder> {
  _$GsubmitKycData_submitKyc_state? _$v;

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

  GsubmitKycData_submitKyc_stateBuilder() {
    GsubmitKycData_submitKyc_state._initializeBuilder(this);
  }

  GsubmitKycData_submitKyc_stateBuilder get _$this {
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
  void replace(GsubmitKycData_submitKyc_state other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitKycData_submitKyc_state;
  }

  @override
  void update(void Function(GsubmitKycData_submitKyc_stateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitKycData_submitKyc_state build() => _build();

  _$GsubmitKycData_submitKyc_state _build() {
    _$GsubmitKycData_submitKyc_state _$result;
    try {
      _$result = _$v ??
          new _$GsubmitKycData_submitKyc_state._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GsubmitKycData_submitKyc_state', 'G__typename'),
              state: state,
              missingTypeCodes: _missingTypeCodes?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingTypeCodes';
        _missingTypeCodes?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsubmitKycData_submitKyc_state', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
