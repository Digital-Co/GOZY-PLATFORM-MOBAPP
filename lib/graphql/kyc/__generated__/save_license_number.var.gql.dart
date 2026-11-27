// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_license_number.var.gql.g.dart';

abstract class GsaveLicenseNumberVars
    implements Built<GsaveLicenseNumberVars, GsaveLicenseNumberVarsBuilder> {
  GsaveLicenseNumberVars._();

  factory GsaveLicenseNumberVars(
          [void Function(GsaveLicenseNumberVarsBuilder b) updates]) =
      _$GsaveLicenseNumberVars;

  String get documentNumber;
  static Serializer<GsaveLicenseNumberVars> get serializer =>
      _$gsaveLicenseNumberVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveLicenseNumberVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveLicenseNumberVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveLicenseNumberVars.serializer,
        json,
      );
}
