// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_reservation_tab.var.gql.g.dart';

abstract class GgetReservationTabVars
    implements Built<GgetReservationTabVars, GgetReservationTabVarsBuilder> {
  GgetReservationTabVars._();

  factory GgetReservationTabVars(
          [void Function(GgetReservationTabVarsBuilder b) updates]) =
      _$GgetReservationTabVars;

  String? get userType;
  String? get tab;
  int? get currentPage;
  int? get pageSize;
  int? get listId;
  String? get startDate;
  String? get endDate;
  String? get orderBy;
  String? get searchKey;
  static Serializer<GgetReservationTabVars> get serializer =>
      _$ggetReservationTabVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabVars.serializer,
        json,
      );
}
