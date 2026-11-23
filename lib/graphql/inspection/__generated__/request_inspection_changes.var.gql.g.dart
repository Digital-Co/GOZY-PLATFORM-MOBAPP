// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_inspection_changes.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GrequestInspectionChangesVars>
    _$grequestInspectionChangesVarsSerializer =
    new _$GrequestInspectionChangesVarsSerializer();

class _$GrequestInspectionChangesVarsSerializer
    implements StructuredSerializer<GrequestInspectionChangesVars> {
  @override
  final Iterable<Type> types = const [
    GrequestInspectionChangesVars,
    _$GrequestInspectionChangesVars
  ];
  @override
  final String wireName = 'GrequestInspectionChangesVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GrequestInspectionChangesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
      'type',
      serializers.serialize(object.type, specifiedType: const FullType(String)),
      'version',
      serializers.serialize(object.version, specifiedType: const FullType(int)),
    ];
    Object? value;
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GrequestInspectionChangesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GrequestInspectionChangesVarsBuilder();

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
        case 'type':
          result.type = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'version':
          result.version = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestInspectionChangesVars extends GrequestInspectionChangesVars {
  @override
  final int reservationId;
  @override
  final String type;
  @override
  final int version;
  @override
  final String? comment;

  factory _$GrequestInspectionChangesVars(
          [void Function(GrequestInspectionChangesVarsBuilder)? updates]) =>
      (new GrequestInspectionChangesVarsBuilder()..update(updates))._build();

  _$GrequestInspectionChangesVars._(
      {required this.reservationId,
      required this.type,
      required this.version,
      this.comment})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GrequestInspectionChangesVars', 'reservationId');
    BuiltValueNullFieldError.checkNotNull(
        type, r'GrequestInspectionChangesVars', 'type');
    BuiltValueNullFieldError.checkNotNull(
        version, r'GrequestInspectionChangesVars', 'version');
  }

  @override
  GrequestInspectionChangesVars rebuild(
          void Function(GrequestInspectionChangesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestInspectionChangesVarsBuilder toBuilder() =>
      new GrequestInspectionChangesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GrequestInspectionChangesVars &&
        reservationId == other.reservationId &&
        type == other.type &&
        version == other.version &&
        comment == other.comment;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GrequestInspectionChangesVars')
          ..add('reservationId', reservationId)
          ..add('type', type)
          ..add('version', version)
          ..add('comment', comment))
        .toString();
  }
}

class GrequestInspectionChangesVarsBuilder
    implements
        Builder<GrequestInspectionChangesVars,
            GrequestInspectionChangesVarsBuilder> {
  _$GrequestInspectionChangesVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  GrequestInspectionChangesVarsBuilder();

  GrequestInspectionChangesVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _type = $v.type;
      _version = $v.version;
      _comment = $v.comment;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GrequestInspectionChangesVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GrequestInspectionChangesVars;
  }

  @override
  void update(void Function(GrequestInspectionChangesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestInspectionChangesVars build() => _build();

  _$GrequestInspectionChangesVars _build() {
    final _$result = _$v ??
        new _$GrequestInspectionChangesVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(reservationId,
                r'GrequestInspectionChangesVars', 'reservationId'),
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'GrequestInspectionChangesVars', 'type'),
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'GrequestInspectionChangesVars', 'version'),
            comment: comment);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
