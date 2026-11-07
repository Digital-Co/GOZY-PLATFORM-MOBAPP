// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_kyc_profile.data.gql.g.dart';

abstract class GsaveKycProfileData
    implements Built<GsaveKycProfileData, GsaveKycProfileDataBuilder> {
  GsaveKycProfileData._();

  factory GsaveKycProfileData(
          [void Function(GsaveKycProfileDataBuilder b) updates]) =
      _$GsaveKycProfileData;

  static void _initializeBuilder(GsaveKycProfileDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsaveKycProfileData_saveKycProfile? get saveKycProfile;
  static Serializer<GsaveKycProfileData> get serializer =>
      _$gsaveKycProfileDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveKycProfileData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveKycProfileData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveKycProfileData.serializer,
        json,
      );
}

abstract class GsaveKycProfileData_saveKycProfile
    implements
        Built<GsaveKycProfileData_saveKycProfile,
            GsaveKycProfileData_saveKycProfileBuilder> {
  GsaveKycProfileData_saveKycProfile._();

  factory GsaveKycProfileData_saveKycProfile(
      [void Function(GsaveKycProfileData_saveKycProfileBuilder b)
          updates]) = _$GsaveKycProfileData_saveKycProfile;

  static void _initializeBuilder(GsaveKycProfileData_saveKycProfileBuilder b) =>
      b..G__typename = 'KycProfileResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  GsaveKycProfileData_saveKycProfile_profile? get profile;
  static Serializer<GsaveKycProfileData_saveKycProfile> get serializer =>
      _$gsaveKycProfileDataSaveKycProfileSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveKycProfileData_saveKycProfile.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveKycProfileData_saveKycProfile? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveKycProfileData_saveKycProfile.serializer,
        json,
      );
}

abstract class GsaveKycProfileData_saveKycProfile_profile
    implements
        Built<GsaveKycProfileData_saveKycProfile_profile,
            GsaveKycProfileData_saveKycProfile_profileBuilder> {
  GsaveKycProfileData_saveKycProfile_profile._();

  factory GsaveKycProfileData_saveKycProfile_profile(
      [void Function(GsaveKycProfileData_saveKycProfile_profileBuilder b)
          updates]) = _$GsaveKycProfileData_saveKycProfile_profile;

  static void _initializeBuilder(
          GsaveKycProfileData_saveKycProfile_profileBuilder b) =>
      b..G__typename = 'KycProfile';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get accountType;
  String? get operatingCountry;
  String? get companyName;
  String? get registrationCountry;
  String? get registrationNumber;
  String? get legalRepName;
  String? get legalRepRole;
  String? get legalRepPhone;
  String? get legalRepEmail;
  String? get headquartersAddress;
  String? get certifiedAt;
  static Serializer<GsaveKycProfileData_saveKycProfile_profile>
      get serializer => _$gsaveKycProfileDataSaveKycProfileProfileSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveKycProfileData_saveKycProfile_profile.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveKycProfileData_saveKycProfile_profile? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveKycProfileData_saveKycProfile_profile.serializer,
        json,
      );
}
