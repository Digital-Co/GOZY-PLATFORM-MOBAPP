// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'submit_document.data.gql.g.dart';

abstract class GsubmitDocumentData
    implements Built<GsubmitDocumentData, GsubmitDocumentDataBuilder> {
  GsubmitDocumentData._();

  factory GsubmitDocumentData(
          [void Function(GsubmitDocumentDataBuilder b) updates]) =
      _$GsubmitDocumentData;

  static void _initializeBuilder(GsubmitDocumentDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsubmitDocumentData_submitDocument? get submitDocument;
  static Serializer<GsubmitDocumentData> get serializer =>
      _$gsubmitDocumentDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitDocumentData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitDocumentData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitDocumentData.serializer,
        json,
      );
}

abstract class GsubmitDocumentData_submitDocument
    implements
        Built<GsubmitDocumentData_submitDocument,
            GsubmitDocumentData_submitDocumentBuilder> {
  GsubmitDocumentData_submitDocument._();

  factory GsubmitDocumentData_submitDocument(
      [void Function(GsubmitDocumentData_submitDocumentBuilder b)
          updates]) = _$GsubmitDocumentData_submitDocument;

  static void _initializeBuilder(GsubmitDocumentData_submitDocumentBuilder b) =>
      b..G__typename = 'KycDocumentResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  GsubmitDocumentData_submitDocument_document? get document;
  static Serializer<GsubmitDocumentData_submitDocument> get serializer =>
      _$gsubmitDocumentDataSubmitDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitDocumentData_submitDocument.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitDocumentData_submitDocument? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitDocumentData_submitDocument.serializer,
        json,
      );
}

abstract class GsubmitDocumentData_submitDocument_document
    implements
        Built<GsubmitDocumentData_submitDocument_document,
            GsubmitDocumentData_submitDocument_documentBuilder> {
  GsubmitDocumentData_submitDocument_document._();

  factory GsubmitDocumentData_submitDocument_document(
      [void Function(GsubmitDocumentData_submitDocument_documentBuilder b)
          updates]) = _$GsubmitDocumentData_submitDocument_document;

  static void _initializeBuilder(
          GsubmitDocumentData_submitDocument_documentBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get typeCode;
  String? get status;
  String? get effectiveStatus;
  String? get expiresAt;
  int? get daysLeft;
  String? get createdAt;
  int? get replacesDocumentId;
  String? get documentNumber;
  String? get birthDate;
  bool? get needsNumber;
  bool? get needsBirthDate;
  static Serializer<GsubmitDocumentData_submitDocument_document>
      get serializer => _$gsubmitDocumentDataSubmitDocumentDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitDocumentData_submitDocument_document.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitDocumentData_submitDocument_document? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitDocumentData_submitDocument_document.serializer,
        json,
      );
}
