// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_my_kyc.var.gql.g.dart';

abstract class GgetMyKycVars
    implements Built<GgetMyKycVars, GgetMyKycVarsBuilder> {
  GgetMyKycVars._();

  factory GgetMyKycVars([void Function(GgetMyKycVarsBuilder b) updates]) =
      _$GgetMyKycVars;

  String get audience;
  static Serializer<GgetMyKycVars> get serializer => _$ggetMyKycVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycVars.serializer,
        json,
      );
}
