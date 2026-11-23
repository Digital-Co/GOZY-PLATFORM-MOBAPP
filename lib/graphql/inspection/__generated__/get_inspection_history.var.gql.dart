// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_inspection_history.var.gql.g.dart';

abstract class GgetInspectionHistoryVars
    implements
        Built<GgetInspectionHistoryVars, GgetInspectionHistoryVarsBuilder> {
  GgetInspectionHistoryVars._();

  factory GgetInspectionHistoryVars(
          [void Function(GgetInspectionHistoryVarsBuilder b) updates]) =
      _$GgetInspectionHistoryVars;

  int get reservationId;
  static Serializer<GgetInspectionHistoryVars> get serializer =>
      _$ggetInspectionHistoryVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionHistoryVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionHistoryVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionHistoryVars.serializer,
        json,
      );
}
