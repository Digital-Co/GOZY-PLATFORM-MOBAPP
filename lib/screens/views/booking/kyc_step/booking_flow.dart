import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/graphql/ListDetail/__generated__/ListingDetails.data.gql.dart';
import 'package:gozy/graphql/ListDetail/__generated__/ListingDetails.req.gql.dart';
import 'package:gozy/graphql/__generated__/listing_fragment.data.gql.dart';
import 'package:gozy/graphql/__generated__/listing_fragment.req.gql.dart';
import 'package:gozy/resources/app_lang.dart';
import 'package:gozy/screens/binding/booking_binding.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/booking/about_license_trip/about_trip.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_logic.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_service.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_page.dart';
import 'package:gozy/screens/views/booking/upload_profile_photo/upload_profile_photo.dart';
import 'package:gozy/screens/views/home_item_detail/home_item_detail.dart';
import 'package:gozy/screens/views/home_item_detail/home_item_detail_controller.dart';
import 'package:gozy/screens/views/home_item_detail/home_item_detail_navigator.dart';
import 'package:gozy/screens/views/kyc/kyc_navigation.dart';

/// Booking in progress as kept for the KYC step (vehicle, days, times, option ids; never the delivery
/// location nor any personal data).
PendingBooking? pendingBookingOf(HomeItemDetailController controller) {
  Object? listId;
  try {
    listId = controller.itemInfo?.id;
  } catch (_) {
    listId = null;
  }
  return PendingBooking.of(
    listId: listId,
    dates: controller.selectedDates.toList(),
    startTime: controller.selectedStartTime.value,
    endTime: controller.selectedEndTime.value,
    optionIds: controller.optionSelection.ids,
  );
}

/// Booking journey after "Book" on the summary, in the order validated on the Web (R5):
/// profile photo → confirmed e-mail → identity verification (KYC) → information → payment.
class BookingFlow {
  BookingFlow(this.controller, {BookingKycGateway? gateway, PendingBookingKeeper? keeper})
      : gateway = gateway ?? BookingKycApi(controller),
        keeper = keeper ?? PendingBookingKeeper(PreferencePendingBookingStore());

  final HomeItemDetailController controller;
  final BookingKycGateway gateway;
  final PendingBookingKeeper keeper;

  HomeItemDetailNavigator? get _navigator => controller.homeItemDetailNavigator;

  bool get _hasProfilePhoto => (controller.appPreference.profileImage ?? '').isNotEmpty;

  /// Entry point (button "Book" / "Request to book").
  void start() {
    if (nextBookingStep(hasProfilePhoto: _hasProfilePhoto, emailConfirmed: true, kycPassed: true) ==
        BookingStep.profilePhoto) {
      final param = {
        'page': 'pay',
        'onTap': (Function(bool) callBack) {
          callBack(false);
          unawaited(_afterPhoto());
        },
      };
      if (_navigator != null) {
        _navigator!.navigateScreen(HomeItemDetailScreen.uploadProfile, param);
      } else {
        Get.to(() => UploadProfilePhoto(), binding: BookingBinding(), arguments: param);
      }
      return;
    }
    unawaited(_afterPhoto());
  }

  Future<void> _afterPhoto() async {
    if (!controller.isEmailVerified()) {
      controller.showSnackBar(label_error_msg_email_is_not_verified_please_verify_it.tr);
      return;
    }
    await _kycStep();
  }

  Future<void> _kycStep() async {
    controller.isLoading.value = true;
    BookingKycModel? model;
    try {
      model = await gateway.loadRenterKyc();
    } finally {
      controller.isLoading.value = false;
    }
    // Validated KYC: the screen is skipped. Unreadable answer: skipped too (as on the Web), the server
    // refuses the booking if needed and its message is shown as is.
    if (model == null || model.validated) {
      _openInformation();
      return;
    }
    final state = BookingKycStepState(
      gateway: gateway,
      keeper: keeper,
      booking: pendingBookingOf(controller),
      initial: model,
    );
    await Get.to(
      () => BookingKycStepPage(
        state: state,
        onContinue: _openInformation,
        openVerification: () async {
          await openKycForBooking();
        },
        onBackToCars: backToVehicles,
      ),
      routeName: '/BookingKycStep',
    );
    state.dispose();
  }

  void _openInformation() {
    if (_navigator != null) {
      _navigator!.navigateScreen(HomeItemDetailScreen.aboutTrip, '');
    } else {
      Get.to(AboutTrip(), binding: BookingBinding());
    }
  }
}

/// "Back to vehicles": back to the first screen (search / home).
void backToVehicles() => Get.until((route) => route.isFirst);

/// "Resume my booking": opens the vehicle again with the same days, times and options (the delivery
/// location is asked again). [resumePath] is `notifyContent.resumePath` of the validation push or the
/// e-mail link when known; otherwise the booking kept on this phone (14 days) is used.
/// Returns false when there is nothing to resume.
Future<bool> resumePendingBooking(BaseController host, {String? resumePath, PendingBookingKeeper? keeper}) async {
  final store = keeper ?? PendingBookingKeeper(PreferencePendingBookingStore());
  final booking = pickBookingToResume(kept: store.read(), fromLink: pendingBookingFromResumePath(resumePath));
  if (booking == null) return false;
  final listing = await _loadListing(host, booking.listId);
  if (listing == null) return false;
  final dates = booking.datesToResume();
  Get.delete<HomeItemDetailController>();
  Get.lazyPut<HomeItemDetailController>(() => HomeItemDetailController(), fenix: true);
  unawaited(Get.to(() => HomeItemDetailView(), arguments: [listing, 'resumebooking', dates, 1],
      routeName: '/itemdetail-resume'));
  // The car page resets the options and sets the days after its first frame: times and options after.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Get.isRegistered<HomeItemDetailController>()) return;
      final detail = Get.find<HomeItemDetailController>();
      if (dates.isNotEmpty) {
        if (booking.startTime != null) detail.selectedStartTime.value = booking.startTime!;
        if (booking.endTime != null) detail.selectedEndTime.value = booking.endTime!;
      }
      for (final id in booking.optionIds) {
        detail.optionSelection.select(id);
      }
      detail.optionSelectionTick.refresh();
    });
  });
  return true;
}

Future<GviewListingDetailsFragmentData?> _loadListing(BaseController host, int listId) async {
  final fragment = GviewListingDetailsFragmentReq((b) => b..idFields = {'id': listId});
  final cached = FerryLoggerClient.client?.cache.readFragment(fragment);
  if (cached != null) return cached;
  try {
    final res = await FerryLoggerClient.makeRequest(
      GviewListingDetailsReq((b) => b
        ..vars.listId = listId
        ..vars.preview = false),
      host,
      () {},
      isViewLoader: true,
      isToGet400Message: true,
    )?.timeout(const Duration(seconds: 45));
    final data = res?.data;
    if (data is! GviewListingDetailsData || data.viewListing?.status == 400) return null;
  } catch (e) {
    debugPrint('resumePendingBooking: $e');
    return null;
  }
  return FerryLoggerClient.client?.cache.readFragment(fragment);
}
