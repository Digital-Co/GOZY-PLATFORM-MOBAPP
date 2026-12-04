import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/graphql/inspection/__generated__/reservation_inspection_fragment.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/reservation_inspection_fragment.req.gql.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/inspection/inspection_context.dart';
import 'package:gozy/screens/views/inspection/inspection_dispute_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_hub_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_step_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_live.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';

export 'package:gozy/screens/views/inspection/inspection_views.dart' show InspectionStatusPill;

// Public entry points of the departure / return inspections and of the
// dispute, for the reservation lists and detail (H6) and the push
// notifications (H3). Everything is opened by `reservationId`; the optional
// [InspectionContext] only adds the names, place and period to the screens.

/// "États des lieux" of a reservation: both blocks, actions, dispute link and
/// history.
Future<void> openReservationInspections(int reservationId, {InspectionContext? ctx}) async {
  await Get.to(() => ReservationInspectionsScreen(reservationId: reservationId, ctx: ctx));
  InspectionLive.notify(reservationId);
}

/// "État des lieux aller" ([inspectionTypeCheckin]) or "retour"
/// ([inspectionTypeCheckout]). Shows the confirmation message of the action
/// done there and returns its text key (null when nothing was done).
Future<String?> openInspectionStep(int reservationId, String type, {InspectionContext? ctx}) async {
  final key = await Get.to<String>(() => InspectionStepScreen(reservationId: reservationId, type: type, ctx: ctx));
  if (key != null) Get.rawSnackbar(message: inspText(key), duration: const Duration(seconds: 3));
  // The lists and details behind show the new status (client feedback of December 2026).
  InspectionLive.notify(reservationId);
  return key;
}

/// "Litige" of a reservation.
Future<void> openReservationDispute(int reservationId, {InspectionContext? ctx}) async {
  await Get.to(() => InspectionDisputeScreen(reservationId: reservationId, ctx: ctx));
  InspectionLive.notify(reservationId);
}

GreservationInspectionFragmentData? _cached(int? id) {
  if (id == null) return null;
  try {
    return FerryLoggerClient.client?.cache.readFragment(GreservationInspectionFragmentReq((b) => b..idFields = {'id': id}));
  } catch (_) {
    return null;
  }
}

/// Derived status of a reservation sent with the lists (`inspectionStatus`).
String? inspectionStatusOf(dynamic item) {
  try {
    final direct = item.inspectionStatus;
    if (direct is String) return direct;
  } catch (_) {}
  return _cached(_idOf(item))?.inspectionStatus;
}

/// False only when the server says the feature is switched off.
bool inspectionEnabledOf(dynamic item) {
  try {
    final direct = item.inspectionEnabled;
    if (direct is bool) return isInspectionEnabled(direct);
  } catch (_) {}
  return isInspectionEnabled(_cached(_idOf(item))?.inspectionEnabled);
}

InspectionStepInfo? _stepFrom(dynamic step) {
  if (step == null) return null;
  try {
    return InspectionStepInfo(status: step.status as String?, open: step.open == true, awaitingViewer: step.awaitingViewer == true);
  } catch (_) {
    return null;
  }
}

/// Steps sent by the API for the viewer (`inspectionSteps`): null when the
/// server does not send them.
({InspectionStepInfo? checkin, InspectionStepInfo? checkout})? inspectionStepsOf(dynamic item) {
  dynamic steps;
  try {
    steps = item.inspectionSteps;
  } catch (_) {}
  steps ??= _cached(_idOf(item))?.inspectionSteps;
  if (steps == null) return null;
  dynamic checkin, checkout;
  try {
    checkin = steps.checkin;
    checkout = steps.checkout;
  } catch (_) {}
  final a = _stepFrom(checkin);
  final b = _stepFrom(checkout);
  if (a == null && b == null) return null;
  return (checkin: a, checkout: b);
}

int? _idOf(dynamic item) {
  try {
    final id = item?.id;
    return id is int ? id : null;
  } catch (_) {
    return null;
  }
}

/// "État des lieux aller" / "État des lieux retour" buttons (with their
/// status) of the trips and bookings lists and of the reservation detail.
/// Nothing is shown for a reservation that is not confirmed or when the
/// feature is off. A "Litige" link appears while the derived status says so.
class InspectionEntryRow extends StatelessWidget {
  const InspectionEntryRow({super.key, required this.item, required this.isOwner});
  final dynamic item;
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final ctx = InspectionContext.fromReservation(item, isOwner: isOwner);
    if (ctx.reservationId == 0 || !inspectionEnabledOf(item)) return const SizedBox.shrink();
    final settled = ctx.reservationState == 'approved' || ctx.reservationState == 'completed';
    final steps = inspectionStepsOf(item);
    final checkin = inspectionStepEntryFor(
        step: steps?.checkin, isOwner: ctx.isOwner, type: inspectionTypeCheckin, legacyVisible: settled);
    final checkout = inspectionStepEntryFor(
        step: steps?.checkout, isOwner: ctx.isOwner, type: inspectionTypeCheckout, legacyVisible: settled);
    final global = inspectionStatusOf(item);
    final badge = globalStatusBadge(global);
    final hasDispute = global == 'dispute' || global == 'dispute_closed';
    if (!checkin.visible && !checkout.visible) return const SizedBox.shrink();
    return inspScale(
      context,
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (badge != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InspBadge(text: inspText(badge.textKey), tone: badge.tone),
            ),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (checkin.visible)
              Expanded(
                child: _EntryButton(
                  key: const ValueKey('edl-entry-checkin'),
                  label: inspText('edl_departure_title'),
                  icon: checkin.readOnly ? Icons.visibility_outlined : Icons.login,
                  status: checkin,
                  onTap: () => openInspectionStep(ctx.reservationId, inspectionTypeCheckin, ctx: ctx),
                ),
              ),
            if (checkin.visible && checkout.visible) const SizedBox(width: 8),
            if (checkout.visible)
              Expanded(
                child: _EntryButton(
                  key: const ValueKey('edl-entry-checkout'),
                  label: inspText('edl_return_title'),
                  icon: checkout.readOnly ? Icons.visibility_outlined : Icons.logout,
                  status: checkout,
                  onTap: () => openInspectionStep(ctx.reservationId, inspectionTypeCheckout, ctx: ctx),
                ),
              ),
          ]),
          Wrap(spacing: 4, children: [
            TextButton(
              key: const ValueKey('edl-entry-all'),
              onPressed: () => openReservationInspections(ctx.reservationId, ctx: ctx),
              child: Text(inspText('edl_hub_title'), style: inspStyle(13, AppFont.medium, color: appColors.primaryColor)),
            ),
            if (hasDispute)
              TextButton(
                key: const ValueKey('edl-entry-dispute'),
                onPressed: () => openReservationDispute(ctx.reservationId, ctx: ctx),
                child: Text(inspText('edl_see_dispute'), style: inspStyle(13, AppFont.medium, color: appColors.errorRed)),
              ),
          ]),
        ]),
      ),
    );
  }
}

class _EntryButton extends StatelessWidget {
  const _EntryButton({super.key, required this.label, required this.icon, required this.onTap, this.status});
  final InspectionStepEntry? status;
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusKey = status?.statusKey;
    final button = Semantics(
      button: true,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: appColors.primaryColor),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 16, color: appColors.primaryColor),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: inspStyle(13, AppFont.medium, color: appColors.primaryColor)),
            ),
          ]),
        ),
      ),
    );
    if (statusKey == null) return button;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      button,
      const SizedBox(height: 4),
      Align(alignment: AlignmentDirectional.centerStart, child: InspBadge(text: inspText(statusKey), tone: status!.statusTone)),
    ]);
  }
}
