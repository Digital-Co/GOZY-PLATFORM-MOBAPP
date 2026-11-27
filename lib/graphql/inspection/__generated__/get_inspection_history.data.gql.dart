// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_inspection_history.data.gql.g.dart';

abstract class GgetInspectionHistoryData
    implements
        Built<GgetInspectionHistoryData, GgetInspectionHistoryDataBuilder> {
  GgetInspectionHistoryData._();

  factory GgetInspectionHistoryData(
          [void Function(GgetInspectionHistoryDataBuilder b) updates]) =
      _$GgetInspectionHistoryData;

  static void _initializeBuilder(GgetInspectionHistoryDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetInspectionHistoryData_getInspectionHistory? get getInspectionHistory;
  static Serializer<GgetInspectionHistoryData> get serializer =>
      _$ggetInspectionHistoryDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionHistoryData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionHistoryData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionHistoryData.serializer,
        json,
      );
}

abstract class GgetInspectionHistoryData_getInspectionHistory
    implements
        Built<GgetInspectionHistoryData_getInspectionHistory,
            GgetInspectionHistoryData_getInspectionHistoryBuilder> {
  GgetInspectionHistoryData_getInspectionHistory._();

  factory GgetInspectionHistoryData_getInspectionHistory(
      [void Function(GgetInspectionHistoryData_getInspectionHistoryBuilder b)
          updates]) = _$GgetInspectionHistoryData_getInspectionHistory;

  static void _initializeBuilder(
          GgetInspectionHistoryData_getInspectionHistoryBuilder b) =>
      b..G__typename = 'InspectionHistoryResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get status;
  String? get errorMessage;
  BuiltList<GgetInspectionHistoryData_getInspectionHistory_results?>?
      get results;
  static Serializer<GgetInspectionHistoryData_getInspectionHistory>
      get serializer =>
          _$ggetInspectionHistoryDataGetInspectionHistorySerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionHistoryData_getInspectionHistory.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionHistoryData_getInspectionHistory? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionHistoryData_getInspectionHistory.serializer,
        json,
      );
}

abstract class GgetInspectionHistoryData_getInspectionHistory_results
    implements
        Built<GgetInspectionHistoryData_getInspectionHistory_results,
            GgetInspectionHistoryData_getInspectionHistory_resultsBuilder> {
  GgetInspectionHistoryData_getInspectionHistory_results._();

  factory GgetInspectionHistoryData_getInspectionHistory_results(
      [void Function(
              GgetInspectionHistoryData_getInspectionHistory_resultsBuilder b)
          updates]) = _$GgetInspectionHistoryData_getInspectionHistory_results;

  static void _initializeBuilder(
          GgetInspectionHistoryData_getInspectionHistory_resultsBuilder b) =>
      b..G__typename = 'InspectionHistoryEntry';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  int? get reservationId;
  int? get inspectionId;
  String? get inspectionType;
  int? get disputeId;
  String? get action;
  String? get actorId;
  String? get actorName;
  String? get actorRole;
  String? get comment;
  int? get version;
  String? get createdAt;
  BuiltList<GgetInspectionHistoryData_getInspectionHistory_results_changes?>?
      get changes;
  static Serializer<GgetInspectionHistoryData_getInspectionHistory_results>
      get serializer =>
          _$ggetInspectionHistoryDataGetInspectionHistoryResultsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionHistoryData_getInspectionHistory_results.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionHistoryData_getInspectionHistory_results? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetInspectionHistoryData_getInspectionHistory_results.serializer,
        json,
      );
}

abstract class GgetInspectionHistoryData_getInspectionHistory_results_changes
    implements
        Built<GgetInspectionHistoryData_getInspectionHistory_results_changes,
            GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder> {
  GgetInspectionHistoryData_getInspectionHistory_results_changes._();

  factory GgetInspectionHistoryData_getInspectionHistory_results_changes(
          [void Function(
                  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder
                      b)
              updates]) =
      _$GgetInspectionHistoryData_getInspectionHistory_results_changes;

  static void _initializeBuilder(
          GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder
              b) =>
      b..G__typename = 'InspectionHistoryChange';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get field;
  String? get oldValue;
  String? get newValue;
  static Serializer<
          GgetInspectionHistoryData_getInspectionHistory_results_changes>
      get serializer =>
          _$ggetInspectionHistoryDataGetInspectionHistoryResultsChangesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetInspectionHistoryData_getInspectionHistory_results_changes
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetInspectionHistoryData_getInspectionHistory_results_changes?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetInspectionHistoryData_getInspectionHistory_results_changes
                .serializer,
            json,
          );
}
