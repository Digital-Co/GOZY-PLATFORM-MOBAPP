// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_birth_date.var.gql.g.dart';

abstract class GsaveBirthDateVars
    implements Built<GsaveBirthDateVars, GsaveBirthDateVarsBuilder> {
  GsaveBirthDateVars._();

  factory GsaveBirthDateVars(
          [void Function(GsaveBirthDateVarsBuilder b) updates]) =
      _$GsaveBirthDateVars;

  String get birthDate;
  static Serializer<GsaveBirthDateVars> get serializer =>
      _$gsaveBirthDateVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveBirthDateVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveBirthDateVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveBirthDateVars.serializer,
        json,
      );
}
