// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'save_license_number.data.gql.g.dart';

abstract class GsaveLicenseNumberData
    implements Built<GsaveLicenseNumberData, GsaveLicenseNumberDataBuilder> {
  GsaveLicenseNumberData._();

  factory GsaveLicenseNumberData(
          [void Function(GsaveLicenseNumberDataBuilder b) updates]) =
      _$GsaveLicenseNumberData;

  static void _initializeBuilder(GsaveLicenseNumberDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsaveLicenseNumberData_saveLicenseNumber? get saveLicenseNumber;
  static Serializer<GsaveLicenseNumberData> get serializer =>
      _$gsaveLicenseNumberDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveLicenseNumberData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveLicenseNumberData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveLicenseNumberData.serializer,
        json,
      );
}

abstract class GsaveLicenseNumberData_saveLicenseNumber
    implements
        Built<GsaveLicenseNumberData_saveLicenseNumber,
            GsaveLicenseNumberData_saveLicenseNumberBuilder> {
  GsaveLicenseNumberData_saveLicenseNumber._();

  factory GsaveLicenseNumberData_saveLicenseNumber(
      [void Function(GsaveLicenseNumberData_saveLicenseNumberBuilder b)
          updates]) = _$GsaveLicenseNumberData_saveLicenseNumber;

  static void _initializeBuilder(
          GsaveLicenseNumberData_saveLicenseNumberBuilder b) =>
      b..G__typename = 'KycDocumentResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  GsaveLicenseNumberData_saveLicenseNumber_document? get document;
  static Serializer<GsaveLicenseNumberData_saveLicenseNumber> get serializer =>
      _$gsaveLicenseNumberDataSaveLicenseNumberSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveLicenseNumberData_saveLicenseNumber.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveLicenseNumberData_saveLicenseNumber? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveLicenseNumberData_saveLicenseNumber.serializer,
        json,
      );
}

abstract class GsaveLicenseNumberData_saveLicenseNumber_document
    implements
        Built<GsaveLicenseNumberData_saveLicenseNumber_document,
            GsaveLicenseNumberData_saveLicenseNumber_documentBuilder> {
  GsaveLicenseNumberData_saveLicenseNumber_document._();

  factory GsaveLicenseNumberData_saveLicenseNumber_document(
      [void Function(GsaveLicenseNumberData_saveLicenseNumber_documentBuilder b)
          updates]) = _$GsaveLicenseNumberData_saveLicenseNumber_document;

  static void _initializeBuilder(
          GsaveLicenseNumberData_saveLicenseNumber_documentBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get status;
  String? get effectiveStatus;
  String? get documentNumber;
  bool? get needsNumber;
  static Serializer<GsaveLicenseNumberData_saveLicenseNumber_document>
      get serializer =>
          _$gsaveLicenseNumberDataSaveLicenseNumberDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsaveLicenseNumberData_saveLicenseNumber_document.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsaveLicenseNumberData_saveLicenseNumber_document? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsaveLicenseNumberData_saveLicenseNumber_document.serializer,
        json,
      );
}
