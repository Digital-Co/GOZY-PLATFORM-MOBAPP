// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/base_listing_info_fragment.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'owner_catalog.data.gql.g.dart';

abstract class GgetOwnerCatalogData
    implements Built<GgetOwnerCatalogData, GgetOwnerCatalogDataBuilder> {
  GgetOwnerCatalogData._();

  factory GgetOwnerCatalogData(
          [void Function(GgetOwnerCatalogDataBuilder b) updates]) =
      _$GgetOwnerCatalogData;

  static void _initializeBuilder(GgetOwnerCatalogDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetOwnerCatalogData_showUserProfile? get showUserProfile;
  GgetOwnerCatalogData_getOwnerCatalog? get getOwnerCatalog;
  static Serializer<GgetOwnerCatalogData> get serializer =>
      _$ggetOwnerCatalogDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_showUserProfile
    implements
        Built<GgetOwnerCatalogData_showUserProfile,
            GgetOwnerCatalogData_showUserProfileBuilder> {
  GgetOwnerCatalogData_showUserProfile._();

  factory GgetOwnerCatalogData_showUserProfile(
      [void Function(GgetOwnerCatalogData_showUserProfileBuilder b)
          updates]) = _$GgetOwnerCatalogData_showUserProfile;

  static void _initializeBuilder(
          GgetOwnerCatalogData_showUserProfileBuilder b) =>
      b..G__typename = 'ShowUserProfileCommon';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetOwnerCatalogData_showUserProfile_results? get results;
  int? get status;
  static Serializer<GgetOwnerCatalogData_showUserProfile> get serializer =>
      _$ggetOwnerCatalogDataShowUserProfileSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_showUserProfile.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_showUserProfile? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_showUserProfile.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_showUserProfile_results
    implements
        Built<GgetOwnerCatalogData_showUserProfile_results,
            GgetOwnerCatalogData_showUserProfile_resultsBuilder> {
  GgetOwnerCatalogData_showUserProfile_results._();

  factory GgetOwnerCatalogData_showUserProfile_results(
      [void Function(GgetOwnerCatalogData_showUserProfile_resultsBuilder b)
          updates]) = _$GgetOwnerCatalogData_showUserProfile_results;

  static void _initializeBuilder(
          GgetOwnerCatalogData_showUserProfile_resultsBuilder b) =>
      b..G__typename = 'ShowUserProfile';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get profileId;
  String? get firstName;
  String? get picture;
  static Serializer<GgetOwnerCatalogData_showUserProfile_results>
      get serializer => _$ggetOwnerCatalogDataShowUserProfileResultsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_showUserProfile_results.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_showUserProfile_results? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_showUserProfile_results.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog,
            GgetOwnerCatalogData_getOwnerCatalogBuilder> {
  GgetOwnerCatalogData_getOwnerCatalog._();

  factory GgetOwnerCatalogData_getOwnerCatalog(
      [void Function(GgetOwnerCatalogData_getOwnerCatalogBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalogBuilder b) =>
      b..G__typename = 'AllList';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GgetOwnerCatalogData_getOwnerCatalog_results?>? get results;
  int? get status;
  String? get errorMessage;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog> get serializer =>
      _$ggetOwnerCatalogDataGetOwnerCatalogSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results,
            GgetOwnerCatalogData_getOwnerCatalog_resultsBuilder>,
        _i2.GviewListingShortFragment {
  GgetOwnerCatalogData_getOwnerCatalog_results._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results(
      [void Function(GgetOwnerCatalogData_getOwnerCatalog_resultsBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_resultsBuilder b) =>
      b..G__typename = 'ShowListing';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get userId;
  @override
  String? get title;
  @override
  String? get transmission;
  @override
  bool? get wishListStatus;
  @override
  String? get carType;
  @override
  int? get reviewsStarRating;
  @override
  int? get reviewsCount;
  @override
  String? get bookingType;
  @override
  bool? get isListOwner;
  @override
  int? get coverPhoto;
  @override
  double? get lat;
  @override
  BuiltList<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle?>?
      get dynamicListingTitle;
  @override
  BuiltList<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription?>?
      get dynamicListingDescription;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle?
      get dynamicListTitle;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription?
      get dynamicListDescription;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType?
      get dynamicCarType;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake? get dynamicmake;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel? get dynamicModel;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear? get dynamicYear;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer?
      get dynamicOdometer;
  @override
  BuiltList<GgetOwnerCatalogData_getOwnerCatalog_results_carRules?>?
      get carRules;
  @override
  BuiltList<GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures?>?
      get carFeatures;
  @override
  double? get lng;
  @override
  String? get listPhotoName;
  @override
  BuiltList<GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos?>?
      get listPhotos;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_listingData? get listingData;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results>
      get serializer => _$ggetOwnerCatalogDataGetOwnerCatalogResultsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitleBuilder>,
        _i2.GviewListingShortFragment_dynamicListingTitle {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitleBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitleBuilder
              b) =>
      b..G__typename = 'DynamicListTitleType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get language;
  @override
  String? get listTitle;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicListingTitleSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingTitle
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription
    implements
        Built<
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescriptionBuilder>,
        _i2.GviewListingShortFragment_dynamicListingDescription {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescriptionBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescriptionBuilder
              b) =>
      b..G__typename = 'DynamicListDescriptionType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get language;
  @override
  String? get listDescription;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicListingDescriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListingDescription
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitleBuilder>,
        _i2.GviewListingShortFragment_dynamicListTitle {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitleBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitleBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicListTitleSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListTitle
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription
    implements
        Built<
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescriptionBuilder>,
        _i2.GviewListingShortFragment_dynamicListDescription {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescriptionBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescriptionBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicListDescriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicListDescription
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarTypeBuilder>,
        _i2.GviewListingShortFragment_dynamicCarType {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarTypeBuilder
                  b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarTypeBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicCarTypeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicCarType.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmakeBuilder>,
        _i2.GviewListingShortFragment_dynamicmake {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmakeBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmakeBuilder b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicmakeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicmake.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModelBuilder>,
        _i2.GviewListingShortFragment_dynamicModel {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModelBuilder
                  b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModelBuilder b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicModelSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicModel.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYearBuilder>,
        _i2.GviewListingShortFragment_dynamicYear {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYearBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYearBuilder b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicYearSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicYear.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer,
            GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometerBuilder>,
        _i2.GviewListingShortFragment_dynamicOdometer {
  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometerBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometerBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsDynamicOdometerSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_dynamicOdometer.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_carRules
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_carRules,
            GgetOwnerCatalogData_getOwnerCatalog_results_carRulesBuilder>,
        _i2.GviewListingShortFragment_carRules {
  GgetOwnerCatalogData_getOwnerCatalog_results_carRules._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_carRules(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_carRulesBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_carRules;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_carRulesBuilder b) =>
      b..G__typename = 'allListSettingTypes';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName?
      get dynamicItemName;
  @override
  int? get id;
  @override
  String? get itemName;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_carRules>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsCarRulesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carRules.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_carRules? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carRules.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName
    implements
        Built<
            GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName,
            GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemNameBuilder>,
        _i2.GviewListingShortFragment_carRules_dynamicItemName {
  GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemNameBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemNameBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsCarRulesDynamicItemNameSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_carRules_dynamicItemName
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures,
            GgetOwnerCatalogData_getOwnerCatalog_results_carFeaturesBuilder>,
        _i2.GviewListingShortFragment_carFeatures {
  GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_carFeaturesBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_carFeaturesBuilder b) =>
      b..G__typename = 'allListSettingTypes';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName?
      get dynamicItemName;
  @override
  int? get id;
  @override
  String? get itemName;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsCarFeaturesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName
    implements
        Built<
            GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName,
            GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemNameBuilder>,
        _i2.GviewListingShortFragment_carFeatures_dynamicItemName {
  GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName(
          [void Function(
                  GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemNameBuilder
                      b)
              updates]) =
      _$GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemNameBuilder
              b) =>
      b..G__typename = 'DynamicListTitleObjectType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get en;
  @override
  String? get ar;
  @override
  String? get es;
  @override
  String? get fr;
  @override
  String? get it;
  @override
  String? get pt;
  static Serializer<
          GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsCarFeaturesDynamicItemNameSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetOwnerCatalogData_getOwnerCatalog_results_carFeatures_dynamicItemName
                .serializer,
            json,
          );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos,
            GgetOwnerCatalogData_getOwnerCatalog_results_listPhotosBuilder>,
        _i2.GviewListingShortFragment_listPhotos {
  GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_listPhotosBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_listPhotosBuilder b) =>
      b..G__typename = 'listPhotosData';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get name;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsListPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_listPhotos.serializer,
        json,
      );
}

abstract class GgetOwnerCatalogData_getOwnerCatalog_results_listingData
    implements
        Built<GgetOwnerCatalogData_getOwnerCatalog_results_listingData,
            GgetOwnerCatalogData_getOwnerCatalog_results_listingDataBuilder>,
        _i2.GviewListingShortFragment_listingData {
  GgetOwnerCatalogData_getOwnerCatalog_results_listingData._();

  factory GgetOwnerCatalogData_getOwnerCatalog_results_listingData(
      [void Function(
              GgetOwnerCatalogData_getOwnerCatalog_results_listingDataBuilder b)
          updates]) = _$GgetOwnerCatalogData_getOwnerCatalog_results_listingData;

  static void _initializeBuilder(
          GgetOwnerCatalogData_getOwnerCatalog_results_listingDataBuilder b) =>
      b..G__typename = 'listingData';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  double? get basePrice;
  @override
  String? get currency;
  @override
  double? get weeklyDiscount;
  @override
  double? get monthlyDiscount;
  static Serializer<GgetOwnerCatalogData_getOwnerCatalog_results_listingData>
      get serializer =>
          _$ggetOwnerCatalogDataGetOwnerCatalogResultsListingDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_listingData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetOwnerCatalogData_getOwnerCatalog_results_listingData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetOwnerCatalogData_getOwnerCatalog_results_listingData.serializer,
        json,
      );
}
