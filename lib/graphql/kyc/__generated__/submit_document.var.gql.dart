// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'submit_document.var.gql.g.dart';

abstract class GsubmitDocumentVars
    implements Built<GsubmitDocumentVars, GsubmitDocumentVarsBuilder> {
  GsubmitDocumentVars._();

  factory GsubmitDocumentVars(
          [void Function(GsubmitDocumentVarsBuilder b) updates]) =
      _$GsubmitDocumentVars;

  String get typeCode;
  int? get listId;
  String get fileName;
  String? get expiresAt;
  String? get customLabel;
  String? get issuingCountry;
  String? get documentNumber;
  String? get birthDate;
  static Serializer<GsubmitDocumentVars> get serializer =>
      _$gsubmitDocumentVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitDocumentVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitDocumentVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitDocumentVars.serializer,
        json,
      );
}
