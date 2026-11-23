// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'request_inspection_changes.var.gql.g.dart';

abstract class GrequestInspectionChangesVars
    implements
        Built<GrequestInspectionChangesVars,
            GrequestInspectionChangesVarsBuilder> {
  GrequestInspectionChangesVars._();

  factory GrequestInspectionChangesVars(
          [void Function(GrequestInspectionChangesVarsBuilder b) updates]) =
      _$GrequestInspectionChangesVars;

  int get reservationId;
  String get type;
  int get version;
  String? get comment;
  static Serializer<GrequestInspectionChangesVars> get serializer =>
      _$grequestInspectionChangesVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GrequestInspectionChangesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GrequestInspectionChangesVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GrequestInspectionChangesVars.serializer,
        json,
      );
}
