// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_listing_documents.var.gql.g.dart';

abstract class GgetListingDocumentsVars
    implements
        Built<GgetListingDocumentsVars, GgetListingDocumentsVarsBuilder> {
  GgetListingDocumentsVars._();

  factory GgetListingDocumentsVars(
          [void Function(GgetListingDocumentsVarsBuilder b) updates]) =
      _$GgetListingDocumentsVars;

  int get listId;
  static Serializer<GgetListingDocumentsVars> get serializer =>
      _$ggetListingDocumentsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsVars.serializer,
        json,
      );
}
