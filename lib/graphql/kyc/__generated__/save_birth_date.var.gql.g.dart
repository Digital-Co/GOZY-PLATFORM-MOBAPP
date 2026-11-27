// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_birth_date.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveBirthDateVars> _$gsaveBirthDateVarsSerializer =
    new _$GsaveBirthDateVarsSerializer();

class _$GsaveBirthDateVarsSerializer
    implements StructuredSerializer<GsaveBirthDateVars> {
  @override
  final Iterable<Type> types = const [GsaveBirthDateVars, _$GsaveBirthDateVars];
  @override
  final String wireName = 'GsaveBirthDateVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveBirthDateVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'birthDate',
      serializers.serialize(object.birthDate,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GsaveBirthDateVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveBirthDateVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'birthDate':
          result.birthDate = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveBirthDateVars extends GsaveBirthDateVars {
  @override
  final String birthDate;

  factory _$GsaveBirthDateVars(
          [void Function(GsaveBirthDateVarsBuilder)? updates]) =>
      (new GsaveBirthDateVarsBuilder()..update(updates))._build();

  _$GsaveBirthDateVars._({required this.birthDate}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        birthDate, r'GsaveBirthDateVars', 'birthDate');
  }

  @override
  GsaveBirthDateVars rebuild(
          void Function(GsaveBirthDateVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveBirthDateVarsBuilder toBuilder() =>
      new GsaveBirthDateVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveBirthDateVars && birthDate == other.birthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveBirthDateVars')
          ..add('birthDate', birthDate))
        .toString();
  }
}

class GsaveBirthDateVarsBuilder
    implements Builder<GsaveBirthDateVars, GsaveBirthDateVarsBuilder> {
  _$GsaveBirthDateVars? _$v;

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  GsaveBirthDateVarsBuilder();

  GsaveBirthDateVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _birthDate = $v.birthDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveBirthDateVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveBirthDateVars;
  }

  @override
  void update(void Function(GsaveBirthDateVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveBirthDateVars build() => _build();

  _$GsaveBirthDateVars _build() {
    final _$result = _$v ??
        new _$GsaveBirthDateVars._(
            birthDate: BuiltValueNullFieldError.checkNotNull(
                birthDate, r'GsaveBirthDateVars', 'birthDate'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
