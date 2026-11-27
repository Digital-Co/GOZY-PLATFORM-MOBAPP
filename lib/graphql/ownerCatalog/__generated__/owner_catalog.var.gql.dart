// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'owner_catalog.var.gql.g.dart';

abstract class GgetOwnerCatalogVars
    implements Built<GgetOwnerCatalogVars, GgetOwnerCatalogVarsBuilder> {
  GgetOwnerCatalogVars._();

  factory GgetOwnerCatalogVars(
          [void Function(GgetOwnerCatalogVarsBuilder b) updates]) =
      _$GgetOwnerCatalogVars;

  int get profileId;
  static Serializer<GgetOwnerCatalogVars> get serializer =>
      _$ggetOwnerCatalogVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogVars.serializer,
        json,
      );
}
