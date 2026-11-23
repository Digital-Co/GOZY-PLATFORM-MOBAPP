// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_birth_date.data.gql.g.dart';

abstract class GsaveBirthDateData
    implements Built<GsaveBirthDateData, GsaveBirthDateDataBuilder> {
  GsaveBirthDateData._();

  factory GsaveBirthDateData(
          [void Function(GsaveBirthDateDataBuilder b) updates]) =
      _$GsaveBirthDateData;

  static void _initializeBuilder(GsaveBirthDateDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsaveBirthDateData_saveBirthDate? get saveBirthDate;
  static Serializer<GsaveBirthDateData> get serializer =>
      _$gsaveBirthDateDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveBirthDateData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveBirthDateData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveBirthDateData.serializer,
        json,
      );
}

abstract class GsaveBirthDateData_saveBirthDate
    implements
        Built<GsaveBirthDateData_saveBirthDate,
            GsaveBirthDateData_saveBirthDateBuilder> {
  GsaveBirthDateData_saveBirthDate._();

  factory GsaveBirthDateData_saveBirthDate(
          [void Function(GsaveBirthDateData_saveBirthDateBuilder b) updates]) =
      _$GsaveBirthDateData_saveBirthDate;

  static void _initializeBuilder(GsaveBirthDateData_saveBirthDateBuilder b) =>
      b..G__typename = 'KycDocumentResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  GsaveBirthDateData_saveBirthDate_document? get document;
  static Serializer<GsaveBirthDateData_saveBirthDate> get serializer =>
      _$gsaveBirthDateDataSaveBirthDateSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveBirthDateData_saveBirthDate.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveBirthDateData_saveBirthDate? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveBirthDateData_saveBirthDate.serializer,
        json,
      );
}

abstract class GsaveBirthDateData_saveBirthDate_document
    implements
        Built<GsaveBirthDateData_saveBirthDate_document,
            GsaveBirthDateData_saveBirthDate_documentBuilder> {
  GsaveBirthDateData_saveBirthDate_document._();

  factory GsaveBirthDateData_saveBirthDate_document(
      [void Function(GsaveBirthDateData_saveBirthDate_documentBuilder b)
          updates]) = _$GsaveBirthDateData_saveBirthDate_document;

  static void _initializeBuilder(
          GsaveBirthDateData_saveBirthDate_documentBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get status;
  String? get effectiveStatus;
  String? get birthDate;
  bool? get needsBirthDate;
  static Serializer<GsaveBirthDateData_saveBirthDate_document> get serializer =>
      _$gsaveBirthDateDataSaveBirthDateDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveBirthDateData_saveBirthDate_document.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveBirthDateData_saveBirthDate_document? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveBirthDateData_saveBirthDate_document.serializer,
        json,
      );
}
