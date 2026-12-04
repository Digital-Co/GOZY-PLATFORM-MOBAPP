import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/graphql/Reviews/__generated__/Reviews.data.gql.dart';
import 'package:gozy/graphql/Reviews/__generated__/Reviews.req.gql.dart';
import 'package:gozy/graphql/booking/getReseravtion/__generated__/get_reservation.data.gql.dart';
import 'package:gozy/graphql/booking/getReseravtion/__generated__/get_reservation.req.gql.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/binding/booking_binding.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/guest/my_trips/my_trip_list_controller.dart';
import 'package:gozy/screens/views/guest/my_trips/my_trip_list_navigator.dart';
import 'package:gozy/screens/views/inspection/inspection_context.dart';
import 'package:gozy/screens/views/inspection/inspection_entry.dart';
import 'package:gozy/screens/views/inspection/inspection_hub_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/screens/views/profile/reviews/write_review/write_review.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_live.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';
import 'package:gozy/widgets/bottom_sheet/customer_receipt/customer_receipt_bottom_sheet.dart';
import 'package:gozy/widgets/common_extension_functions.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';

import '../trip_list_rules.dart';
import '../trip_texts_h6.dart';
import 'trip_detail_view.dart';

/// Public entry of the reservation detail (lists, push notifications, messages): opens the detail of
/// [reservationId]. [item] (a list row) is shown while the server answers; [tab] = details | inspections | dispute.
Future<void> openTripDetail(int reservationId, {dynamic item, String? tab}) async {
  if (reservationId <= 0) return;
  await Get.to(() => TripDetailScreen(reservationId: reservationId, item: item, initialTab: tab),
      routeName: tripDetailRouteName, preventDuplicates: false);
}

/// Route name of the detail (for `Get.currentRoute` checks).
const String tripDetailRouteName = '/TripDetail';

class TripDetailController extends BaseController {
  TripDetailController({required this.reservationId, this.initialItem});
  final int reservationId;
  final dynamic initialItem;

  dynamic reservation;
  String? loadError;
  bool loaded = false;

  /// Review still to write for the viewer (getPendingUserReview): null hides the review card.
  GgetPendingUserReviewData? pendingReview;

  StreamSubscription<int?>? _liveSub;

  @override
  void onInit() {
    super.onInit();
    reservation = initialItem;
    load();
    // Live statuses of the inspections (client feedback of December 2026).
    _liveSub = InspectionLive.listen(reservationId: reservationId, reload: () => load(silent: true), paused: () => isLoading.value);
  }

  @override
  void onClose() {
    _liveSub?.cancel();
    super.onClose();
  }

  /// [silent] (live refresh): no loader, and a failed request keeps what is shown.
  Future<void> load({bool silent = false}) async {
    if (!silent) isLoading.value = true;
    final res = await _run<GgetReservationData>(GgetReservationReq((b) => b
      ..vars.reservationId = reservationId
      ..vars.convertCurrency = appPreference.preferredCurrency));
    final page = res?.getReservation;
    if (silent && loaded && !(page?.status == 200 && page?.results != null)) return;
    if (page?.status == 200 && page?.results != null) {
      reservation = page!.results;
      loadError = null;
    } else if (reservation == null) {
      loadError = res == null ? tripText('trip_load_failed') : (page?.errorMessage ?? tripText('trip_not_found'));
    }
    loaded = true;
    isLoading.value = false;
    update();
    unawaited(_loadPendingReview());
  }

  Future<void> _loadPendingReview() async {
    pendingReview = null;
    if (!isTripReviewable(TripSummary.of(reservation))) return update();
    final data = await _run<GgetPendingUserReviewData>(
        GgetPendingUserReviewReq((b) => b..vars.reservationId = reservationId));
    final review = data?.getPendingUserReview;
    pendingReview = (review?.status == 200 && review?.result != null) ? data : null;
    update();
  }

  Future<T?> _run<T>(dynamic request) async {
    try {
      final res = await FerryLoggerClient.makeRequest(request, this, () {},
              isViewLoader: false, isStartLoader: false, isViewErrorMessage: false, isToGet400Message: true)
          ?.timeout(const Duration(seconds: 45));
      return res?.data as T?;
    } catch (e) {
      debugPrint('TripDetail request failed: $e');
      return null;
    }
  }
}

/// Reservation detail (Canva p4 / p12 / p15, Web ReservationDetail): tabs Détails, États des lieux and Litige
/// (only when a dispute file exists), cards, inspection tracking, review at the end of the rental.
class TripDetailScreen extends CustomStatefulWidget {
  const TripDetailScreen({super.key, required this.reservationId, this.item, this.initialTab});
  final int reservationId;
  final dynamic item;
  final String? initialTab;

  @override
  CustomStatefulWidgetState<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends CustomStatefulWidgetState<TripDetailScreen> {
  late final String _tag = 'trip_${widget.reservationId}_${DateTime.now().microsecondsSinceEpoch}';
  late final TripDetailController c;
  late final ReservationInspectionsController hub;

  bool get _isOwner => appPreference.isOwner ?? false;

  @override
  void initState() {
    c = Get.put(TripDetailController(reservationId: widget.reservationId, initialItem: widget.item), tag: _tag);
    hub = Get.put(ReservationInspectionsController(reservationId: widget.reservationId), tag: _tag);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<TripDetailController>(tag: _tag);
    Get.delete<ReservationInspectionsController>(tag: _tag);
    super.dispose();
  }

  InspectionContext get _ctx => InspectionContext.fromReservation(c.reservation, isOwner: _isOwner);

  Future<void> _reload() async {
    await Future.wait([c.load(), hub.load()]);
  }

  String _name(String role) {
    final ctx = _ctx;
    final fromCtx = role == roleGuest ? ctx.guestName : ctx.hostName;
    if (fromCtx.isNotEmpty) return fromCtx;
    for (final record in [hub.checkin?.inspection, hub.checkout?.inspection]) {
      for (final row in record?.validations ?? const <InspectionValidation>[]) {
        if (row.role == role && (row.name ?? '').trim().isNotEmpty) return row.name!.trim();
      }
    }
    return '';
  }

  MyTripListController get _trips => Get.isRegistered<MyTripListController>()
      ? Get.find<MyTripListController>()
      : Get.put(MyTripListController());

  void _cancel() {
    _trips.showCancellationSheet(c.reservation, sheetCloseListener: () {
      isShowLoader = false;
      _reload();
    });
  }

  void _receipt() {
    CustomerReceiptBottomSheet(receiptItem: c.reservation, controller: _trips);
  }

  void _inbox() {
    final threadId = _readThread();
    if (threadId == null) return;
    MyTripListNavigator().navigateScreen(MyTripListScreen.viewMessage, param: {'threadId': '$threadId'});
  }

  int? _readThread() {
    try {
      return c.reservation?.threadData?.threadId as int?;
    } catch (_) {
      return null;
    }
  }

  void _vehicle() {
    try {
      MyTripListNavigator().navigateScreen(MyTripListScreen.propertyDetail,
          param: [c.reservation?.listData, 'propertydetail']);
    } catch (_) {}
  }

  Future<void> _review() async {
    final pending = c.pendingReview;
    if (pending == null) return;
    await Get.to(() => WriteReview(),
        arguments: {'itemInfo': pending, 'page': 'tripDetail', 'isFrom': 'byYou'}, binding: BookingBinding());
    await c.load();
  }

  Future<void> _openStep(String type) async {
    // Closing the step notifies InspectionLive: the detail and the hub reload.
    await openInspectionStep(widget.reservationId, type, ctx: _ctx);
  }

  Future<void> _openDispute() async {
    await openReservationDispute(widget.reservationId, ctx: _ctx);
  }

  String _date(dynamic millis) => getDateFormat(dateFormat: reservationDateformat, milliSec: millis).$1;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      controller: c,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType, onTap: () => Get.back()),
      title: tripText('trip_detail_title', {'id': '${widget.reservationId}'}),
      isShowBGOnLoader: false,
      loader: LottieLoaders.three_dots_loader,
      body: inspScale(
        context,
        Obx(() {
          c.isLoading.value;
          hub.isLoading.value;
          return GetBuilder<TripDetailController>(
            tag: _tag,
            builder: (_) => GetBuilder<ReservationInspectionsController>(tag: _tag, builder: (_) => _content()),
          );
        }),
      ),
    );
  }

  Widget _content() {
    if (c.reservation == null) {
      if (!c.loaded) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          InspBanner(text: c.loadError ?? tripText('trip_load_failed'), tone: BadgeTone.danger),
          const SizedBox(height: 14),
          InspButton(label: tripText('trip_retry'), onTap: c.load),
        ]),
      );
    }
    final reservation = c.reservation;
    final summary = TripSummary.of(reservation);
    return TripDetailView(
      key: ValueKey('trip-detail-${tripDetailTabsFor(reservation, disputeLoaded: hub.dispute != null).length}'),
      reservation: reservation,
      initialTab: widget.initialTab,
      disputeLoaded: hub.dispute != null,
      canWriteReview: c.pendingReview != null,
      onWriteReview: _review,
      onCancel: canCancelTrip(summary) ? _cancel : null,
      onReceipt: _receipt,
      onInbox: _readThread() != null ? _inbox : null,
      onOpenVehicle: _vehicle,
      formatDate: _date,
      inspectionsTab: _inspections(),
      disputeTab: _dispute(),
    );
  }

  Widget _inspections() {
    if (!hub.loaded) {
      return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
    }
    if (hub.loadError != null) {
      return Column(children: [
        InspBanner(text: hub.loadError!, tone: BadgeTone.danger),
        const SizedBox(height: 12),
        InspButton(label: inspText('edl_retry'), onTap: hub.load),
      ]);
    }
    return ReservationInspectionsView(
      viewerRole: hub.viewerRole,
      checkin: hub.checkin,
      checkout: hub.checkout,
      dispute: hub.dispute,
      history: hub.history,
      guestName: _name(roleGuest),
      hostName: _name(roleHost),
      place: _ctx.place,
      reservationCompleted: TripSummary.of(c.reservation).state == 'completed',
      onOpenStep: _openStep,
      onOpenDispute: _openDispute,
      onOpenPhotos: (ids, index) => Get.to(() => InspPhotoViewer(photoIds: ids, initial: index)),
    );
  }

  Widget? _dispute() {
    final dispute = hub.dispute;
    if (dispute == null) return null;
    final pill = disputeStatusPill(dispute.status);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appColors.textfieldHintColor.withValues(alpha: 0.4)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(inspText('edl_disp_title'), style: inspStyle(15, AppFont.semiBold))),
          InspBadge(text: inspText(pill.textKey), tone: pill.tone),
        ]),
        const SizedBox(height: 8),
        Text(tripText('trip_dispute_text'), style: inspStyle(13, AppFont.regular)),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: InspButton(
              key: const ValueKey('trip-open-dispute'), label: tripText('trip_see_dispute'), onTap: _openDispute),
        ),
        SizedBox(height: AppDimen.startMargin / 2),
      ]),
    );
  }
}
