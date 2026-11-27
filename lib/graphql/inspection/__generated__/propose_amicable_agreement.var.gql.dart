// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'propose_amicable_agreement.var.gql.g.dart';

abstract class GproposeAmicableAgreementVars
    implements
        Built<GproposeAmicableAgreementVars,
            GproposeAmicableAgreementVarsBuilder> {
  GproposeAmicableAgreementVars._();

  factory GproposeAmicableAgreementVars(
          [void Function(GproposeAmicableAgreementVarsBuilder b) updates]) =
      _$GproposeAmicableAgreementVars;

  int get disputeId;
  int? get version;
  static Serializer<GproposeAmicableAgreementVars> get serializer =>
      _$gproposeAmicableAgreementVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GproposeAmicableAgreementVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GproposeAmicableAgreementVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GproposeAmicableAgreementVars.serializer,
        json,
      );
}
