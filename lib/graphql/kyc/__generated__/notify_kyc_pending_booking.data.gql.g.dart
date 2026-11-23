// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_kyc_pending_booking.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GnotifyKycPendingBookingData>
    _$gnotifyKycPendingBookingDataSerializer =
    new _$GnotifyKycPendingBookingDataSerializer();
Serializer<GnotifyKycPendingBookingData_notifyKycPendingBooking>
    _$gnotifyKycPendingBookingDataNotifyKycPendingBookingSerializer =
    new _$GnotifyKycPendingBookingData_notifyKycPendingBookingSerializer();

class _$GnotifyKycPendingBookingDataSerializer
    implements StructuredSerializer<GnotifyKycPendingBookingData> {
  @override
  final Iterable<Type> types = const [
    GnotifyKycPendingBookingData,
    _$GnotifyKycPendingBookingData
  ];
  @override
  final String wireName = 'GnotifyKycPendingBookingData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GnotifyKycPendingBookingData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.notifyKycPendingBooking;
    if (value != null) {
      result
        ..add('notifyKycPendingBooking')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GnotifyKycPendingBookingData_notifyKycPendingBooking)));
    }
    return result;
  }

  @override
  GnotifyKycPendingBookingData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GnotifyKycPendingBookingDataBuilder();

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
        case 'notifyKycPendingBooking':
          result.notifyKycPendingBooking.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GnotifyKycPendingBookingData_notifyKycPendingBooking))!
              as GnotifyKycPendingBookingData_notifyKycPendingBooking);
          break;
      }
    }

    return result.build();
  }
}

class _$GnotifyKycPendingBookingData_notifyKycPendingBookingSerializer
    implements
        StructuredSerializer<
            GnotifyKycPendingBookingData_notifyKycPendingBooking> {
  @override
  final Iterable<Type> types = const [
    GnotifyKycPendingBookingData_notifyKycPendingBooking,
    _$GnotifyKycPendingBookingData_notifyKycPendingBooking
  ];
  @override
  final String wireName =
      'GnotifyKycPendingBookingData_notifyKycPendingBooking';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GnotifyKycPendingBookingData_notifyKycPendingBooking object,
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
    return result;
  }

  @override
  GnotifyKycPendingBookingData_notifyKycPendingBooking deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder();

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
      }
    }

    return result.build();
  }
}

class _$GnotifyKycPendingBookingData extends GnotifyKycPendingBookingData {
  @override
  final String G__typename;
  @override
  final GnotifyKycPendingBookingData_notifyKycPendingBooking?
      notifyKycPendingBooking;

  factory _$GnotifyKycPendingBookingData(
          [void Function(GnotifyKycPendingBookingDataBuilder)? updates]) =>
      (new GnotifyKycPendingBookingDataBuilder()..update(updates))._build();

  _$GnotifyKycPendingBookingData._(
      {required this.G__typename, this.notifyKycPendingBooking})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GnotifyKycPendingBookingData', 'G__typename');
  }

  @override
  GnotifyKycPendingBookingData rebuild(
          void Function(GnotifyKycPendingBookingDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GnotifyKycPendingBookingDataBuilder toBuilder() =>
      new GnotifyKycPendingBookingDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GnotifyKycPendingBookingData &&
        G__typename == other.G__typename &&
        notifyKycPendingBooking == other.notifyKycPendingBooking;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, notifyKycPendingBooking.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GnotifyKycPendingBookingData')
          ..add('G__typename', G__typename)
          ..add('notifyKycPendingBooking', notifyKycPendingBooking))
        .toString();
  }
}

class GnotifyKycPendingBookingDataBuilder
    implements
        Builder<GnotifyKycPendingBookingData,
            GnotifyKycPendingBookingDataBuilder> {
  _$GnotifyKycPendingBookingData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder?
      _notifyKycPendingBooking;
  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder
      get notifyKycPendingBooking => _$this._notifyKycPendingBooking ??=
          new GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder();
  set notifyKycPendingBooking(
          GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder?
              notifyKycPendingBooking) =>
      _$this._notifyKycPendingBooking = notifyKycPendingBooking;

  GnotifyKycPendingBookingDataBuilder() {
    GnotifyKycPendingBookingData._initializeBuilder(this);
  }

  GnotifyKycPendingBookingDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _notifyKycPendingBooking = $v.notifyKycPendingBooking?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GnotifyKycPendingBookingData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GnotifyKycPendingBookingData;
  }

  @override
  void update(void Function(GnotifyKycPendingBookingDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GnotifyKycPendingBookingData build() => _build();

  _$GnotifyKycPendingBookingData _build() {
    _$GnotifyKycPendingBookingData _$result;
    try {
      _$result = _$v ??
          new _$GnotifyKycPendingBookingData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GnotifyKycPendingBookingData', 'G__typename'),
              notifyKycPendingBooking: _notifyKycPendingBooking?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'notifyKycPendingBooking';
        _notifyKycPendingBooking?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GnotifyKycPendingBookingData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GnotifyKycPendingBookingData_notifyKycPendingBooking
    extends GnotifyKycPendingBookingData_notifyKycPendingBooking {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;

  factory _$GnotifyKycPendingBookingData_notifyKycPendingBooking(
          [void Function(
                  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder)?
              updates]) =>
      (new GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder()
            ..update(updates))
          ._build();

  _$GnotifyKycPendingBookingData_notifyKycPendingBooking._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GnotifyKycPendingBookingData_notifyKycPendingBooking', 'G__typename');
  }

  @override
  GnotifyKycPendingBookingData_notifyKycPendingBooking rebuild(
          void Function(
                  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder toBuilder() =>
      new GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GnotifyKycPendingBookingData_notifyKycPendingBooking &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GnotifyKycPendingBookingData_notifyKycPendingBooking')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage))
        .toString();
  }
}

class GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder
    implements
        Builder<GnotifyKycPendingBookingData_notifyKycPendingBooking,
            GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder> {
  _$GnotifyKycPendingBookingData_notifyKycPendingBooking? _$v;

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

  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder() {
    GnotifyKycPendingBookingData_notifyKycPendingBooking._initializeBuilder(
        this);
  }

  GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorCode = $v.errorCode;
      _errorMessage = $v.errorMessage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GnotifyKycPendingBookingData_notifyKycPendingBooking other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GnotifyKycPendingBookingData_notifyKycPendingBooking;
  }

  @override
  void update(
      void Function(
              GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GnotifyKycPendingBookingData_notifyKycPendingBooking build() => _build();

  _$GnotifyKycPendingBookingData_notifyKycPendingBooking _build() {
    final _$result = _$v ??
        new _$GnotifyKycPendingBookingData_notifyKycPendingBooking._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GnotifyKycPendingBookingData_notifyKycPendingBooking',
                'G__typename'),
            status: status,
            errorCode: errorCode,
            errorMessage: errorMessage);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
