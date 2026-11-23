// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'submit_kyc.data.gql.g.dart';

abstract class GsubmitKycData
    implements Built<GsubmitKycData, GsubmitKycDataBuilder> {
  GsubmitKycData._();

  factory GsubmitKycData([void Function(GsubmitKycDataBuilder b) updates]) =
      _$GsubmitKycData;

  static void _initializeBuilder(GsubmitKycDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GsubmitKycData_submitKyc? get submitKyc;
  static Serializer<GsubmitKycData> get serializer =>
      _$gsubmitKycDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitKycData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitKycData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitKycData.serializer,
        json,
      );
}

abstract class GsubmitKycData_submitKyc
    implements
        Built<GsubmitKycData_submitKyc, GsubmitKycData_submitKycBuilder> {
  GsubmitKycData_submitKyc._();

  factory GsubmitKycData_submitKyc(
          [void Function(GsubmitKycData_submitKycBuilder b) updates]) =
      _$GsubmitKycData_submitKyc;

  static void _initializeBuilder(GsubmitKycData_submitKycBuilder b) =>
      b..G__typename = 'KycResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  String? get audience;
  GsubmitKycData_submitKyc_state? get state;
  static Serializer<GsubmitKycData_submitKyc> get serializer =>
      _$gsubmitKycDataSubmitKycSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitKycData_submitKyc.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitKycData_submitKyc? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitKycData_submitKyc.serializer,
        json,
      );
}

abstract class GsubmitKycData_submitKyc_state
    implements
        Built<GsubmitKycData_submitKyc_state,
            GsubmitKycData_submitKyc_stateBuilder> {
  GsubmitKycData_submitKyc_state._();

  factory GsubmitKycData_submitKyc_state(
          [void Function(GsubmitKycData_submitKyc_stateBuilder b) updates]) =
      _$GsubmitKycData_submitKyc_state;

  static void _initializeBuilder(GsubmitKycData_submitKyc_stateBuilder b) =>
      b..G__typename = 'KycState';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get state;
  BuiltList<String?>? get missingTypeCodes;
  static Serializer<GsubmitKycData_submitKyc_state> get serializer =>
      _$gsubmitKycDataSubmitKycStateSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GsubmitKycData_submitKyc_state.serializer,
        this,
      ) as Map<String, dynamic>);

  static GsubmitKycData_submitKyc_state? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GsubmitKycData_submitKyc_state.serializer,
        json,
      );
}
