// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'propose_amicable_agreement.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GproposeAmicableAgreementVars>
    _$gproposeAmicableAgreementVarsSerializer =
    new _$GproposeAmicableAgreementVarsSerializer();

class _$GproposeAmicableAgreementVarsSerializer
    implements StructuredSerializer<GproposeAmicableAgreementVars> {
  @override
  final Iterable<Type> types = const [
    GproposeAmicableAgreementVars,
    _$GproposeAmicableAgreementVars
  ];
  @override
  final String wireName = 'GproposeAmicableAgreementVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GproposeAmicableAgreementVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'disputeId',
      serializers.serialize(object.disputeId,
          specifiedType: const FullType(int)),
    ];
    Object? value;
    value = object.version;
    if (value != null) {
      result
        ..add('version')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  GproposeAmicableAgreementVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GproposeAmicableAgreementVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'disputeId':
          result.disputeId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'version':
          result.version = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$GproposeAmicableAgreementVars extends GproposeAmicableAgreementVars {
  @override
  final int disputeId;
  @override
  final int? version;

  factory _$GproposeAmicableAgreementVars(
          [void Function(GproposeAmicableAgreementVarsBuilder)? updates]) =>
      (new GproposeAmicableAgreementVarsBuilder()..update(updates))._build();

  _$GproposeAmicableAgreementVars._({required this.disputeId, this.version})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        disputeId, r'GproposeAmicableAgreementVars', 'disputeId');
  }

  @override
  GproposeAmicableAgreementVars rebuild(
          void Function(GproposeAmicableAgreementVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GproposeAmicableAgreementVarsBuilder toBuilder() =>
      new GproposeAmicableAgreementVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GproposeAmicableAgreementVars &&
        disputeId == other.disputeId &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, disputeId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GproposeAmicableAgreementVars')
          ..add('disputeId', disputeId)
          ..add('version', version))
        .toString();
  }
}

class GproposeAmicableAgreementVarsBuilder
    implements
        Builder<GproposeAmicableAgreementVars,
            GproposeAmicableAgreementVarsBuilder> {
  _$GproposeAmicableAgreementVars? _$v;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  GproposeAmicableAgreementVarsBuilder();

  GproposeAmicableAgreementVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _disputeId = $v.disputeId;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GproposeAmicableAgreementVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GproposeAmicableAgreementVars;
  }

  @override
  void update(void Function(GproposeAmicableAgreementVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GproposeAmicableAgreementVars build() => _build();

  _$GproposeAmicableAgreementVars _build() {
    final _$result = _$v ??
        new _$GproposeAmicableAgreementVars._(
            disputeId: BuiltValueNullFieldError.checkNotNull(
                disputeId, r'GproposeAmicableAgreementVars', 'disputeId'),
            version: version);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
