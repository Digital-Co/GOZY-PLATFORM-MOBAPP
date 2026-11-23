// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_kyc.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetMyKycVars> _$ggetMyKycVarsSerializer =
    new _$GgetMyKycVarsSerializer();

class _$GgetMyKycVarsSerializer implements StructuredSerializer<GgetMyKycVars> {
  @override
  final Iterable<Type> types = const [GgetMyKycVars, _$GgetMyKycVars];
  @override
  final String wireName = 'GgetMyKycVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GgetMyKycVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'audience',
      serializers.serialize(object.audience,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GgetMyKycVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetMyKycVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'audience':
          result.audience = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetMyKycVars extends GgetMyKycVars {
  @override
  final String audience;

  factory _$GgetMyKycVars([void Function(GgetMyKycVarsBuilder)? updates]) =>
      (new GgetMyKycVarsBuilder()..update(updates))._build();

  _$GgetMyKycVars._({required this.audience}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        audience, r'GgetMyKycVars', 'audience');
  }

  @override
  GgetMyKycVars rebuild(void Function(GgetMyKycVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetMyKycVarsBuilder toBuilder() => new GgetMyKycVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetMyKycVars && audience == other.audience;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, audience.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetMyKycVars')
          ..add('audience', audience))
        .toString();
  }
}

class GgetMyKycVarsBuilder
    implements Builder<GgetMyKycVars, GgetMyKycVarsBuilder> {
  _$GgetMyKycVars? _$v;

  String? _audience;
  String? get audience => _$this._audience;
  set audience(String? audience) => _$this._audience = audience;

  GgetMyKycVarsBuilder();

  GgetMyKycVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _audience = $v.audience;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetMyKycVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetMyKycVars;
  }

  @override
  void update(void Function(GgetMyKycVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetMyKycVars build() => _build();

  _$GgetMyKycVars _build() {
    final _$result = _$v ??
        new _$GgetMyKycVars._(
            audience: BuiltValueNullFieldError.checkNotNull(
                audience, r'GgetMyKycVars', 'audience'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
