// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_kyc_profile.var.gql.g.dart';

abstract class GsaveKycProfileVars
    implements Built<GsaveKycProfileVars, GsaveKycProfileVarsBuilder> {
  GsaveKycProfileVars._();

  factory GsaveKycProfileVars(
          [void Function(GsaveKycProfileVarsBuilder b) updates]) =
      _$GsaveKycProfileVars;

  String get accountType;
  String? get operatingCountry;
  String? get companyName;
  String? get registrationCountry;
  String? get registrationNumber;
  String? get legalRepName;
  String? get legalRepRole;
  String? get legalRepPhone;
  String? get legalRepEmail;
  String? get headquartersAddress;
  bool? get certified;
  static Serializer<GsaveKycProfileVars> get serializer =>
      _$gsaveKycProfileVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveKycProfileVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveKycProfileVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveKycProfileVars.serializer,
        json,
      );
}
