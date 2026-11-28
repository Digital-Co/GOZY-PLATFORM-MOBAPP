import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_flow.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_service.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_view.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/kyc/kyc_controller.dart';
import 'package:gozy/screens/views/kyc/kyc_navigation.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_screen_bits.dart';
import 'package:gozy/widgets/kyc/kyc_verification_view.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// "Identity verification (KYC)" (profile menu). Renter documents for everyone,
/// owner documents behind a second tab for owners. From a booking ([forBooking], see
/// `openKycForBooking`): renter documents only, with a way back to the booking.
class KycPage extends CustomStatefulWidget {
  const KycPage({super.key, this.initialAudience, this.forBooking = false, this.onLeave});

  /// `renter` or `owner`: first tab shown.
  final String? initialAudience;

  /// Opened from a booking: renter only, "Back to my booking".
  final bool forBooking;

  /// Called once when the screen goes away, with the last renter state read.
  final void Function(KycExit exit)? onLeave;

  @override
  KycPageState createState() => KycPageState();
}

class KycPageState extends CustomStatefulWidgetState<KycPage> {
  final KycController controller = Get.find();
  final KycPreviewLoader _previewLoader = defaultKycPreviewLoader();

  /// A booking kept on this phone (14 days, lot H H5) while the page is opened from the profile:
  /// "Reprendre ma réservation" banner, like the Web KYC page without a return link.
  bool _hasPendingBooking = false;

  @override
  void initState() {
    isShowLoader = false;
    super.initState();
    controller.open(initial: widget.initialAudience, renterOnly: widget.forBooking);
    if (!widget.forBooking) {
      try {
        _hasPendingBooking = PendingBookingKeeper(PreferencePendingBookingStore()).read() != null;
      } catch (_) {
        _hasPendingBooking = false;
      }
    }
  }

  KycExit _exit({bool backToBooking = false}) =>
      KycExit(state: controller.modelFor('renter').overview?.state?.state, backToBooking: backToBooking);

  @override
  void dispose() {
    widget.onLeave?.call(_exit());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      // The keyboard must not cover the fields (licence number, dates, label): resize and scroll.
      resizeToAvoidBottomInset: true,
      controller: controller,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType),
      title: kycText('kyc_title'),
      isDisableLoader: true,
      body: Obx(() {
        final audience = controller.audience.value;
        final model = controller.modelFor(audience);
        return ListenableBuilder(
          listenable: model,
          builder: (context, _) => RefreshIndicator(
            onRefresh: model.load,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(AppDimen.startMargin, 8, AppDimen.startMargin, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(kycText('kyc_lead'), style: orpStyle(13.5, AppFont.regular, color: OrpColors.muted, height: 1.35)),
                  const SizedBox(height: 12),
                  if (widget.forBooking)
                    KycReturnBanner(onReturn: () => Navigator.of(context).pop(_exit(backToBooking: true))),
                  if (!widget.forBooking && _hasPendingBooking && audience == 'renter') ...[
                    PendingBookingResumeBanner(onResume: () => resumePendingBooking(controller)),
                    const SizedBox(height: 12),
                  ],
                  if (controller.showTabs) ...[_tabs(audience), const SizedBox(height: 12)],
                  if (model.sessionExpired && model.overview != null)
                    KycSessionBanner(onLogin: () => controller.clearLoginSession()),
                  KycVerificationView(
                    audience: audience,
                    overview: model.overview,
                    isLoading: model.isFetching,
                    loadFailure: model.loadFailure,
                    onRetry: model.load,
                    onLogin: () => controller.clearLoginSession(),
                    onSaveProfile: model.saveProfile,
                    onSubmitOwner: model.submitOwner,
                    disabled: model.busy,
                    cardBuilder: (item) => buildKycCard(model, item, previewLoader: _previewLoader),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _tabs(String current) {
    Widget tab(String value, String key) {
      final selected = current == value;
      return Expanded(
        child: Semantics(
          button: true,
          selected: selected,
          child: InkWell(
            key: ValueKey('kyc-tab-$value'),
            borderRadius: BorderRadius.circular(22),
            onTap: () => controller.select(value),
            child: Container(
              constraints: const BoxConstraints(minHeight: kycMinTouch),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? OrpColors.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: OrpColors.accent),
              ),
              child: Text(
                kycText(key),
                textAlign: TextAlign.center,
                style: orpStyle(14, AppFont.semiBold, color: selected ? appColors.buttonTextColor : OrpColors.accent),
              ),
            ),
          ),
        ),
      );
    }

    return Row(children: [tab('renter', 'kyc_tab_renter'), const SizedBox(width: 8), tab('owner', 'kyc_tab_owner')]);
  }
}
