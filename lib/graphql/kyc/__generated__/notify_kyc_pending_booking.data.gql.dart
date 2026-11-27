// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'notify_kyc_pending_booking.data.gql.g.dart';

abstract class GnotifyKycPendingBookingData
    implements
        Built<GnotifyKycPendingBookingData,
            GnotifyKycPendingBookingDataBuilder> {
  GnotifyKycPendingBookingData._();

  factory GnotifyKycPendingBookingData(
          [void Function(GnotifyKycPendingBookingDataBuilder b) updates]) =
      _$GnotifyKycPendingBookingData;

  static void _initializeBuilder(GnotifyKycPendingBookingDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GnotifyKycPendingBookingData_notifyKycPendingBooking?
      get notifyKycPendingBooking;
  static Serializer<GnotifyKycPendingBookingData> get serializer =>
      _$gnotifyKycPendingBookingDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GnotifyKycPendingBookingData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GnotifyKycPendingBookingData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GnotifyKycPendingBookingData.serializer,
        json,
      );
}

abstract class GnotifyKycPendingBookingData_notifyKycPendingBooking
    implements
        Built<GnotifyKycPendingBookingData_notifyKycPendingBooking,
            GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder> {
  GnotifyKycPendingBookingData_notifyKycPendingBooking._();

  factory GnotifyKycPendingBookingData_notifyKycPendingBooking(
      [void Function(
              GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder b)
          updates]) = _$GnotifyKycPendingBookingData_notifyKycPendingBooking;

  static void _initializeBuilder(
          GnotifyKycPendingBookingData_notifyKycPendingBookingBuilder b) =>
      b..G__typename = 'DocumentSimpleResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  static Serializer<GnotifyKycPendingBookingData_notifyKycPendingBooking>
      get serializer =>
          _$gnotifyKycPendingBookingDataNotifyKycPendingBookingSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GnotifyKycPendingBookingData_notifyKycPendingBooking.serializer,
        this,
      ) as Map<String, dynamic>);

  static GnotifyKycPendingBookingData_notifyKycPendingBooking? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GnotifyKycPendingBookingData_notifyKycPendingBooking.serializer,
        json,
      );
}
