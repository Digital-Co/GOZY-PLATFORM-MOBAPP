// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.ast.gql.dart'
    as _i4;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/inspection/__generated__/dispute_fragment.var.gql.dart'
    as _i3;
import 'package:gql/ast.dart' as _i5;

part 'dispute_fragment.req.gql.g.dart';

abstract class GdisputeFragmentReq
    implements
        Built<GdisputeFragmentReq, GdisputeFragmentReqBuilder>,
        _i1
        .FragmentRequest<_i2.GdisputeFragmentData, _i3.GdisputeFragmentVars> {
  GdisputeFragmentReq._();

  factory GdisputeFragmentReq(
          [void Function(GdisputeFragmentReqBuilder b) updates]) =
      _$GdisputeFragmentReq;

  static void _initializeBuilder(GdisputeFragmentReqBuilder b) => b
    ..document = _i4.document
    ..fragmentName = 'disputeFragment';

  @override
  _i3.GdisputeFragmentVars get vars;
  @override
  _i5.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GdisputeFragmentData? parseData(Map<String, dynamic> json) =>
      _i2.GdisputeFragmentData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GdisputeFragmentData data) =>
      data.toJson();

  static Serializer<GdisputeFragmentReq> get serializer =>
      _$gdisputeFragmentReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GdisputeFragmentReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GdisputeFragmentReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GdisputeFragmentReq.serializer,
        json,
      );
}
