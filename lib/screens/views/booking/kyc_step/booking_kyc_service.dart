import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/graphql/kyc/__generated__/notify_kyc_pending_booking.req.gql.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_api.dart';

/// Network side of the KYC step of the booking. Faked in tests.
abstract class BookingKycGateway {
  /// getMyKyc("renter"): the model, or null when the answer could not be read (the screen is then
  /// skipped, as on the Web: the server refuses the booking if needed and its message is shown).
  Future<BookingKycModel?> loadRenterKyc();

  /// notifyKycPendingBooking(listId, startDate, endDate). The mobile does not send `returnPath`
  /// (a Web path, api-kyc-contract § 6.7). Failures are ignored by the caller.
  Future<void> notifyPendingBooking(int listId, String? startDate, String? endDate);
}

class BookingKycApi implements BookingKycGateway {
  BookingKycApi(this.host);

  final BaseController host;

  @override
  Future<BookingKycModel?> loadRenterKyc() async {
    final call = await KycApi(host).getMyKyc('renter');
    return call.isOk ? BookingKycModel.fromOverview(call.data!) : null;
  }

  @override
  Future<void> notifyPendingBooking(int listId, String? startDate, String? endDate) async {
    try {
      await FerryLoggerClient.makeRequest(
        GnotifyKycPendingBookingReq((b) => b
          ..vars.listId = listId
          ..vars.startDate = startDate
          ..vars.endDate = endDate),
        host,
        () {},
        isViewLoader: false,
        isStartLoader: false,
        isViewErrorMessage: false,
        isToGet400Message: true,
      )?.timeout(const Duration(seconds: 20));
    } catch (e) {
      debugPrint('notifyKycPendingBooking ignored: $e');
    }
  }
}

/// Where the booking in progress is kept (this phone only).
abstract class PendingBookingStore {
  String? read();
  void write(String value);
  void clear();
}

class PreferencePendingBookingStore implements PendingBookingStore {
  PreferencePendingBookingStore([AppPreference? preference]) : _preference = preference;

  final AppPreference? _preference;

  AppPreference get _pref => _preference ?? Get.find<AppPreference>();

  @override
  String? read() {
    try {
      final value = _pref.pref.read(PendingBooking.storageKey);
      return value is String ? value : null;
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String value) {
    try {
      _pref.pref.write(PendingBooking.storageKey, value);
    } catch (_) {
      // Storage unavailable: nothing is lost, the renter simply searches the car again.
    }
  }

  @override
  void clear() {
    try {
      _pref.pref.remove(PendingBooking.storageKey);
    } catch (_) {}
  }
}

/// Keeps the booking in progress (14 days) and reads it back.
class PendingBookingKeeper {
  PendingBookingKeeper(this.store);

  final PendingBookingStore store;

  void keep(PendingBooking booking, {DateTime? now}) => store.write(booking.encode(now: now));

  PendingBooking? read({DateTime? now}) {
    final booking = PendingBooking.decode(store.read(), now: now);
    if (booking == null && store.read() != null) store.clear();
    return booking;
  }

  void clear() => store.clear();
}

/// Sets of documents already signalled during this app session (one notice per set).
final Set<String> _signalledDocumentSets = <String>{};
KycPendingNotifier sessionKycPendingNotifier(BookingKycGateway gateway) =>
    KycPendingNotifier(gateway.notifyPendingBooking, sent: _signalledDocumentSets);
