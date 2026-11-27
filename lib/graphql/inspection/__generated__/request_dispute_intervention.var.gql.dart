// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'request_dispute_intervention.var.gql.g.dart';

abstract class GrequestDisputeInterventionVars
    implements
        Built<GrequestDisputeInterventionVars,
            GrequestDisputeInterventionVarsBuilder> {
  GrequestDisputeInterventionVars._();

  factory GrequestDisputeInterventionVars(
          [void Function(GrequestDisputeInterventionVarsBuilder b) updates]) =
      _$GrequestDisputeInterventionVars;

  int get disputeId;
  int? get version;
  String? get comment;
  double? get claimAmount;
  static Serializer<GrequestDisputeInterventionVars> get serializer =>
      _$grequestDisputeInterventionVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestDisputeInterventionVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestDisputeInterventionVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestDisputeInterventionVars.serializer,
        json,
      );
}
