// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispute_fragment.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GdisputeFragmentVars> _$gdisputeFragmentVarsSerializer =
    new _$GdisputeFragmentVarsSerializer();

class _$GdisputeFragmentVarsSerializer
    implements StructuredSerializer<GdisputeFragmentVars> {
  @override
  final Iterable<Type> types = const [
    GdisputeFragmentVars,
    _$GdisputeFragmentVars
  ];
  @override
  final String wireName = 'GdisputeFragmentVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GdisputeFragmentVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GdisputeFragmentVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return new GdisputeFragmentVarsBuilder().build();
  }
}

class _$GdisputeFragmentVars extends GdisputeFragmentVars {
  factory _$GdisputeFragmentVars(
          [void Function(GdisputeFragmentVarsBuilder)? updates]) =>
      (new GdisputeFragmentVarsBuilder()..update(updates))._build();

  _$GdisputeFragmentVars._() : super._();

  @override
  GdisputeFragmentVars rebuild(
          void Function(GdisputeFragmentVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GdisputeFragmentVarsBuilder toBuilder() =>
      new GdisputeFragmentVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GdisputeFragmentVars;
  }

  @override
  int get hashCode {
    return 209934779;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GdisputeFragmentVars').toString();
  }
}

class GdisputeFragmentVarsBuilder
    implements Builder<GdisputeFragmentVars, GdisputeFragmentVarsBuilder> {
  _$GdisputeFragmentVars? _$v;

  GdisputeFragmentVarsBuilder();

  @override
  void replace(GdisputeFragmentVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GdisputeFragmentVars;
  }

  @override
  void update(void Function(GdisputeFragmentVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GdisputeFragmentVars build() => _build();

  _$GdisputeFragmentVars _build() {
    final _$result = _$v ?? new _$GdisputeFragmentVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
