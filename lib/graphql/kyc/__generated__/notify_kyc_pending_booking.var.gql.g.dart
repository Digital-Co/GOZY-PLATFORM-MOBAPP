// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_kyc_pending_booking.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GnotifyKycPendingBookingVars>
    _$gnotifyKycPendingBookingVarsSerializer =
    new _$GnotifyKycPendingBookingVarsSerializer();

class _$GnotifyKycPendingBookingVarsSerializer
    implements StructuredSerializer<GnotifyKycPendingBookingVars> {
  @override
  final Iterable<Type> types = const [
    GnotifyKycPendingBookingVars,
    _$GnotifyKycPendingBookingVars
  ];
  @override
  final String wireName = 'GnotifyKycPendingBookingVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GnotifyKycPendingBookingVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'listId',
      serializers.serialize(object.listId, specifiedType: const FullType(int)),
    ];
    Object? value;
    value = object.startDate;
    if (value != null) {
      result
        ..add('startDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.endDate;
    if (value != null) {
      result
        ..add('endDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.returnPath;
    if (value != null) {
      result
        ..add('returnPath')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GnotifyKycPendingBookingVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GnotifyKycPendingBookingVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'listId':
          result.listId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'startDate':
          result.startDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'endDate':
          result.endDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'returnPath':
          result.returnPath = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GnotifyKycPendingBookingVars extends GnotifyKycPendingBookingVars {
  @override
  final int listId;
  @override
  final String? startDate;
  @override
  final String? endDate;
  @override
  final String? returnPath;

  factory _$GnotifyKycPendingBookingVars(
          [void Function(GnotifyKycPendingBookingVarsBuilder)? updates]) =>
      (new GnotifyKycPendingBookingVarsBuilder()..update(updates))._build();

  _$GnotifyKycPendingBookingVars._(
      {required this.listId, this.startDate, this.endDate, this.returnPath})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        listId, r'GnotifyKycPendingBookingVars', 'listId');
  }

  @override
  GnotifyKycPendingBookingVars rebuild(
          void Function(GnotifyKycPendingBookingVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GnotifyKycPendingBookingVarsBuilder toBuilder() =>
      new GnotifyKycPendingBookingVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GnotifyKycPendingBookingVars &&
        listId == other.listId &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        returnPath == other.returnPath;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, listId.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, returnPath.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GnotifyKycPendingBookingVars')
          ..add('listId', listId)
          ..add('startDate', startDate)
          ..add('endDate', endDate)
          ..add('returnPath', returnPath))
        .toString();
  }
}

class GnotifyKycPendingBookingVarsBuilder
    implements
        Builder<GnotifyKycPendingBookingVars,
            GnotifyKycPendingBookingVarsBuilder> {
  _$GnotifyKycPendingBookingVars? _$v;

  int? _listId;
  int? get listId => _$this._listId;
  set listId(int? listId) => _$this._listId = listId;

  String? _startDate;
  String? get startDate => _$this._startDate;
  set startDate(String? startDate) => _$this._startDate = startDate;

  String? _endDate;
  String? get endDate => _$this._endDate;
  set endDate(String? endDate) => _$this._endDate = endDate;

  String? _returnPath;
  String? get returnPath => _$this._returnPath;
  set returnPath(String? returnPath) => _$this._returnPath = returnPath;

  GnotifyKycPendingBookingVarsBuilder();

  GnotifyKycPendingBookingVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _listId = $v.listId;
      _startDate = $v.startDate;
      _endDate = $v.endDate;
      _returnPath = $v.returnPath;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GnotifyKycPendingBookingVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GnotifyKycPendingBookingVars;
  }

  @override
  void update(void Function(GnotifyKycPendingBookingVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GnotifyKycPendingBookingVars build() => _build();

  _$GnotifyKycPendingBookingVars _build() {
    final _$result = _$v ??
        new _$GnotifyKycPendingBookingVars._(
            listId: BuiltValueNullFieldError.checkNotNull(
                listId, r'GnotifyKycPendingBookingVars', 'listId'),
            startDate: startDate,
            endDate: endDate,
            returnPath: returnPath);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
