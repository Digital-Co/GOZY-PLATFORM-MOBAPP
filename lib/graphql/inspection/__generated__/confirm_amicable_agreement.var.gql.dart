// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'confirm_amicable_agreement.var.gql.g.dart';

abstract class GconfirmAmicableAgreementVars
    implements
        Built<GconfirmAmicableAgreementVars,
            GconfirmAmicableAgreementVarsBuilder> {
  GconfirmAmicableAgreementVars._();

  factory GconfirmAmicableAgreementVars(
          [void Function(GconfirmAmicableAgreementVarsBuilder b) updates]) =
      _$GconfirmAmicableAgreementVars;

  int get disputeId;
  int? get version;
  static Serializer<GconfirmAmicableAgreementVars> get serializer =>
      _$gconfirmAmicableAgreementVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GconfirmAmicableAgreementVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GconfirmAmicableAgreementVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GconfirmAmicableAgreementVars.serializer,
        json,
      );
}
