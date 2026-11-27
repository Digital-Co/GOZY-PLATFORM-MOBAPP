// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_inspection_history.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetInspectionHistoryVars> _$ggetInspectionHistoryVarsSerializer =
    new _$GgetInspectionHistoryVarsSerializer();

class _$GgetInspectionHistoryVarsSerializer
    implements StructuredSerializer<GgetInspectionHistoryVars> {
  @override
  final Iterable<Type> types = const [
    GgetInspectionHistoryVars,
    _$GgetInspectionHistoryVars
  ];
  @override
  final String wireName = 'GgetInspectionHistoryVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetInspectionHistoryVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetInspectionHistoryVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetInspectionHistoryVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetInspectionHistoryVars extends GgetInspectionHistoryVars {
  @override
  final int reservationId;

  factory _$GgetInspectionHistoryVars(
          [void Function(GgetInspectionHistoryVarsBuilder)? updates]) =>
      (new GgetInspectionHistoryVarsBuilder()..update(updates))._build();

  _$GgetInspectionHistoryVars._({required this.reservationId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GgetInspectionHistoryVars', 'reservationId');
  }

  @override
  GgetInspectionHistoryVars rebuild(
          void Function(GgetInspectionHistoryVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetInspectionHistoryVarsBuilder toBuilder() =>
      new GgetInspectionHistoryVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetInspectionHistoryVars &&
        reservationId == other.reservationId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetInspectionHistoryVars')
          ..add('reservationId', reservationId))
        .toString();
  }
}

class GgetInspectionHistoryVarsBuilder
    implements
        Builder<GgetInspectionHistoryVars, GgetInspectionHistoryVarsBuilder> {
  _$GgetInspectionHistoryVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  GgetInspectionHistoryVarsBuilder();

  GgetInspectionHistoryVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetInspectionHistoryVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetInspectionHistoryVars;
  }

  @override
  void update(void Function(GgetInspectionHistoryVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetInspectionHistoryVars build() => _build();

  _$GgetInspectionHistoryVars _build() {
    final _$result = _$v ??
        new _$GgetInspectionHistoryVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(
                reservationId, r'GgetInspectionHistoryVars', 'reservationId'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
