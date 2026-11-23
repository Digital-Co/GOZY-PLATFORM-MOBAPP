// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:gozy/graphql/inspection/__generated__/confirm_amicable_agreement.ast.gql.dart'
    as _i5;
import 'package:gozy/graphql/inspection/__generated__/confirm_amicable_agreement.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/inspection/__generated__/confirm_amicable_agreement.var.gql.dart'
    as _i3;
import 'package:gql_exec/gql_exec.dart' as _i4;

part 'confirm_amicable_agreement.req.gql.g.dart';

abstract class GconfirmAmicableAgreementReq
    implements
        Built<GconfirmAmicableAgreementReq,
            GconfirmAmicableAgreementReqBuilder>,
        _i1.OperationRequest<_i2.GconfirmAmicableAgreementData,
            _i3.GconfirmAmicableAgreementVars> {
  GconfirmAmicableAgreementReq._();

  factory GconfirmAmicableAgreementReq(
          [void Function(GconfirmAmicableAgreementReqBuilder b) updates]) =
      _$GconfirmAmicableAgreementReq;

  static void _initializeBuilder(GconfirmAmicableAgreementReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'confirmAmicableAgreement',
    )
    ..executeOnListen = true;

  @override
  _i3.GconfirmAmicableAgreementVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GconfirmAmicableAgreementData? Function(
    _i2.GconfirmAmicableAgreementData?,
    _i2.GconfirmAmicableAgreementData?,
  )? get updateResult;
  @override
  _i2.GconfirmAmicableAgreementData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GconfirmAmicableAgreementData? parseData(Map<String, dynamic> json) =>
      _i2.GconfirmAmicableAgreementData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GconfirmAmicableAgreementData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GconfirmAmicableAgreementData,
      _i3.GconfirmAmicableAgreementVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GconfirmAmicableAgreementReq> get serializer =>
      _$gconfirmAmicableAgreementReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GconfirmAmicableAgreementReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GconfirmAmicableAgreementReq.serializer,
        json,
      );
}
