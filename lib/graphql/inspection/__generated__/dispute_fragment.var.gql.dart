// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'dispute_fragment.var.gql.g.dart';

abstract class GdisputeFragmentVars
    implements Built<GdisputeFragmentVars, GdisputeFragmentVarsBuilder> {
  GdisputeFragmentVars._();

  factory GdisputeFragmentVars(
          [void Function(GdisputeFragmentVarsBuilder b) updates]) =
      _$GdisputeFragmentVars;

  static Serializer<GdisputeFragmentVars> get serializer =>
      _$gdisputeFragmentVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GdisputeFragmentVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GdisputeFragmentVars.serializer,
        json,
      );
}
