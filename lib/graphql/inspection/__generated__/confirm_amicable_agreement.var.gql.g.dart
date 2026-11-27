// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_amicable_agreement.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GconfirmAmicableAgreementVars>
    _$gconfirmAmicableAgreementVarsSerializer =
    new _$GconfirmAmicableAgreementVarsSerializer();

class _$GconfirmAmicableAgreementVarsSerializer
    implements StructuredSerializer<GconfirmAmicableAgreementVars> {
  @override
  final Iterable<Type> types = const [
    GconfirmAmicableAgreementVars,
    _$GconfirmAmicableAgreementVars
  ];
  @override
  final String wireName = 'GconfirmAmicableAgreementVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GconfirmAmicableAgreementVars object,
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
  GconfirmAmicableAgreementVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GconfirmAmicableAgreementVarsBuilder();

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

class _$GconfirmAmicableAgreementVars extends GconfirmAmicableAgreementVars {
  @override
  final int disputeId;
  @override
  final int? version;

  factory _$GconfirmAmicableAgreementVars(
          [void Function(GconfirmAmicableAgreementVarsBuilder)? updates]) =>
      (new GconfirmAmicableAgreementVarsBuilder()..update(updates))._build();

  _$GconfirmAmicableAgreementVars._({required this.disputeId, this.version})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        disputeId, r'GconfirmAmicableAgreementVars', 'disputeId');
  }

  @override
  GconfirmAmicableAgreementVars rebuild(
          void Function(GconfirmAmicableAgreementVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmAmicableAgreementVarsBuilder toBuilder() =>
      new GconfirmAmicableAgreementVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GconfirmAmicableAgreementVars &&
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
    return (newBuiltValueToStringHelper(r'GconfirmAmicableAgreementVars')
          ..add('disputeId', disputeId)
          ..add('version', version))
        .toString();
  }
}

class GconfirmAmicableAgreementVarsBuilder
    implements
        Builder<GconfirmAmicableAgreementVars,
            GconfirmAmicableAgreementVarsBuilder> {
  _$GconfirmAmicableAgreementVars? _$v;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  GconfirmAmicableAgreementVarsBuilder();

  GconfirmAmicableAgreementVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _disputeId = $v.disputeId;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GconfirmAmicableAgreementVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GconfirmAmicableAgreementVars;
  }

  @override
  void update(void Function(GconfirmAmicableAgreementVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmAmicableAgreementVars build() => _build();

  _$GconfirmAmicableAgreementVars _build() {
    final _$result = _$v ??
        new _$GconfirmAmicableAgreementVars._(
            disputeId: BuiltValueNullFieldError.checkNotNull(
                disputeId, r'GconfirmAmicableAgreementVars', 'disputeId'),
            version: version);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
