// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'replace_document.var.gql.g.dart';

abstract class GreplaceDocumentVars
    implements Built<GreplaceDocumentVars, GreplaceDocumentVarsBuilder> {
  GreplaceDocumentVars._();

  factory GreplaceDocumentVars(
          [void Function(GreplaceDocumentVarsBuilder b) updates]) =
      _$GreplaceDocumentVars;

  int get documentId;
  String get fileName;
  String? get expiresAt;
  String? get documentNumber;
  String? get birthDate;
  static Serializer<GreplaceDocumentVars> get serializer =>
      _$greplaceDocumentVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GreplaceDocumentVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GreplaceDocumentVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GreplaceDocumentVars.serializer,
        json,
      );
}
