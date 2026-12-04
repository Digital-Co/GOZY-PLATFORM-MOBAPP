import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/inspection/inspection_api.dart';
import 'package:gozy/screens/views/inspection/inspection_context.dart';
import 'package:gozy/screens/views/inspection/inspection_dispute_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_step_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_views.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_live.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';

/// State of the "États des lieux" screen of a reservation: both records, the
/// dispute and the history.
class ReservationInspectionsController extends BaseController {
  ReservationInspectionsController({required this.reservationId, InspectionGateway? gateway}) : _gateway = gateway;
  final int reservationId;
  final InspectionGateway? _gateway;
  late final InspectionGateway api = _gateway ?? InspectionApi(this);

  InspectionOutcome? checkin;
  InspectionOutcome? checkout;
  DisputeRecord? dispute;
  List<InspectionHistoryEntry>? history;
  String? loadError;
  bool loaded = false;

  String? get viewerRole =>
      checkin?.viewerRole ?? checkout?.viewerRole ?? checkin?.inspection?.viewerRole ?? checkout?.inspection?.viewerRole;

  StreamSubscription<int?>? _liveSub;

  @override
  void onInit() {
    super.onInit();
    load();
    // Live refresh when the other party acts (client feedback of December 2026).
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
    final a = await api.getInspection(reservationId, inspectionTypeCheckin);
    if (silent && loaded && (a.networkFailure || !a.isOk)) return;
    if (a.networkFailure || !a.isOk) {
      loadError = a.networkFailure ? inspText('edl_err_network') : (a.errorMessage ?? inspText('edl_err_generic'));
    } else {
      loadError = null;
      checkin = a;
      checkout = await api.getInspection(reservationId, inspectionTypeCheckout);
      final d = checkout?.dispute ?? a.dispute;
      if (d != null) {
        dispute = d;
      } else {
        final result = await api.getDispute(reservationId);
        dispute = result.isOk ? result.dispute : null;
      }
      history = await api.getHistory(reservationId) ?? history;
    }
    loaded = true;
    isLoading.value = false;
    update();
  }
}

/// "États des lieux" of a reservation (public entry, see inspection_entry.dart):
/// tracking, departure and return blocks with the double validation and the
/// viewer's action, the damage / dispute banner, a link to the dispute and the
/// history.
class ReservationInspectionsScreen extends CustomStatefulWidget {
  const ReservationInspectionsScreen({super.key, required this.reservationId, this.ctx});
  final int reservationId;
  final InspectionContext? ctx;

  @override
  CustomStatefulWidgetState<ReservationInspectionsScreen> createState() => _ReservationInspectionsScreenState();
}

class _ReservationInspectionsScreenState extends CustomStatefulWidgetState<ReservationInspectionsScreen> {
  late final String _tag = 'edl_${widget.reservationId}_hub';
  late final ReservationInspectionsController c;

  @override
  void initState() {
    c = Get.put(ReservationInspectionsController(reservationId: widget.reservationId), tag: _tag);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ReservationInspectionsController>(tag: _tag);
    super.dispose();
  }

  String _name(String role) {
    final fromCtx = role == roleGuest ? widget.ctx?.guestName : widget.ctx?.hostName;
    if ((fromCtx ?? '').isNotEmpty) return fromCtx!;
    for (final record in [c.checkin?.inspection, c.checkout?.inspection]) {
      for (final row in record?.validations ?? const <InspectionValidation>[]) {
        if (row.role == role && (row.name ?? '').trim().isNotEmpty) return row.name!.trim();
      }
    }
    final agreement = c.dispute?.amicableAgreement;
    return (role == roleGuest ? agreement?.guestName : agreement?.hostName) ?? '';
  }

  Future<void> _openStep(String type) async {
    final key = await Get.to<String>(() => InspectionStepScreen(reservationId: widget.reservationId, type: type, ctx: widget.ctx));
    if (key != null) c.showSnackBar(inspText(key), isltralign: true);
    await c.load();
  }

  Future<void> _openDispute() async {
    await Get.to(() => InspectionDisputeScreen(reservationId: widget.reservationId, ctx: widget.ctx));
    await c.load();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      controller: c,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType, onTap: () => Get.back()),
      title: inspText('edl_hub_title'),
      isShowBGOnLoader: false,
      loader: LottieLoaders.three_dots_loader,
      body: inspScale(
        context,
        Obx(() {
          c.isLoading.value;
          return GetBuilder<ReservationInspectionsController>(tag: _tag, builder: (_) => _content(context));
        }),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (!c.loaded) return const SizedBox.shrink();
    if (c.loadError != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          InspBanner(text: c.loadError!, tone: BadgeTone.danger),
          const SizedBox(height: 14),
          InspButton(label: inspText('edl_retry'), onTap: c.load),
        ]),
      );
    }
    return RefreshIndicator(
      onRefresh: c.load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(AppDimen.startMargin - 8, 8, AppDimen.startMargin - 8, 32),
        children: [
          if (widget.ctx != null) InspSummaryCard(ctx: widget.ctx!),
          ReservationInspectionsView(
            viewerRole: c.viewerRole,
            checkin: c.checkin,
            checkout: c.checkout,
            dispute: c.dispute,
            history: c.history,
            guestName: _name(roleGuest),
            hostName: _name(roleHost),
            place: widget.ctx?.place ?? '',
            reservationCompleted: widget.ctx?.reservationState == 'completed',
            onOpenStep: _openStep,
            onOpenDispute: _openDispute,
            onOpenPhotos: (ids, index) => Get.to(() => InspPhotoViewer(photoIds: ids, initial: index)),
          ),
        ],
      ),
    );
  }
}

/// Pure body of the "États des lieux" screen (tested without a server).
class ReservationInspectionsView extends StatelessWidget {
  const ReservationInspectionsView({
    super.key,
    required this.viewerRole,
    required this.checkin,
    required this.checkout,
    this.dispute,
    this.history,
    this.guestName = '',
    this.hostName = '',
    this.place = '',
    this.reservationCompleted = false,
    required this.onOpenStep,
    required this.onOpenDispute,
    this.onOpenPhotos,
  });
  final String? viewerRole;
  final InspectionOutcome? checkin;
  final InspectionOutcome? checkout;
  final DisputeRecord? dispute;
  final List<InspectionHistoryEntry>? history;
  final String guestName;
  final String hostName;
  final String place;
  final bool reservationCompleted;
  final ValueChanged<String> onOpenStep;
  final VoidCallback onOpenDispute;
  final void Function(List<int> ids, int index)? onOpenPhotos;

  Widget? _action(String type, InspectionOutcome? outcome) {
    final key = blockActionKey(record: outcome?.inspection, type: type, viewerRole: viewerRole, stepOpen: outcome?.windowOpen ?? false);
    if (key == null) return null;
    return InspButton(key: ValueKey('edl-open-$type'), label: inspText(key), onTap: () => onOpenStep(type));
  }

  @override
  Widget build(BuildContext context) {
    final a = checkin?.inspection;
    final b = checkout?.inspection;
    final disabled = (checkin?.isDisabled ?? false) || (checkout?.isDisabled ?? false);
    final banner = damageBanner(b, hasDispute: dispute != null);
    final returnAction = _action(inspectionTypeCheckout, checkout);
    final disputeButton = dispute == null
        ? null
        : InspButton(
            key: const ValueKey('edl-open-dispute'),
            label: inspText('edl_see_dispute'),
            primary: returnAction == null,
            danger: dispute!.isActive,
            onTap: onOpenDispute,
          );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      InspectionTrackingCard(checkin: a, checkout: b, reservationCompleted: reservationCompleted),
      if (disabled) ...[
        InspBanner(text: inspText('edl_window_disabled'), tone: BadgeTone.neutral),
        const SizedBox(height: 12),
      ],
      InspectionBlockCard(
        type: inspectionTypeCheckin,
        record: a,
        guestName: guestName,
        hostName: hostName,
        place: place,
        onOpenPhotos: onOpenPhotos,
        action: _action(inspectionTypeCheckin, checkin),
      ),
      InspectionBlockCard(
        type: inspectionTypeCheckout,
        record: b,
        guestName: guestName,
        hostName: hostName,
        place: place,
        onOpenPhotos: onOpenPhotos,
        action: returnAction == null && disputeButton == null
            ? null
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (returnAction != null) returnAction,
                if (returnAction != null && disputeButton != null) const SizedBox(height: 8),
                if (disputeButton != null) disputeButton,
              ]),
      ),
      if (banner != null) ...[
        InspBanner(
            key: const ValueKey('edl-damage-banner'),
            tone: banner.tone,
            title: inspText(banner.titleKey),
            text: inspText(banner.textKey)),
        const SizedBox(height: 12),
      ],
      if (history != null)
        InspCard(
          key: const ValueKey('edl-history'),
          title: inspText('edl_history_title'),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(inspText('edl_history_show', {'count': '${history!.length}'}), style: inspStyle(13, AppFont.medium)),
              children: [InspectionHistoryList(entries: history!)],
            ),
          ),
        ),
    ]);
  }
}
