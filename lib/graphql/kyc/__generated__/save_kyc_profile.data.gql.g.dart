// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_kyc_profile.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsaveKycProfileData> _$gsaveKycProfileDataSerializer =
    new _$GsaveKycProfileDataSerializer();
Serializer<GsaveKycProfileData_saveKycProfile>
    _$gsaveKycProfileDataSaveKycProfileSerializer =
    new _$GsaveKycProfileData_saveKycProfileSerializer();
Serializer<GsaveKycProfileData_saveKycProfile_profile>
    _$gsaveKycProfileDataSaveKycProfileProfileSerializer =
    new _$GsaveKycProfileData_saveKycProfile_profileSerializer();

class _$GsaveKycProfileDataSerializer
    implements StructuredSerializer<GsaveKycProfileData> {
  @override
  final Iterable<Type> types = const [
    GsaveKycProfileData,
    _$GsaveKycProfileData
  ];
  @override
  final String wireName = 'GsaveKycProfileData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveKycProfileData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.saveKycProfile;
    if (value != null) {
      result
        ..add('saveKycProfile')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GsaveKycProfileData_saveKycProfile)));
    }
    return result;
  }

  @override
  GsaveKycProfileData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveKycProfileDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'saveKycProfile':
          result.saveKycProfile.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GsaveKycProfileData_saveKycProfile))!
              as GsaveKycProfileData_saveKycProfile);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveKycProfileData_saveKycProfileSerializer
    implements StructuredSerializer<GsaveKycProfileData_saveKycProfile> {
  @override
  final Iterable<Type> types = const [
    GsaveKycProfileData_saveKycProfile,
    _$GsaveKycProfileData_saveKycProfile
  ];
  @override
  final String wireName = 'GsaveKycProfileData_saveKycProfile';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsaveKycProfileData_saveKycProfile object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.errorCode;
    if (value != null) {
      result
        ..add('errorCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.errorMessage;
    if (value != null) {
      result
        ..add('errorMessage')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.profile;
    if (value != null) {
      result
        ..add('profile')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(GsaveKycProfileData_saveKycProfile_profile)));
    }
    return result;
  }

  @override
  GsaveKycProfileData_saveKycProfile deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveKycProfileData_saveKycProfileBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'errorCode':
          result.errorCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'errorMessage':
          result.errorMessage = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'profile':
          result.profile.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GsaveKycProfileData_saveKycProfile_profile))!
              as GsaveKycProfileData_saveKycProfile_profile);
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveKycProfileData_saveKycProfile_profileSerializer
    implements
        StructuredSerializer<GsaveKycProfileData_saveKycProfile_profile> {
  @override
  final Iterable<Type> types = const [
    GsaveKycProfileData_saveKycProfile_profile,
    _$GsaveKycProfileData_saveKycProfile_profile
  ];
  @override
  final String wireName = 'GsaveKycProfileData_saveKycProfile_profile';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GsaveKycProfileData_saveKycProfile_profile object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.accountType;
    if (value != null) {
      result
        ..add('accountType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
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
    value = object.certifiedAt;
    if (value != null) {
      result
        ..add('certifiedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GsaveKycProfileData_saveKycProfile_profile deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsaveKycProfileData_saveKycProfile_profileBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'accountType':
          result.accountType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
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
        case 'certifiedAt':
          result.certifiedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GsaveKycProfileData extends GsaveKycProfileData {
  @override
  final String G__typename;
  @override
  final GsaveKycProfileData_saveKycProfile? saveKycProfile;

  factory _$GsaveKycProfileData(
          [void Function(GsaveKycProfileDataBuilder)? updates]) =>
      (new GsaveKycProfileDataBuilder()..update(updates))._build();

  _$GsaveKycProfileData._({required this.G__typename, this.saveKycProfile})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsaveKycProfileData', 'G__typename');
  }

  @override
  GsaveKycProfileData rebuild(
          void Function(GsaveKycProfileDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveKycProfileDataBuilder toBuilder() =>
      new GsaveKycProfileDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveKycProfileData &&
        G__typename == other.G__typename &&
        saveKycProfile == other.saveKycProfile;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, saveKycProfile.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveKycProfileData')
          ..add('G__typename', G__typename)
          ..add('saveKycProfile', saveKycProfile))
        .toString();
  }
}

class GsaveKycProfileDataBuilder
    implements Builder<GsaveKycProfileData, GsaveKycProfileDataBuilder> {
  _$GsaveKycProfileData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GsaveKycProfileData_saveKycProfileBuilder? _saveKycProfile;
  GsaveKycProfileData_saveKycProfileBuilder get saveKycProfile =>
      _$this._saveKycProfile ??=
          new GsaveKycProfileData_saveKycProfileBuilder();
  set saveKycProfile(
          GsaveKycProfileData_saveKycProfileBuilder? saveKycProfile) =>
      _$this._saveKycProfile = saveKycProfile;

  GsaveKycProfileDataBuilder() {
    GsaveKycProfileData._initializeBuilder(this);
  }

  GsaveKycProfileDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _saveKycProfile = $v.saveKycProfile?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveKycProfileData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveKycProfileData;
  }

  @override
  void update(void Function(GsaveKycProfileDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveKycProfileData build() => _build();

  _$GsaveKycProfileData _build() {
    _$GsaveKycProfileData _$result;
    try {
      _$result = _$v ??
          new _$GsaveKycProfileData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GsaveKycProfileData', 'G__typename'),
              saveKycProfile: _saveKycProfile?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'saveKycProfile';
        _saveKycProfile?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsaveKycProfileData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveKycProfileData_saveKycProfile
    extends GsaveKycProfileData_saveKycProfile {
  @override
  final String G__typename;
  @override
  final String? status;
  @override
  final String? errorCode;
  @override
  final String? errorMessage;
  @override
  final GsaveKycProfileData_saveKycProfile_profile? profile;

  factory _$GsaveKycProfileData_saveKycProfile(
          [void Function(GsaveKycProfileData_saveKycProfileBuilder)?
              updates]) =>
      (new GsaveKycProfileData_saveKycProfileBuilder()..update(updates))
          ._build();

  _$GsaveKycProfileData_saveKycProfile._(
      {required this.G__typename,
      this.status,
      this.errorCode,
      this.errorMessage,
      this.profile})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GsaveKycProfileData_saveKycProfile', 'G__typename');
  }

  @override
  GsaveKycProfileData_saveKycProfile rebuild(
          void Function(GsaveKycProfileData_saveKycProfileBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveKycProfileData_saveKycProfileBuilder toBuilder() =>
      new GsaveKycProfileData_saveKycProfileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveKycProfileData_saveKycProfile &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorCode == other.errorCode &&
        errorMessage == other.errorMessage &&
        profile == other.profile;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, profile.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsaveKycProfileData_saveKycProfile')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorCode', errorCode)
          ..add('errorMessage', errorMessage)
          ..add('profile', profile))
        .toString();
  }
}

class GsaveKycProfileData_saveKycProfileBuilder
    implements
        Builder<GsaveKycProfileData_saveKycProfile,
            GsaveKycProfileData_saveKycProfileBuilder> {
  _$GsaveKycProfileData_saveKycProfile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _errorCode;
  String? get errorCode => _$this._errorCode;
  set errorCode(String? errorCode) => _$this._errorCode = errorCode;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  GsaveKycProfileData_saveKycProfile_profileBuilder? _profile;
  GsaveKycProfileData_saveKycProfile_profileBuilder get profile =>
      _$this._profile ??=
          new GsaveKycProfileData_saveKycProfile_profileBuilder();
  set profile(GsaveKycProfileData_saveKycProfile_profileBuilder? profile) =>
      _$this._profile = profile;

  GsaveKycProfileData_saveKycProfileBuilder() {
    GsaveKycProfileData_saveKycProfile._initializeBuilder(this);
  }

  GsaveKycProfileData_saveKycProfileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorCode = $v.errorCode;
      _errorMessage = $v.errorMessage;
      _profile = $v.profile?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveKycProfileData_saveKycProfile other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveKycProfileData_saveKycProfile;
  }

  @override
  void update(
      void Function(GsaveKycProfileData_saveKycProfileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveKycProfileData_saveKycProfile build() => _build();

  _$GsaveKycProfileData_saveKycProfile _build() {
    _$GsaveKycProfileData_saveKycProfile _$result;
    try {
      _$result = _$v ??
          new _$GsaveKycProfileData_saveKycProfile._(
              G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                  r'GsaveKycProfileData_saveKycProfile', 'G__typename'),
              status: status,
              errorCode: errorCode,
              errorMessage: errorMessage,
              profile: _profile?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'profile';
        _profile?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GsaveKycProfileData_saveKycProfile', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GsaveKycProfileData_saveKycProfile_profile
    extends GsaveKycProfileData_saveKycProfile_profile {
  @override
  final String G__typename;
  @override
  final String? accountType;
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
  final String? certifiedAt;

  factory _$GsaveKycProfileData_saveKycProfile_profile(
          [void Function(GsaveKycProfileData_saveKycProfile_profileBuilder)?
              updates]) =>
      (new GsaveKycProfileData_saveKycProfile_profileBuilder()..update(updates))
          ._build();

  _$GsaveKycProfileData_saveKycProfile_profile._(
      {required this.G__typename,
      this.accountType,
      this.operatingCountry,
      this.companyName,
      this.registrationCountry,
      this.registrationNumber,
      this.legalRepName,
      this.legalRepRole,
      this.legalRepPhone,
      this.legalRepEmail,
      this.headquartersAddress,
      this.certifiedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GsaveKycProfileData_saveKycProfile_profile', 'G__typename');
  }

  @override
  GsaveKycProfileData_saveKycProfile_profile rebuild(
          void Function(GsaveKycProfileData_saveKycProfile_profileBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsaveKycProfileData_saveKycProfile_profileBuilder toBuilder() =>
      new GsaveKycProfileData_saveKycProfile_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsaveKycProfileData_saveKycProfile_profile &&
        G__typename == other.G__typename &&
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
        certifiedAt == other.certifiedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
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
    _$hash = $jc(_$hash, certifiedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GsaveKycProfileData_saveKycProfile_profile')
          ..add('G__typename', G__typename)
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
          ..add('certifiedAt', certifiedAt))
        .toString();
  }
}

class GsaveKycProfileData_saveKycProfile_profileBuilder
    implements
        Builder<GsaveKycProfileData_saveKycProfile_profile,
            GsaveKycProfileData_saveKycProfile_profileBuilder> {
  _$GsaveKycProfileData_saveKycProfile_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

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

  String? _certifiedAt;
  String? get certifiedAt => _$this._certifiedAt;
  set certifiedAt(String? certifiedAt) => _$this._certifiedAt = certifiedAt;

  GsaveKycProfileData_saveKycProfile_profileBuilder() {
    GsaveKycProfileData_saveKycProfile_profile._initializeBuilder(this);
  }

  GsaveKycProfileData_saveKycProfile_profileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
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
      _certifiedAt = $v.certifiedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsaveKycProfileData_saveKycProfile_profile other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsaveKycProfileData_saveKycProfile_profile;
  }

  @override
  void update(
      void Function(GsaveKycProfileData_saveKycProfile_profileBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GsaveKycProfileData_saveKycProfile_profile build() => _build();

  _$GsaveKycProfileData_saveKycProfile_profile _build() {
    final _$result = _$v ??
        new _$GsaveKycProfileData_saveKycProfile_profile._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GsaveKycProfileData_saveKycProfile_profile', 'G__typename'),
            accountType: accountType,
            operatingCountry: operatingCountry,
            companyName: companyName,
            registrationCountry: registrationCountry,
            registrationNumber: registrationNumber,
            legalRepName: legalRepName,
            legalRepRole: legalRepRole,
            legalRepPhone: legalRepPhone,
            legalRepEmail: legalRepEmail,
            headquartersAddress: headquartersAddress,
            certifiedAt: certifiedAt);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
