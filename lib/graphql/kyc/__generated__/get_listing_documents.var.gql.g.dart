// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_listing_documents.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetListingDocumentsVars> _$ggetListingDocumentsVarsSerializer =
    new _$GgetListingDocumentsVarsSerializer();

class _$GgetListingDocumentsVarsSerializer
    implements StructuredSerializer<GgetListingDocumentsVars> {
  @override
  final Iterable<Type> types = const [
    GgetListingDocumentsVars,
    _$GgetListingDocumentsVars
  ];
  @override
  final String wireName = 'GgetListingDocumentsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetListingDocumentsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'listId',
      serializers.serialize(object.listId, specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetListingDocumentsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetListingDocumentsVarsBuilder();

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
      }
    }

    return result.build();
  }
}

class _$GgetListingDocumentsVars extends GgetListingDocumentsVars {
  @override
  final int listId;

  factory _$GgetListingDocumentsVars(
          [void Function(GgetListingDocumentsVarsBuilder)? updates]) =>
      (new GgetListingDocumentsVarsBuilder()..update(updates))._build();

  _$GgetListingDocumentsVars._({required this.listId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        listId, r'GgetListingDocumentsVars', 'listId');
  }

  @override
  GgetListingDocumentsVars rebuild(
          void Function(GgetListingDocumentsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetListingDocumentsVarsBuilder toBuilder() =>
      new GgetListingDocumentsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetListingDocumentsVars && listId == other.listId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, listId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetListingDocumentsVars')
          ..add('listId', listId))
        .toString();
  }
}

class GgetListingDocumentsVarsBuilder
    implements
        Builder<GgetListingDocumentsVars, GgetListingDocumentsVarsBuilder> {
  _$GgetListingDocumentsVars? _$v;

  int? _listId;
  int? get listId => _$this._listId;
  set listId(int? listId) => _$this._listId = listId;

  GgetListingDocumentsVarsBuilder();

  GgetListingDocumentsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _listId = $v.listId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetListingDocumentsVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetListingDocumentsVars;
  }

  @override
  void update(void Function(GgetListingDocumentsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetListingDocumentsVars build() => _build();

  _$GgetListingDocumentsVars _build() {
    final _$result = _$v ??
        new _$GgetListingDocumentsVars._(
            listId: BuiltValueNullFieldError.checkNotNull(
                listId, r'GgetListingDocumentsVars', 'listId'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
