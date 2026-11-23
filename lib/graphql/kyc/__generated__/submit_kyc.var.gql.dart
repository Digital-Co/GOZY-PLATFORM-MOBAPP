// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'submit_kyc.var.gql.g.dart';

abstract class GsubmitKycVars
    implements Built<GsubmitKycVars, GsubmitKycVarsBuilder> {
  GsubmitKycVars._();

  factory GsubmitKycVars([void Function(GsubmitKycVarsBuilder b) updates]) =
      _$GsubmitKycVars;

  String get audience;
  static Serializer<GsubmitKycVars> get serializer =>
      _$gsubmitKycVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitKycVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitKycVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitKycVars.serializer,
        json,
      );
}
