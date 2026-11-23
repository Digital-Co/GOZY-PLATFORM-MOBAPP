// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'replace_document.data.gql.g.dart';

abstract class GreplaceDocumentData
    implements Built<GreplaceDocumentData, GreplaceDocumentDataBuilder> {
  GreplaceDocumentData._();

  factory GreplaceDocumentData(
          [void Function(GreplaceDocumentDataBuilder b) updates]) =
      _$GreplaceDocumentData;

  static void _initializeBuilder(GreplaceDocumentDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GreplaceDocumentData_replaceDocument? get replaceDocument;
  static Serializer<GreplaceDocumentData> get serializer =>
      _$greplaceDocumentDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GreplaceDocumentData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GreplaceDocumentData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GreplaceDocumentData.serializer,
        json,
      );
}

abstract class GreplaceDocumentData_replaceDocument
    implements
        Built<GreplaceDocumentData_replaceDocument,
            GreplaceDocumentData_replaceDocumentBuilder> {
  GreplaceDocumentData_replaceDocument._();

  factory GreplaceDocumentData_replaceDocument(
      [void Function(GreplaceDocumentData_replaceDocumentBuilder b)
          updates]) = _$GreplaceDocumentData_replaceDocument;

  static void _initializeBuilder(
          GreplaceDocumentData_replaceDocumentBuilder b) =>
      b..G__typename = 'KycDocumentResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  GreplaceDocumentData_replaceDocument_document? get document;
  static Serializer<GreplaceDocumentData_replaceDocument> get serializer =>
      _$greplaceDocumentDataReplaceDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GreplaceDocumentData_replaceDocument.serializer,
        this,
      ) as Map<String, dynamic>);

  static GreplaceDocumentData_replaceDocument? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GreplaceDocumentData_replaceDocument.serializer,
        json,
      );
}

abstract class GreplaceDocumentData_replaceDocument_document
    implements
        Built<GreplaceDocumentData_replaceDocument_document,
            GreplaceDocumentData_replaceDocument_documentBuilder> {
  GreplaceDocumentData_replaceDocument_document._();

  factory GreplaceDocumentData_replaceDocument_document(
      [void Function(GreplaceDocumentData_replaceDocument_documentBuilder b)
          updates]) = _$GreplaceDocumentData_replaceDocument_document;

  static void _initializeBuilder(
          GreplaceDocumentData_replaceDocument_documentBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get status;
  String? get effectiveStatus;
  String? get expiresAt;
  int? get daysLeft;
  int? get replacesDocumentId;
  String? get documentNumber;
  String? get birthDate;
  bool? get needsNumber;
  bool? get needsBirthDate;
  static Serializer<GreplaceDocumentData_replaceDocument_document>
      get serializer => _$greplaceDocumentDataReplaceDocumentDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GreplaceDocumentData_replaceDocument_document.serializer,
        this,
      ) as Map<String, dynamic>);

  static GreplaceDocumentData_replaceDocument_document? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GreplaceDocumentData_replaceDocument_document.serializer,
        json,
      );
}
