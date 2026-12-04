// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/base_listing_info_fragment.data.gql.dart'
    as _i5;
import 'package:gozy/graphql/__generated__/listing_data_fragment.data.gql.dart'
    as _i4;
import 'package:gozy/graphql/__generated__/listing_user_fragment.data.gql.dart'
    as _i6;
import 'package:gozy/graphql/__generated__/reservation_fragment.data.gql.dart'
    as _i2;
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;
import 'package:gozy/graphql/__generated__/thread_item_fragment.data.gql.dart'
    as _i10;
import 'package:gozy/graphql/__generated__/user_profile_fragment.data.gql.dart'
    as _i8;
import 'package:gozy/graphql/__generated__/user_verified_info_fragment.data.gql.dart'
    as _i7;
import 'package:gozy/graphql/inspection/__generated__/reservation_inspection_fragment.data.gql.dart'
    as _i3;
import 'package:gozy/graphql/listingOptions/__generated__/reservation_option_snapshot_fragment.data.gql.dart'
    as _i9;

part 'get_reservation_tab.data.gql.g.dart';

abstract class GgetReservationTabData
    implements Built<GgetReservationTabData, GgetReservationTabDataBuilder> {
  GgetReservationTabData._();

  factory GgetReservationTabData(
          [void Function(GgetReservationTabDataBuilder b) updates]) =
      _$GgetReservationTabData;

  static void _initializeBuilder(GgetReservationTabDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetReservationTabData_getAllReservation? get getAllReservation;
  static Serializer<GgetReservationTabData> get serializer =>
      _$ggetReservationTabDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation
    implements
        Built<GgetReservationTabData_getAllReservation,
            GgetReservationTabData_getAllReservationBuilder> {
  GgetReservationTabData_getAllReservation._();

  factory GgetReservationTabData_getAllReservation(
      [void Function(GgetReservationTabData_getAllReservationBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservationBuilder b) =>
      b..G__typename = 'AllReservation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get status;
  String? get errorMessage;
  String? get tab;
  int? get count;
  int? get totalCount;
  int? get currentPage;
  BuiltList<GgetReservationTabData_getAllReservation_result?>? get result;
  GgetReservationTabData_getAllReservation_tabCounts? get tabCounts;
  GgetReservationTabData_getAllReservation_summaryCounts? get summaryCounts;
  static Serializer<GgetReservationTabData_getAllReservation> get serializer =>
      _$ggetReservationTabDataGetAllReservationSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result
    implements
        Built<GgetReservationTabData_getAllReservation_result,
            GgetReservationTabData_getAllReservation_resultBuilder>,
        _i2.GreservationFragment,
        _i3.GreservationInspectionFragment {
  GgetReservationTabData_getAllReservation_result._();

  factory GgetReservationTabData_getAllReservation_result(
      [void Function(GgetReservationTabData_getAllReservation_resultBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation_result;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_resultBuilder b) =>
      b..G__typename = 'Reservation';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  int? get listId;
  @override
  int? get days;
  @override
  String? get listTitle;
  @override
  GgetReservationTabData_getAllReservation_result_cancellation?
      get cancellation;
  @override
  GgetReservationTabData_getAllReservation_result_listData? get listData;
  @override
  GgetReservationTabData_getAllReservation_result_hostTransaction?
      get hostTransaction;
  @override
  GgetReservationTabData_getAllReservation_result_hostData? get hostData;
  @override
  GgetReservationTabData_getAllReservation_result_guestData? get guestData;
  @override
  String? get checkIn;
  @override
  String? get checkOut;
  @override
  int? get guests;
  @override
  String? get message;
  @override
  double? get basePrice;
  @override
  double? get delivery;
  @override
  double? get optionsTotal;
  @override
  BuiltList<
          GgetReservationTabData_getAllReservation_result_reservationOptions?>?
      get reservationOptions;
  @override
  String? get currency;
  @override
  double? get discount;
  @override
  String? get discountType;
  @override
  double? get guestServiceFee;
  @override
  double? get hostServiceFee;
  @override
  double? get total;
  @override
  String? get promoCode;
  @override
  String? get promoCodeDescription;
  @override
  bool? get promoCodeType;
  @override
  int? get promoId;
  @override
  double? get promoDiscount;
  @override
  double? get totalWithGuestServiceFee;
  @override
  double? get totalWithoutSecurityFee;
  @override
  bool? get isSpecialPriceAssigned;
  @override
  int? get confirmationCode;
  @override
  String? get reservationState;
  @override
  String? get paymentState;
  @override
  int? get payoutId;
  @override
  bool? get isCancelEnabled;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  int? get count;
  @override
  String? get cardToken;
  @override
  GgetReservationTabData_getAllReservation_result_threadData? get threadData;
  @override
  int? get cancellationPolicy;
  @override
  double? get isSpecialPriceAverage;
  @override
  double? get dayDifference;
  @override
  double? get startTime;
  @override
  double? get endTime;
  @override
  String? get licenseNumber;
  @override
  String? get firstName;
  @override
  String? get middleName;
  @override
  String? get lastName;
  @override
  String? get dateOfBirth;
  @override
  String? get countryLabel;
  @override
  double? get securityDeposit;
  @override
  bool? get cancellationStatus;
  @override
  String? get claimStatus;
  @override
  double? get claimAmount;
  @override
  double? get claimPayout;
  @override
  double? get claimRefund;
  @override
  String? get claimReason;
  @override
  BuiltList<String?>? get claimImages;
  @override
  GgetReservationTabData_getAllReservation_result_cancellationDetails?
      get cancellationDetails;
  @override
  String? get claimRefundedAt;
  @override
  double? get actualEarnings;
  @override
  bool? get isClaimCancelStatus;
  @override
  String? get hostServiceFeeType;
  @override
  double? get hostServiceFeeValue;
  @override
  String? get bookingType;
  @override
  GgetReservationTabData_getAllReservation_result_completedTotal?
      get completedTotal;
  @override
  GgetReservationTabData_getAllReservation_result_futureTransactionTotal?
      get futureTransactionTotal;
  @override
  String? get inspectionStatus;
  @override
  String? get closureState;
  @override
  bool? get inspectionEnabled;
  @override
  GgetReservationTabData_getAllReservation_result_inspectionSteps?
      get inspectionSteps;
  static Serializer<GgetReservationTabData_getAllReservation_result>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_cancellation
    implements
        Built<GgetReservationTabData_getAllReservation_result_cancellation,
            GgetReservationTabData_getAllReservation_result_cancellationBuilder>,
        _i2.GreservationFragment_cancellation,
        _i4.GcancellationDataFragment {
  GgetReservationTabData_getAllReservation_result_cancellation._();

  factory GgetReservationTabData_getAllReservation_result_cancellation(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_cancellationBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_cancellation;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_cancellationBuilder
              b) =>
      b..G__typename = 'Cancellation';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get policyName;
  @override
  String? get policyContent;
  @override
  int? get priorDays;
  @override
  String? get subTitle;
  @override
  String? get subContent;
  @override
  String? get content1;
  @override
  String? get content2;
  @override
  String? get content3;
  @override
  double? get accommodationPriorCheckIn;
  @override
  double? get accommodationBeforeCheckIn;
  @override
  double? get accommodationDuringCheckIn;
  @override
  double? get guestFeePriorCheckIn;
  @override
  double? get guestFeeBeforeCheckIn;
  @override
  double? get guestFeeDuringCheckIn;
  @override
  double? get hostFeePriorCheckIn;
  @override
  double? get hostFeeBeforeCheckIn;
  @override
  double? get hostFeeDuringCheckIn;
  @override
  bool? get isEnable;
  @override
  String? get status;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_cancellation>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultCancellationSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_cancellation.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_cancellation? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result_cancellation.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_listData
    implements
        Built<GgetReservationTabData_getAllReservation_result_listData,
            GgetReservationTabData_getAllReservation_result_listDataBuilder>,
        _i2.GreservationFragment_listData,
        _i5.GviewListingShortFragment {
  GgetReservationTabData_getAllReservation_result_listData._();

  factory GgetReservationTabData_getAllReservation_result_listData(
      [void Function(
              GgetReservationTabData_getAllReservation_result_listDataBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation_result_listData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listDataBuilder b) =>
      b..G__typename = 'ShowListing';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get country;
  @override
  String? get street;
  @override
  String? get city;
  @override
  String? get state;
  @override
  String? get zipcode;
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
  BuiltList<
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle?>?
      get dynamicListingTitle;
  @override
  BuiltList<
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription?>?
      get dynamicListingDescription;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle?
      get dynamicListTitle;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription?
      get dynamicListDescription;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicCarType?
      get dynamicCarType;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicmake?
      get dynamicmake;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicModel?
      get dynamicModel;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicYear?
      get dynamicYear;
  @override
  GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer?
      get dynamicOdometer;
  @override
  BuiltList<GgetReservationTabData_getAllReservation_result_listData_carRules?>?
      get carRules;
  @override
  BuiltList<
          GgetReservationTabData_getAllReservation_result_listData_carFeatures?>?
      get carFeatures;
  @override
  double? get lng;
  @override
  String? get listPhotoName;
  @override
  BuiltList<
          GgetReservationTabData_getAllReservation_result_listData_listPhotos?>?
      get listPhotos;
  @override
  GgetReservationTabData_getAllReservation_result_listData_listingData?
      get listingData;
  @override
  GgetReservationTabData_getAllReservation_result_listData_user? get user;
  static Serializer<GgetReservationTabData_getAllReservation_result_listData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result_listData.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle,
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitleBuilder>,
        _i2.GreservationFragment_listData_dynamicListingTitle,
        _i5.GviewListingShortFragment_dynamicListingTitle {
  GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitleBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitleBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicListingTitleSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingTitle
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription,
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescriptionBuilder>,
        _i2.GreservationFragment_listData_dynamicListingDescription,
        _i5.GviewListingShortFragment_dynamicListingDescription {
  GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescriptionBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescriptionBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicListingDescriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicListingDescription
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle,
            GgetReservationTabData_getAllReservation_result_listData_dynamicListTitleBuilder>,
        _i2.GreservationFragment_listData_dynamicListTitle,
        _i5.GviewListingShortFragment_dynamicListTitle {
  GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicListTitleBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicListTitleBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicListTitleSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicListTitle
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription,
            GgetReservationTabData_getAllReservation_result_listData_dynamicListDescriptionBuilder>,
        _i2.GreservationFragment_listData_dynamicListDescription,
        _i5.GviewListingShortFragment_dynamicListDescription {
  GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicListDescriptionBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicListDescriptionBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicListDescriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicListDescription
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicCarType
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicCarType,
            GgetReservationTabData_getAllReservation_result_listData_dynamicCarTypeBuilder>,
        _i2.GreservationFragment_listData_dynamicCarType,
        _i5.GviewListingShortFragment_dynamicCarType {
  GgetReservationTabData_getAllReservation_result_listData_dynamicCarType._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicCarType(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicCarTypeBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicCarType;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicCarTypeBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicCarType>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicCarTypeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicCarType
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicCarType?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicCarType
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicmake
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicmake,
            GgetReservationTabData_getAllReservation_result_listData_dynamicmakeBuilder>,
        _i2.GreservationFragment_listData_dynamicmake,
        _i5.GviewListingShortFragment_dynamicmake {
  GgetReservationTabData_getAllReservation_result_listData_dynamicmake._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicmake(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicmakeBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicmake;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicmakeBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicmake>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicmakeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicmake
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicmake?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicmake
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicModel
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicModel,
            GgetReservationTabData_getAllReservation_result_listData_dynamicModelBuilder>,
        _i2.GreservationFragment_listData_dynamicModel,
        _i5.GviewListingShortFragment_dynamicModel {
  GgetReservationTabData_getAllReservation_result_listData_dynamicModel._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicModel(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicModelBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicModel;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicModelBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicModel>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicModelSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicModel
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicModel?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicModel
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicYear
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicYear,
            GgetReservationTabData_getAllReservation_result_listData_dynamicYearBuilder>,
        _i2.GreservationFragment_listData_dynamicYear,
        _i5.GviewListingShortFragment_dynamicYear {
  GgetReservationTabData_getAllReservation_result_listData_dynamicYear._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicYear(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicYearBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicYear;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicYearBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicYear>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicYearSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicYear
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicYear?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicYear
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer,
            GgetReservationTabData_getAllReservation_result_listData_dynamicOdometerBuilder>,
        _i2.GreservationFragment_listData_dynamicOdometer,
        _i5.GviewListingShortFragment_dynamicOdometer {
  GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer._();

  factory GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_dynamicOdometerBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_dynamicOdometerBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataDynamicOdometerSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_dynamicOdometer
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_carRules
    implements
        Built<GgetReservationTabData_getAllReservation_result_listData_carRules,
            GgetReservationTabData_getAllReservation_result_listData_carRulesBuilder>,
        _i2.GreservationFragment_listData_carRules,
        _i5.GviewListingShortFragment_carRules {
  GgetReservationTabData_getAllReservation_result_listData_carRules._();

  factory GgetReservationTabData_getAllReservation_result_listData_carRules(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_carRulesBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_carRules;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_carRulesBuilder
              b) =>
      b..G__typename = 'allListSettingTypes';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName?
      get dynamicItemName;
  @override
  int? get id;
  @override
  String? get itemName;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_carRules>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataCarRulesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_carRules
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_carRules?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_carRules
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName,
            GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemNameBuilder>,
        _i2.GreservationFragment_listData_carRules_dynamicItemName,
        _i5.GviewListingShortFragment_carRules_dynamicItemName {
  GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName._();

  factory GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemNameBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemNameBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataCarRulesDynamicItemNameSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_carRules_dynamicItemName
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_carFeatures
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_carFeatures,
            GgetReservationTabData_getAllReservation_result_listData_carFeaturesBuilder>,
        _i2.GreservationFragment_listData_carFeatures,
        _i5.GviewListingShortFragment_carFeatures {
  GgetReservationTabData_getAllReservation_result_listData_carFeatures._();

  factory GgetReservationTabData_getAllReservation_result_listData_carFeatures(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_carFeaturesBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_carFeatures;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_carFeaturesBuilder
              b) =>
      b..G__typename = 'allListSettingTypes';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName?
      get dynamicItemName;
  @override
  int? get id;
  @override
  String? get itemName;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_carFeatures>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataCarFeaturesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_carFeatures
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_carFeatures?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_carFeatures
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName,
            GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemNameBuilder>,
        _i2.GreservationFragment_listData_carFeatures_dynamicItemName,
        _i5.GviewListingShortFragment_carFeatures_dynamicItemName {
  GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName._();

  factory GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemNameBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemNameBuilder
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
          GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataCarFeaturesDynamicItemNameSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_carFeatures_dynamicItemName
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_listPhotos
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_listPhotos,
            GgetReservationTabData_getAllReservation_result_listData_listPhotosBuilder>,
        _i2.GreservationFragment_listData_listPhotos,
        _i5.GviewListingShortFragment_listPhotos {
  GgetReservationTabData_getAllReservation_result_listData_listPhotos._();

  factory GgetReservationTabData_getAllReservation_result_listData_listPhotos(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_listPhotosBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_listPhotos;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_listPhotosBuilder
              b) =>
      b..G__typename = 'listPhotosData';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get name;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_listPhotos>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataListPhotosSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_listPhotos
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_listPhotos?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_listPhotos
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_listingData
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_listingData,
            GgetReservationTabData_getAllReservation_result_listData_listingDataBuilder>,
        _i2.GreservationFragment_listData_listingData,
        _i5.GviewListingShortFragment_listingData,
        _i4.GlistingDataFragment {
  GgetReservationTabData_getAllReservation_result_listData_listingData._();

  factory GgetReservationTabData_getAllReservation_result_listData_listingData(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_listingDataBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_listingData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_listingDataBuilder
              b) =>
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
  @override
  String? get bookingNoticeTime;
  @override
  String? get checkInStart;
  @override
  String? get checkInEnd;
  @override
  String? get maxDaysNotice;
  @override
  int? get minDay;
  @override
  int? get maxDay;
  @override
  String? get maxDayItemLabel;
  @override
  String? get maxDayOtherItemLabel;
  @override
  String? get minDayItemLabel;
  @override
  String? get minDayOtherItemLabel;
  @override
  double? get delivery;
  @override
  int? get cancellationPolicy;
  @override
  double? get securityDeposit;
  @override
  GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation?
      get cancellation;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_listingData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataListingDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_listingData
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_listingData?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_listingData
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation,
            GgetReservationTabData_getAllReservation_result_listData_listingData_cancellationBuilder>,
        _i2.GreservationFragment_listData_listingData_cancellation,
        _i4.GlistingDataFragment_cancellation,
        _i4.GcancellationDataFragment {
  GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation._();

  factory GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_listingData_cancellationBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_listingData_cancellationBuilder
              b) =>
      b..G__typename = 'Cancellation';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get policyName;
  @override
  String? get policyContent;
  @override
  int? get priorDays;
  @override
  String? get subTitle;
  @override
  String? get subContent;
  @override
  String? get content1;
  @override
  String? get content2;
  @override
  String? get content3;
  @override
  double? get accommodationPriorCheckIn;
  @override
  double? get accommodationBeforeCheckIn;
  @override
  double? get accommodationDuringCheckIn;
  @override
  double? get guestFeePriorCheckIn;
  @override
  double? get guestFeeBeforeCheckIn;
  @override
  double? get guestFeeDuringCheckIn;
  @override
  double? get hostFeePriorCheckIn;
  @override
  double? get hostFeeBeforeCheckIn;
  @override
  double? get hostFeeDuringCheckIn;
  @override
  bool? get isEnable;
  @override
  String? get status;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataListingDataCancellationSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_listingData_cancellation
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_user
    implements
        Built<GgetReservationTabData_getAllReservation_result_listData_user,
            GgetReservationTabData_getAllReservation_result_listData_userBuilder>,
        _i2.GreservationFragment_listData_user,
        _i6.GlistingUserFragment {
  GgetReservationTabData_getAllReservation_result_listData_user._();

  factory GgetReservationTabData_getAllReservation_result_listData_user(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_userBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_user;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_userBuilder
              b) =>
      b..G__typename = 'user';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get email;
  @override
  GgetReservationTabData_getAllReservation_result_listData_user_profile?
      get profile;
  @override
  GgetReservationTabData_getAllReservation_result_listData_user_verification?
      get verification;
  @override
  int? get userBanStatus;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_user>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataUserSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_user
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_user?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_user
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_user_profile
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_user_profile,
            GgetReservationTabData_getAllReservation_result_listData_user_profileBuilder>,
        _i2.GreservationFragment_listData_user_profile,
        _i6.GlistingUserFragment_profile {
  GgetReservationTabData_getAllReservation_result_listData_user_profile._();

  factory GgetReservationTabData_getAllReservation_result_listData_user_profile(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_user_profileBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_user_profile;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_user_profileBuilder
              b) =>
      b..G__typename = 'profile';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get profileId;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get displayName;
  @override
  String? get picture;
  @override
  String? get location;
  @override
  String? get info;
  @override
  String? get createdAt;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_user_profile>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataUserProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_user_profile
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_user_profile?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_user_profile
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_listData_user_verification
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_listData_user_verification,
            GgetReservationTabData_getAllReservation_result_listData_user_verificationBuilder>,
        _i2.GreservationFragment_listData_user_verification,
        _i6.GlistingUserFragment_verification,
        _i7.GuserVerifiedInfoFragment {
  GgetReservationTabData_getAllReservation_result_listData_user_verification._();

  factory GgetReservationTabData_getAllReservation_result_listData_user_verification(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_listData_user_verificationBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_listData_user_verification;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_listData_user_verificationBuilder
              b) =>
      b..G__typename = 'UserVerifiedInfo';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get userId;
  @override
  bool? get isEmailConfirmed;
  @override
  bool? get isFacebookConnected;
  @override
  bool? get isGoogleConnected;
  @override
  bool? get isIdVerification;
  @override
  bool? get isPhoneVerified;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_listData_user_verification>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultListDataUserVerificationSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_listData_user_verification
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_listData_user_verification?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_listData_user_verification
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_hostTransaction
    implements
        Built<GgetReservationTabData_getAllReservation_result_hostTransaction,
            GgetReservationTabData_getAllReservation_result_hostTransactionBuilder>,
        _i2.GreservationFragment_hostTransaction {
  GgetReservationTabData_getAllReservation_result_hostTransaction._();

  factory GgetReservationTabData_getAllReservation_result_hostTransaction(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_hostTransactionBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_hostTransaction;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_hostTransactionBuilder
              b) =>
      b..G__typename = 'TransactionHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get createdAt;
  @override
  int? get id;
  @override
  int? get payoutId;
  @override
  String? get payoutEmail;
  @override
  double? get amount;
  @override
  String? get currency;
  @override
  String? get executionMode;
  @override
  String? get manualChannel;
  @override
  String? get paidAt;
  @override
  int? get paymentMethodId;
  @override
  String? get paymentMethodName;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_hostTransaction>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultHostTransactionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_hostTransaction
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_hostTransaction?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_hostTransaction
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_hostData
    implements
        Built<GgetReservationTabData_getAllReservation_result_hostData,
            GgetReservationTabData_getAllReservation_result_hostDataBuilder>,
        _i2.GreservationFragment_hostData,
        _i8.GuserProfileFragment {
  GgetReservationTabData_getAllReservation_result_hostData._();

  factory GgetReservationTabData_getAllReservation_result_hostData(
      [void Function(
              GgetReservationTabData_getAllReservation_result_hostDataBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation_result_hostData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_hostDataBuilder b) =>
      b..G__typename = 'userProfile';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get id;
  @override
  GgetReservationTabData_getAllReservation_result_hostData_userData?
      get userData;
  @override
  GgetReservationTabData_getAllReservation_result_hostData_userVerification?
      get userVerification;
  @override
  int? get reviewsCount;
  @override
  int? get profileId;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get displayName;
  @override
  String? get dateOfBirth;
  @override
  String? get picture;
  @override
  String? get location;
  @override
  String? get phoneNumber;
  @override
  String? get fullPhoneNumber;
  @override
  String? get info;
  @override
  String? get createdAt;
  static Serializer<GgetReservationTabData_getAllReservation_result_hostData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultHostDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_hostData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_hostData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result_hostData.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_hostData_userData
    implements
        Built<GgetReservationTabData_getAllReservation_result_hostData_userData,
            GgetReservationTabData_getAllReservation_result_hostData_userDataBuilder>,
        _i2.GreservationFragment_hostData_userData,
        _i8.GuserProfileFragment_userData {
  GgetReservationTabData_getAllReservation_result_hostData_userData._();

  factory GgetReservationTabData_getAllReservation_result_hostData_userData(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_hostData_userDataBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_hostData_userData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_hostData_userDataBuilder
              b) =>
      b..G__typename = 'UserType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get email;
  @override
  int? get userBanStatus;
  @override
  String? get gender;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_hostData_userData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultHostDataUserDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_hostData_userData
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_hostData_userData?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_hostData_userData
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_hostData_userVerification
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_hostData_userVerification,
            GgetReservationTabData_getAllReservation_result_hostData_userVerificationBuilder>,
        _i2.GreservationFragment_hostData_userVerification,
        _i8.GuserProfileFragment_userVerification,
        _i7.GuserVerifiedInfoFragment {
  GgetReservationTabData_getAllReservation_result_hostData_userVerification._();

  factory GgetReservationTabData_getAllReservation_result_hostData_userVerification(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_hostData_userVerificationBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_hostData_userVerification;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_hostData_userVerificationBuilder
              b) =>
      b..G__typename = 'UserVerifiedInfo';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get userId;
  @override
  bool? get isEmailConfirmed;
  @override
  bool? get isFacebookConnected;
  @override
  bool? get isGoogleConnected;
  @override
  bool? get isIdVerification;
  @override
  bool? get isPhoneVerified;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_hostData_userVerification>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultHostDataUserVerificationSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_hostData_userVerification
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_hostData_userVerification?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_hostData_userVerification
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_guestData
    implements
        Built<GgetReservationTabData_getAllReservation_result_guestData,
            GgetReservationTabData_getAllReservation_result_guestDataBuilder>,
        _i2.GreservationFragment_guestData,
        _i8.GuserProfileFragment {
  GgetReservationTabData_getAllReservation_result_guestData._();

  factory GgetReservationTabData_getAllReservation_result_guestData(
      [void Function(
              GgetReservationTabData_getAllReservation_result_guestDataBuilder
                  b)
          updates]) = _$GgetReservationTabData_getAllReservation_result_guestData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_guestDataBuilder b) =>
      b..G__typename = 'userProfile';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get id;
  @override
  GgetReservationTabData_getAllReservation_result_guestData_userData?
      get userData;
  @override
  GgetReservationTabData_getAllReservation_result_guestData_userVerification?
      get userVerification;
  @override
  int? get reviewsCount;
  @override
  int? get profileId;
  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get displayName;
  @override
  String? get dateOfBirth;
  @override
  String? get picture;
  @override
  String? get location;
  @override
  String? get phoneNumber;
  @override
  String? get fullPhoneNumber;
  @override
  String? get info;
  @override
  String? get createdAt;
  static Serializer<GgetReservationTabData_getAllReservation_result_guestData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultGuestDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_guestData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_guestData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result_guestData.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_guestData_userData
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_guestData_userData,
            GgetReservationTabData_getAllReservation_result_guestData_userDataBuilder>,
        _i2.GreservationFragment_guestData_userData,
        _i8.GuserProfileFragment_userData {
  GgetReservationTabData_getAllReservation_result_guestData_userData._();

  factory GgetReservationTabData_getAllReservation_result_guestData_userData(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_guestData_userDataBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_guestData_userData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_guestData_userDataBuilder
              b) =>
      b..G__typename = 'UserType';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get email;
  @override
  int? get userBanStatus;
  @override
  String? get gender;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_guestData_userData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultGuestDataUserDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_guestData_userData
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_guestData_userData?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_guestData_userData
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_guestData_userVerification
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_guestData_userVerification,
            GgetReservationTabData_getAllReservation_result_guestData_userVerificationBuilder>,
        _i2.GreservationFragment_guestData_userVerification,
        _i8.GuserProfileFragment_userVerification,
        _i7.GuserVerifiedInfoFragment {
  GgetReservationTabData_getAllReservation_result_guestData_userVerification._();

  factory GgetReservationTabData_getAllReservation_result_guestData_userVerification(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_guestData_userVerificationBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_guestData_userVerification;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_guestData_userVerificationBuilder
              b) =>
      b..G__typename = 'UserVerifiedInfo';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get userId;
  @override
  bool? get isEmailConfirmed;
  @override
  bool? get isFacebookConnected;
  @override
  bool? get isGoogleConnected;
  @override
  bool? get isIdVerification;
  @override
  bool? get isPhoneVerified;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_guestData_userVerification>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultGuestDataUserVerificationSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_guestData_userVerification
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_guestData_userVerification?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_guestData_userVerification
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_reservationOptions
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_reservationOptions,
            GgetReservationTabData_getAllReservation_result_reservationOptionsBuilder>,
        _i2.GreservationFragment_reservationOptions,
        _i9.GreservationOptionSnapshotFragment {
  GgetReservationTabData_getAllReservation_result_reservationOptions._();

  factory GgetReservationTabData_getAllReservation_result_reservationOptions(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_reservationOptionsBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_reservationOptions;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_reservationOptionsBuilder
              b) =>
      b..G__typename = 'ReservationOptionSnapshot';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  String? get code;
  @override
  bool? get isFixed;
  @override
  String? get label;
  @override
  String? get labelKey;
  @override
  String? get description;
  @override
  String? get billingMode;
  @override
  double? get unitPrice;
  @override
  int? get quantity;
  @override
  double? get amount;
  @override
  String? get currency;
  @override
  String? get userInput;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_reservationOptions>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultReservationOptionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_reservationOptions
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_reservationOptions?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_reservationOptions
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_threadData
    implements
        Built<GgetReservationTabData_getAllReservation_result_threadData,
            GgetReservationTabData_getAllReservation_result_threadDataBuilder>,
        _i2.GreservationFragment_threadData,
        _i10.GthreadItemsFragment {
  GgetReservationTabData_getAllReservation_result_threadData._();

  factory GgetReservationTabData_getAllReservation_result_threadData(
      [void Function(
              GgetReservationTabData_getAllReservation_result_threadDataBuilder
                  b)
          updates]) = _$GgetReservationTabData_getAllReservation_result_threadData;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_threadDataBuilder
              b) =>
      b..G__typename = 'ThreadItems';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int? get id;
  @override
  int? get threadId;
  @override
  int? get reservationId;
  @override
  String? get sentBy;
  @override
  String? get content;
  @override
  String? get type;
  @override
  String? get startDate;
  @override
  String? get endDate;
  @override
  double? get startTime;
  @override
  double? get endTime;
  @override
  int? get personCapacity;
  @override
  bool? get isRead;
  @override
  String? get createdAt;
  @override
  int? get status;
  @override
  int? get userBanStatus;
  static Serializer<GgetReservationTabData_getAllReservation_result_threadData>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultThreadDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_threadData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_threadData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_result_threadData.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_result_cancellationDetails
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_cancellationDetails,
            GgetReservationTabData_getAllReservation_result_cancellationDetailsBuilder>,
        _i2.GreservationFragment_cancellationDetails {
  GgetReservationTabData_getAllReservation_result_cancellationDetails._();

  factory GgetReservationTabData_getAllReservation_result_cancellationDetails(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_cancellationDetailsBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_cancellationDetails;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_cancellationDetailsBuilder
              b) =>
      b..G__typename = 'CancellationDetails';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  double? get payoutToHost;
  @override
  String? get createdAt;
  @override
  String? get currency;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_cancellationDetails>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultCancellationDetailsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_cancellationDetails
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_cancellationDetails?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_cancellationDetails
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_completedTotal
    implements
        Built<GgetReservationTabData_getAllReservation_result_completedTotal,
            GgetReservationTabData_getAllReservation_result_completedTotalBuilder>,
        _i2.GreservationFragment_completedTotal {
  GgetReservationTabData_getAllReservation_result_completedTotal._();

  factory GgetReservationTabData_getAllReservation_result_completedTotal(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_completedTotalBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_completedTotal;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_completedTotalBuilder
              b) =>
      b..G__typename = 'CompletedTotal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  double? get totalAmount;
  @override
  String? get currency;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_completedTotal>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultCompletedTotalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_completedTotal
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_completedTotal?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_completedTotal
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_futureTransactionTotal
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_futureTransactionTotal,
            GgetReservationTabData_getAllReservation_result_futureTransactionTotalBuilder>,
        _i2.GreservationFragment_futureTransactionTotal {
  GgetReservationTabData_getAllReservation_result_futureTransactionTotal._();

  factory GgetReservationTabData_getAllReservation_result_futureTransactionTotal(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_futureTransactionTotalBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_futureTransactionTotal;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_futureTransactionTotalBuilder
              b) =>
      b..G__typename = 'FutureTransactionTotal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  double? get totalAmount;
  @override
  String? get currency;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_futureTransactionTotal>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultFutureTransactionTotalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_futureTransactionTotal
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_futureTransactionTotal?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_futureTransactionTotal
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_inspectionSteps
    implements
        Built<GgetReservationTabData_getAllReservation_result_inspectionSteps,
            GgetReservationTabData_getAllReservation_result_inspectionStepsBuilder>,
        _i3.GreservationInspectionFragment_inspectionSteps {
  GgetReservationTabData_getAllReservation_result_inspectionSteps._();

  factory GgetReservationTabData_getAllReservation_result_inspectionSteps(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_inspectionStepsBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_inspectionSteps;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_inspectionStepsBuilder
              b) =>
      b..G__typename = 'InspectionSteps';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin?
      get checkin;
  @override
  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout?
      get checkout;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_inspectionSteps>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultInspectionStepsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_inspectionSteps
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_inspectionSteps?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_inspectionSteps
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin,
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkinBuilder>,
        _i3.GreservationInspectionFragment_inspectionSteps_checkin {
  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin._();

  factory GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkinBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_inspectionSteps_checkinBuilder
              b) =>
      b..G__typename = 'InspectionStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  bool? get open;
  @override
  bool? get awaitingViewer;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultInspectionStepsCheckinSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkin
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout
    implements
        Built<
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout,
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkoutBuilder>,
        _i3.GreservationInspectionFragment_inspectionSteps_checkout {
  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout._();

  factory GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout(
          [void Function(
                  GgetReservationTabData_getAllReservation_result_inspectionSteps_checkoutBuilder
                      b)
              updates]) =
      _$GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_result_inspectionSteps_checkoutBuilder
              b) =>
      b..G__typename = 'InspectionStep';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String? get status;
  @override
  bool? get open;
  @override
  bool? get awaitingViewer;
  static Serializer<
          GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationResultInspectionStepsCheckoutSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetReservationTabData_getAllReservation_result_inspectionSteps_checkout
                .serializer,
            json,
          );
}

abstract class GgetReservationTabData_getAllReservation_tabCounts
    implements
        Built<GgetReservationTabData_getAllReservation_tabCounts,
            GgetReservationTabData_getAllReservation_tabCountsBuilder> {
  GgetReservationTabData_getAllReservation_tabCounts._();

  factory GgetReservationTabData_getAllReservation_tabCounts(
      [void Function(
              GgetReservationTabData_getAllReservation_tabCountsBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation_tabCounts;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_tabCountsBuilder b) =>
      b..G__typename = 'ReservationListCounts';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get all;
  int? get upcoming;
  int? get inProgress;
  int? get completed;
  int? get dispute;
  int? get cancelled;
  static Serializer<GgetReservationTabData_getAllReservation_tabCounts>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationTabCountsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_tabCounts.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_tabCounts? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_tabCounts.serializer,
        json,
      );
}

abstract class GgetReservationTabData_getAllReservation_summaryCounts
    implements
        Built<GgetReservationTabData_getAllReservation_summaryCounts,
            GgetReservationTabData_getAllReservation_summaryCountsBuilder> {
  GgetReservationTabData_getAllReservation_summaryCounts._();

  factory GgetReservationTabData_getAllReservation_summaryCounts(
      [void Function(
              GgetReservationTabData_getAllReservation_summaryCountsBuilder b)
          updates]) = _$GgetReservationTabData_getAllReservation_summaryCounts;

  static void _initializeBuilder(
          GgetReservationTabData_getAllReservation_summaryCountsBuilder b) =>
      b..G__typename = 'ReservationListCounts';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get all;
  int? get upcoming;
  int? get inProgress;
  int? get completed;
  int? get dispute;
  int? get cancelled;
  static Serializer<GgetReservationTabData_getAllReservation_summaryCounts>
      get serializer =>
          _$ggetReservationTabDataGetAllReservationSummaryCountsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetReservationTabData_getAllReservation_summaryCounts.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetReservationTabData_getAllReservation_summaryCounts? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetReservationTabData_getAllReservation_summaryCounts.serializer,
        json,
      );
}
