// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:gozy/graphql/kyc/__generated__/replace_document.ast.gql.dart'
    as _i5;
import 'package:gozy/graphql/kyc/__generated__/replace_document.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/kyc/__generated__/replace_document.var.gql.dart'
    as _i3;
import 'package:gql_exec/gql_exec.dart' as _i4;

part 'replace_document.req.gql.g.dart';

abstract class GreplaceDocumentReq
    implements
        Built<GreplaceDocumentReq, GreplaceDocumentReqBuilder>,
        _i1
        .OperationRequest<_i2.GreplaceDocumentData, _i3.GreplaceDocumentVars> {
  GreplaceDocumentReq._();

  factory GreplaceDocumentReq(
          [void Function(GreplaceDocumentReqBuilder b) updates]) =
      _$GreplaceDocumentReq;

  static void _initializeBuilder(GreplaceDocumentReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'replaceDocument',
    )
    ..executeOnListen = true;

  @override
  _i3.GreplaceDocumentVars get vars;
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
  _i2.GreplaceDocumentData? Function(
    _i2.GreplaceDocumentData?,
    _i2.GreplaceDocumentData?,
  )? get updateResult;
  @override
  _i2.GreplaceDocumentData? get optimisticResponse;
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
  _i2.GreplaceDocumentData? parseData(Map<String, dynamic> json) =>
      _i2.GreplaceDocumentData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GreplaceDocumentData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GreplaceDocumentData, _i3.GreplaceDocumentVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GreplaceDocumentReq> get serializer =>
      _$greplaceDocumentReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GreplaceDocumentReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GreplaceDocumentReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GreplaceDocumentReq.serializer,
        json,
      );
}
