// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_kyc_profile.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveKycProfileVars> _$gsaveKycProfileVarsSerializer =
    new _$GsaveKycProfileVarsSerializer();

class _$GsaveKycProfileVarsSerializer
    implements StructuredSerializer<GsaveKycProfileVars> {
  @override
  final Iterable<Type> types = const [
    GsaveKycProfileVars,
    _$GsaveKycProfileVars
  ];
  @override
  final String wireName = 'GsaveKycProfileVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveKycProfileVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'accountType',
      serializers.serialize(object.accountType,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.operatingCountry;
    if (value != null) {
      result
        ..add('operatingCountry')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.companyName;
    if (value != null) {
      result
        ..add('companyName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.registrationCountry;
    if (value != null) {
      result
        ..add('registrationCountry')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.registrationNumber;
    if (value != null) {
      result
        ..add('registrationNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepName;
    if (value != null) {
      result
        ..add('legalRepName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepRole;
    if (value != null) {
      result
        ..add('legalRepRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepPhone;
    if (value != null) {
      result
        ..add('legalRepPhone')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.legalRepEmail;
    if (value != null) {
      result
        ..add('legalRepEmail')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.headquartersAddress;
    if (value != null) {
      result
        ..add('headquartersAddress')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.certified;
    if (value != null) {
      result
        ..add('certified')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GsaveKycProfileVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveKycProfileVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'accountType':
          result.accountType = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'operatingCountry':
          result.operatingCountry = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'companyName':
          result.companyName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'registrationCountry':
          result.registrationCountry = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'registrationNumber':
          result.registrationNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepName':
          result.legalRepName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepRole':
          result.legalRepRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepPhone':
          result.legalRepPhone = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'legalRepEmail':
          result.legalRepEmail = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'headquartersAddress':
          result.headquartersAddress = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'certified':
          result.certified = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveKycProfileVars extends GsaveKycProfileVars {
  @override
  final String accountType;
  @override
  final String? operatingCountry;
  @override
  final String? companyName;
  @override
  final String? registrationCountry;
  @override
  final String? registrationNumber;
  @override
  final String? legalRepName;
  @override
  final String? legalRepRole;
  @override
  final String? legalRepPhone;
  @override
  final String? legalRepEmail;
  @override
  final String? headquartersAddress;
  @override
  final bool? certified;

  factory _$GsaveKycProfileVars(
          [void Function(GsaveKycProfileVarsBuilder)? updates]) =>
      (new GsaveKycProfileVarsBuilder()..update(updates))._build();

  _$GsaveKycProfileVars._(
      {required this.accountType,
      this.operatingCountry,
      this.companyName,
      this.registrationCountry,
      this.registrationNumber,
      this.legalRepName,
      this.legalRepRole,
      this.legalRepPhone,
      this.legalRepEmail,
      this.headquartersAddress,
      this.certified})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        accountType, r'GsaveKycProfileVars', 'accountType');
  }

  @override
  GsaveKycProfileVars rebuild(
          void Function(GsaveKycProfileVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveKycProfileVarsBuilder toBuilder() =>
      new GsaveKycProfileVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveKycProfileVars &&
        accountType == other.accountType &&
        operatingCountry == other.operatingCountry &&
        companyName == other.companyName &&
        registrationCountry == other.registrationCountry &&
        registrationNumber == other.registrationNumber &&
        legalRepName == other.legalRepName &&
        legalRepRole == other.legalRepRole &&
        legalRepPhone == other.legalRepPhone &&
        legalRepEmail == other.legalRepEmail &&
        headquartersAddress == other.headquartersAddress &&
        certified == other.certified;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accountType.hashCode);
    _$hash = $jc(_$hash, operatingCountry.hashCode);
    _$hash = $jc(_$hash, companyName.hashCode);
    _$hash = $jc(_$hash, registrationCountry.hashCode);
    _$hash = $jc(_$hash, registrationNumber.hashCode);
    _$hash = $jc(_$hash, legalRepName.hashCode);
    _$hash = $jc(_$hash, legalRepRole.hashCode);
    _$hash = $jc(_$hash, legalRepPhone.hashCode);
    _$hash = $jc(_$hash, legalRepEmail.hashCode);
    _$hash = $jc(_$hash, headquartersAddress.hashCode);
    _$hash = $jc(_$hash, certified.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveKycProfileVars')
          ..add('accountType', accountType)
          ..add('operatingCountry', operatingCountry)
          ..add('companyName', companyName)
          ..add('registrationCountry', registrationCountry)
          ..add('registrationNumber', registrationNumber)
          ..add('legalRepName', legalRepName)
          ..add('legalRepRole', legalRepRole)
          ..add('legalRepPhone', legalRepPhone)
          ..add('legalRepEmail', legalRepEmail)
          ..add('headquartersAddress', headquartersAddress)
          ..add('certified', certified))
        .toString();
  }
}

class GsaveKycProfileVarsBuilder
    implements Builder<GsaveKycProfileVars, GsaveKycProfileVarsBuilder> {
  _$GsaveKycProfileVars? _$v;

  String? _accountType;
  String? get accountType => _$this._accountType;
  set accountType(String? accountType) => _$this._accountType = accountType;

  String? _operatingCountry;
  String? get operatingCountry => _$this._operatingCountry;
  set operatingCountry(String? operatingCountry) =>
      _$this._operatingCountry = operatingCountry;

  String? _companyName;
  String? get companyName => _$this._companyName;
  set companyName(String? companyName) => _$this._companyName = companyName;

  String? _registrationCountry;
  String? get registrationCountry => _$this._registrationCountry;
  set registrationCountry(String? registrationCountry) =>
      _$this._registrationCountry = registrationCountry;

  String? _registrationNumber;
  String? get registrationNumber => _$this._registrationNumber;
  set registrationNumber(String? registrationNumber) =>
      _$this._registrationNumber = registrationNumber;

  String? _legalRepName;
  String? get legalRepName => _$this._legalRepName;
  set legalRepName(String? legalRepName) => _$this._legalRepName = legalRepName;

  String? _legalRepRole;
  String? get legalRepRole => _$this._legalRepRole;
  set legalRepRole(String? legalRepRole) => _$this._legalRepRole = legalRepRole;

  String? _legalRepPhone;
  String? get legalRepPhone => _$this._legalRepPhone;
  set legalRepPhone(String? legalRepPhone) =>
      _$this._legalRepPhone = legalRepPhone;

  String? _legalRepEmail;
  String? get legalRepEmail => _$this._legalRepEmail;
  set legalRepEmail(String? legalRepEmail) =>
      _$this._legalRepEmail = legalRepEmail;

  String? _headquartersAddress;
  String? get headquartersAddress => _$this._headquartersAddress;
  set headquartersAddress(String? headquartersAddress) =>
      _$this._headquartersAddress = headquartersAddress;

  bool? _certified;
  bool? get certified => _$this._certified;
  set certified(bool? certified) => _$this._certified = certified;

  GsaveKycProfileVarsBuilder();

  GsaveKycProfileVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accountType = $v.accountType;
      _operatingCountry = $v.operatingCountry;
      _companyName = $v.companyName;
      _registrationCountry = $v.registrationCountry;
      _registrationNumber = $v.registrationNumber;
      _legalRepName = $v.legalRepName;
      _legalRepRole = $v.legalRepRole;
      _legalRepPhone = $v.legalRepPhone;
      _legalRepEmail = $v.legalRepEmail;
      _headquartersAddress = $v.headquartersAddress;
      _certified = $v.certified;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveKycProfileVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveKycProfileVars;
  }

  @override
  void update(void Function(GsaveKycProfileVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveKycProfileVars build() => _build();

  _$GsaveKycProfileVars _build() {
    final _$result = _$v ??
        new _$GsaveKycProfileVars._(
            accountType: BuiltValueNullFieldError.checkNotNull(
                accountType, r'GsaveKycProfileVars', 'accountType'),
            operatingCountry: operatingCountry,
            companyName: companyName,
            registrationCountry: registrationCountry,
            registrationNumber: registrationNumber,
            legalRepName: legalRepName,
            legalRepRole: legalRepRole,
            legalRepPhone: legalRepPhone,
            legalRepEmail: legalRepEmail,
            headquartersAddress: headquartersAddress,
            certified: certified);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
