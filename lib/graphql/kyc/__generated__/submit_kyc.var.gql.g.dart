// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_kyc.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsubmitKycVars> _$gsubmitKycVarsSerializer =
    new _$GsubmitKycVarsSerializer();

class _$GsubmitKycVarsSerializer
    implements StructuredSerializer<GsubmitKycVars> {
  @override
  final Iterable<Type> types = const [GsubmitKycVars, _$GsubmitKycVars];
  @override
  final String wireName = 'GsubmitKycVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GsubmitKycVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'audience',
      serializers.serialize(object.audience,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GsubmitKycVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitKycVarsBuilder();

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

class _$GsubmitKycVars extends GsubmitKycVars {
  @override
  final String audience;

  factory _$GsubmitKycVars([void Function(GsubmitKycVarsBuilder)? updates]) =>
      (new GsubmitKycVarsBuilder()..update(updates))._build();

  _$GsubmitKycVars._({required this.audience}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        audience, r'GsubmitKycVars', 'audience');
  }

  @override
  GsubmitKycVars rebuild(void Function(GsubmitKycVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitKycVarsBuilder toBuilder() =>
      new GsubmitKycVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitKycVars && audience == other.audience;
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
    return (newBuiltValueToStringHelper(r'GsubmitKycVars')
          ..add('audience', audience))
        .toString();
  }
}

class GsubmitKycVarsBuilder
    implements Builder<GsubmitKycVars, GsubmitKycVarsBuilder> {
  _$GsubmitKycVars? _$v;

  String? _audience;
  String? get audience => _$this._audience;
  set audience(String? audience) => _$this._audience = audience;

  GsubmitKycVarsBuilder();

  GsubmitKycVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _audience = $v.audience;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitKycVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitKycVars;
  }

  @override
  void update(void Function(GsubmitKycVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitKycVars build() => _build();

  _$GsubmitKycVars _build() {
    final _$result = _$v ??
        new _$GsubmitKycVars._(
            audience: BuiltValueNullFieldError.checkNotNull(
                audience, r'GsubmitKycVars', 'audience'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
