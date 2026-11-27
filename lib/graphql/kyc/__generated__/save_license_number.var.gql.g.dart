// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_license_number.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveLicenseNumberVars> _$gsaveLicenseNumberVarsSerializer =
    new _$GsaveLicenseNumberVarsSerializer();

class _$GsaveLicenseNumberVarsSerializer
    implements StructuredSerializer<GsaveLicenseNumberVars> {
  @override
  final Iterable<Type> types = const [
    GsaveLicenseNumberVars,
    _$GsaveLicenseNumberVars
  ];
  @override
  final String wireName = 'GsaveLicenseNumberVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveLicenseNumberVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'documentNumber',
      serializers.serialize(object.documentNumber,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GsaveLicenseNumberVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveLicenseNumberVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'documentNumber':
          result.documentNumber = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveLicenseNumberVars extends GsaveLicenseNumberVars {
  @override
  final String documentNumber;

  factory _$GsaveLicenseNumberVars(
          [void Function(GsaveLicenseNumberVarsBuilder)? updates]) =>
      (new GsaveLicenseNumberVarsBuilder()..update(updates))._build();

  _$GsaveLicenseNumberVars._({required this.documentNumber}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        documentNumber, r'GsaveLicenseNumberVars', 'documentNumber');
  }

  @override
  GsaveLicenseNumberVars rebuild(
          void Function(GsaveLicenseNumberVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveLicenseNumberVarsBuilder toBuilder() =>
      new GsaveLicenseNumberVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveLicenseNumberVars &&
        documentNumber == other.documentNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, documentNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveLicenseNumberVars')
          ..add('documentNumber', documentNumber))
        .toString();
  }
}

class GsaveLicenseNumberVarsBuilder
    implements Builder<GsaveLicenseNumberVars, GsaveLicenseNumberVarsBuilder> {
  _$GsaveLicenseNumberVars? _$v;

  String? _documentNumber;
  String? get documentNumber => _$this._documentNumber;
  set documentNumber(String? documentNumber) =>
      _$this._documentNumber = documentNumber;

  GsaveLicenseNumberVarsBuilder();

  GsaveLicenseNumberVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _documentNumber = $v.documentNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveLicenseNumberVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveLicenseNumberVars;
  }

  @override
  void update(void Function(GsaveLicenseNumberVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveLicenseNumberVars build() => _build();

  _$GsaveLicenseNumberVars _build() {
    final _$result = _$v ??
        new _$GsaveLicenseNumberVars._(
            documentNumber: BuiltValueNullFieldError.checkNotNull(
                documentNumber, r'GsaveLicenseNumberVars', 'documentNumber'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
