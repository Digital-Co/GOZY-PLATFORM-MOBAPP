// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_dispute_intervention.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GrequestDisputeInterventionVars>
    _$grequestDisputeInterventionVarsSerializer =
    new _$GrequestDisputeInterventionVarsSerializer();

class _$GrequestDisputeInterventionVarsSerializer
    implements StructuredSerializer<GrequestDisputeInterventionVars> {
  @override
  final Iterable<Type> types = const [
    GrequestDisputeInterventionVars,
    _$GrequestDisputeInterventionVars
  ];
  @override
  final String wireName = 'GrequestDisputeInterventionVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GrequestDisputeInterventionVars object,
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
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.claimAmount;
    if (value != null) {
      result
        ..add('claimAmount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    return result;
  }

  @override
  GrequestDisputeInterventionVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GrequestDisputeInterventionVarsBuilder();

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
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'claimAmount':
          result.claimAmount = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
      }
    }

    return result.build();
  }
}

class _$GrequestDisputeInterventionVars
    extends GrequestDisputeInterventionVars {
  @override
  final int disputeId;
  @override
  final int? version;
  @override
  final String? comment;
  @override
  final double? claimAmount;

  factory _$GrequestDisputeInterventionVars(
          [void Function(GrequestDisputeInterventionVarsBuilder)? updates]) =>
      (new GrequestDisputeInterventionVarsBuilder()..update(updates))._build();

  _$GrequestDisputeInterventionVars._(
      {required this.disputeId, this.version, this.comment, this.claimAmount})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        disputeId, r'GrequestDisputeInterventionVars', 'disputeId');
  }

  @override
  GrequestDisputeInterventionVars rebuild(
          void Function(GrequestDisputeInterventionVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GrequestDisputeInterventionVarsBuilder toBuilder() =>
      new GrequestDisputeInterventionVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GrequestDisputeInterventionVars &&
        disputeId == other.disputeId &&
        version == other.version &&
        comment == other.comment &&
        claimAmount == other.claimAmount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, disputeId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, claimAmount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GrequestDisputeInterventionVars')
          ..add('disputeId', disputeId)
          ..add('version', version)
          ..add('comment', comment)
          ..add('claimAmount', claimAmount))
        .toString();
  }
}

class GrequestDisputeInterventionVarsBuilder
    implements
        Builder<GrequestDisputeInterventionVars,
            GrequestDisputeInterventionVarsBuilder> {
  _$GrequestDisputeInterventionVars? _$v;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  double? _claimAmount;
  double? get claimAmount => _$this._claimAmount;
  set claimAmount(double? claimAmount) => _$this._claimAmount = claimAmount;

  GrequestDisputeInterventionVarsBuilder();

  GrequestDisputeInterventionVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _disputeId = $v.disputeId;
      _version = $v.version;
      _comment = $v.comment;
      _claimAmount = $v.claimAmount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GrequestDisputeInterventionVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GrequestDisputeInterventionVars;
  }

  @override
  void update(void Function(GrequestDisputeInterventionVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GrequestDisputeInterventionVars build() => _build();

  _$GrequestDisputeInterventionVars _build() {
    final _$result = _$v ??
        new _$GrequestDisputeInterventionVars._(
            disputeId: BuiltValueNullFieldError.checkNotNull(
                disputeId, r'GrequestDisputeInterventionVars', 'disputeId'),
            version: version,
            comment: comment,
            claimAmount: claimAmount);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
