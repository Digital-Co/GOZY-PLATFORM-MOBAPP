// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'owner_catalog.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetOwnerCatalogVars> _$ggetOwnerCatalogVarsSerializer =
    new _$GgetOwnerCatalogVarsSerializer();

class _$GgetOwnerCatalogVarsSerializer
    implements StructuredSerializer<GgetOwnerCatalogVars> {
  @override
  final Iterable<Type> types = const [
    GgetOwnerCatalogVars,
    _$GgetOwnerCatalogVars
  ];
  @override
  final String wireName = 'GgetOwnerCatalogVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetOwnerCatalogVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'profileId',
      serializers.serialize(object.profileId,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetOwnerCatalogVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetOwnerCatalogVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'profileId':
          result.profileId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetOwnerCatalogVars extends GgetOwnerCatalogVars {
  @override
  final int profileId;

  factory _$GgetOwnerCatalogVars(
          [void Function(GgetOwnerCatalogVarsBuilder)? updates]) =>
      (new GgetOwnerCatalogVarsBuilder()..update(updates))._build();

  _$GgetOwnerCatalogVars._({required this.profileId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        profileId, r'GgetOwnerCatalogVars', 'profileId');
  }

  @override
  GgetOwnerCatalogVars rebuild(
          void Function(GgetOwnerCatalogVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetOwnerCatalogVarsBuilder toBuilder() =>
      new GgetOwnerCatalogVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetOwnerCatalogVars && profileId == other.profileId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, profileId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetOwnerCatalogVars')
          ..add('profileId', profileId))
        .toString();
  }
}

class GgetOwnerCatalogVarsBuilder
    implements Builder<GgetOwnerCatalogVars, GgetOwnerCatalogVarsBuilder> {
  _$GgetOwnerCatalogVars? _$v;

  int? _profileId;
  int? get profileId => _$this._profileId;
  set profileId(int? profileId) => _$this._profileId = profileId;

  GgetOwnerCatalogVarsBuilder();

  GgetOwnerCatalogVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _profileId = $v.profileId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetOwnerCatalogVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetOwnerCatalogVars;
  }

  @override
  void update(void Function(GgetOwnerCatalogVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetOwnerCatalogVars build() => _build();

  _$GgetOwnerCatalogVars _build() {
    final _$result = _$v ??
        new _$GgetOwnerCatalogVars._(
            profileId: BuiltValueNullFieldError.checkNotNull(
                profileId, r'GgetOwnerCatalogVars', 'profileId'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
