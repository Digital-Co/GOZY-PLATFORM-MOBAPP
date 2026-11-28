import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart' show appColors;
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_logic.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_texts.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Screen "Identity verification" before the booking information (design
/// Docs/design-references/kyc-avant-reservation.jpg, Web KycStepView). Presentational only.
class BookingKycStepView extends StatelessWidget {
  const BookingKycStepView({
    super.key,
    required this.model,
    required this.onAdd,
    required this.onContinue,
    this.onBack,
  });

  final BookingKycModel model;
  final ValueChanged<String> onAdd;
  final VoidCallback onContinue;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final accent = OrpColors.accent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(bkText('bk_kyc_title'),
              key: const ValueKey('bk-kyc-title'),
              textAlign: TextAlign.center,
              style: orpStyle(26, AppFont.bold)),
        ),
        const SizedBox(height: 10),
        Center(
          child: Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(2)),
          ),
        ),
        const SizedBox(height: 22),
        Text(bkText('bk_kyc_subtitle'), style: orpStyle(21, AppFont.bold)),
        const SizedBox(height: 8),
        Text(bkText('bk_kyc_lead'), style: orpStyle(15.5, AppFont.regular, color: OrpColors.muted, height: 1.4)),
        const SizedBox(height: 20),
        _DocumentCard(rows: model.askedRows, onAdd: onAdd),
        const SizedBox(height: 22),
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Icon(Icons.lock_outline, size: 26, color: OrpColors.text),
          Container(
              width: 1, height: 40, margin: const EdgeInsets.symmetric(horizontal: 12), color: OrpColors.border),
          Expanded(
            child: Text(bkText('bk_kyc_privacy'), style: orpStyle(14.5, AppFont.regular, color: OrpColors.muted, height: 1.35)),
          ),
        ]),
        const SizedBox(height: 22),
        Semantics(
          liveRegion: true,
          child: Text(
            bkText(model.awaitingValidation ? 'bk_kyc_awaiting_note' : 'bk_kyc_continue_help'),
            key: ValueKey(model.awaitingValidation ? 'bk-kyc-awaiting' : 'bk-kyc-help'),
            textAlign: TextAlign.center,
            style: orpStyle(14, AppFont.regular, color: OrpColors.muted, height: 1.4),
          ),
        ),
        const SizedBox(height: 14),
        _ContinueButton(enabled: model.canContinue, onTap: onContinue),
        if (model.awaitingValidation && onBack != null) ...[
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              key: const ValueKey('bk-kyc-back-to-cars'),
              onPressed: onBack,
              child: Text(bkText('bk_kyc_back_to_cars'),
                  style: orpStyle(15, AppFont.semiBold, color: accent).copyWith(decoration: TextDecoration.underline)),
            ),
          ),
        ],
      ],
    );
  }
}

class _DocumentCard extends StatelessWidget {
  const _DocumentCard({required this.rows, required this.onAdd});

  final List<BookingKycRow> rows;
  final ValueChanged<String> onAdd;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      if (i > 0) children.add(Divider(height: 1, color: OrpColors.border));
      children.add(_DocumentRow(row: rows[i], onAdd: onAdd));
    }
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: OrpColors.border),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(children: children),
    );
  }
}

class _DocumentRow extends StatelessWidget {
  const _DocumentRow({required this.row, required this.onAdd});

  final BookingKycRow row;
  final ValueChanged<String> onAdd;

  @override
  Widget build(BuildContext context) {
    final title = bkText(row.titleKey);
    final hintKey = bookingKycRowHintKey(row);
    final warn = row.rejected || row.expired;
    return Padding(
      key: ValueKey('bk-kyc-row-${row.typeCode}'),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: OrpColors.card, borderRadius: BorderRadius.circular(12)),
          child: Icon(row.isLicence ? Icons.directions_car_filled_outlined : Icons.badge_outlined,
              size: 26, color: OrpColors.text),
        ),
        Container(width: 1, height: 44, margin: const EdgeInsets.symmetric(horizontal: 12), color: OrpColors.border),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: orpStyle(16, AppFont.bold)),
            const SizedBox(height: 3),
            Text(bkText(hintKey),
                style: orpStyle(13.5, AppFont.regular, color: warn ? OrpColors.bad : OrpColors.muted, height: 1.3)),
          ]),
        ),
        const SizedBox(width: 10),
        if (row.added)
          Semantics(
            label: '$title : ${bkText('bk_kyc_added')}',
            excludeSemantics: true,
            child: Container(
              key: ValueKey('bk-kyc-added-${row.typeCode}'),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: OrpColors.good.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.check, size: 16, color: OrpColors.good),
                const SizedBox(width: 4),
                Text(bkText('bk_kyc_added'), style: orpStyle(14, AppFont.semiBold, color: OrpColors.good)),
              ]),
            ),
          )
        else
          Semantics(
            button: true,
            label: '${bkText('bk_kyc_add')} : $title',
            excludeSemantics: true,
            child: ElevatedButton(
              key: ValueKey('bk-kyc-add-${row.typeCode}'),
              onPressed: () => onAdd(row.typeCode),
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.primaryColor,
                foregroundColor: appColors.buttonTextColor,
                minimumSize: const Size(48, 44),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(bkText('bk_kyc_add'), style: orpStyle(14.5, AppFont.semiBold, color: appColors.buttonTextColor)),
            ),
          ),
      ]),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  const _ContinueButton({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        key: const ValueKey('bk-kyc-continue'),
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          // App button colours: dark navy in light mode, blue in dark mode (was black, invisible in dark mode).
          backgroundColor: appColors.primaryColor,
          foregroundColor: appColors.buttonTextColor,
          disabledBackgroundColor: appColors.primaryColor.withValues(alpha: 0.3),
          disabledForegroundColor: appColors.buttonTextColor.withValues(alpha: 0.8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(bkText('bk_kyc_continue'), style: orpStyle(17, AppFont.semiBold, color: appColors.buttonTextColor)),
      ),
    );
  }
}

/// Permanent banner of the payment page (replaces the short-lived alert): "missing" while a document
/// is still to add, "pending" once both are deposited. Hidden once the KYC is validated. When the server
/// refused the booking, its message is shown as is.
class BookingKycBanner extends StatelessWidget {
  const BookingKycBanner({super.key, this.model, this.serverMessage, this.onGo});

  final BookingKycModel? model;

  /// errorMessage of a KYC refusal of createReservation, shown as is.
  final String? serverMessage;
  final VoidCallback? onGo;

  /// Kind of banner to show, or null when none (validated KYC, or nothing known and no refusal).
  static String? kindOf(BookingKycModel? model, {bool serverRefused = false}) {
    if (model != null && model.validated) return null;
    if (model == null && !serverRefused) return null;
    return model != null && model.awaitingValidation ? 'pending' : 'missing';
  }

  @override
  Widget build(BuildContext context) {
    final message = (serverMessage ?? '').trim();
    final kind = kindOf(model, serverRefused: message.isNotEmpty);
    if (kind == null) return const SizedBox.shrink();
    final pending = kind == 'pending';
    final color = pending ? OrpColors.upcoming : OrpColors.pending;
    final text = message.isNotEmpty ? message : bkText(pending ? 'bk_kyc_banner_pending' : 'bk_kyc_banner_missing');
    return Semantics(
      liveRegion: true,
      child: Container(
        key: ValueKey('bk-kyc-banner-$kind'),
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(text, style: orpStyle(14, AppFont.medium, height: 1.35)),
          if (!pending && onGo != null)
            TextButton(
              key: const ValueKey('bk-kyc-banner-link'),
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(48, 40)),
              onPressed: onGo,
              child: Text(bkText('bk_kyc_banner_missing_link'),
                  style: orpStyle(14, AppFont.semiBold, color: color).copyWith(decoration: TextDecoration.underline)),
            ),
        ]),
      ),
    );
  }
}

/// "You have a booking in progress…" + "Resume my booking" (Web KycVerification without returnTo).
class PendingBookingResumeBanner extends StatelessWidget {
  const PendingBookingResumeBanner({super.key, required this.onResume});

  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('bk-kyc-resume-banner'),
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: OrpColors.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OrpColors.accent.withValues(alpha: 0.45)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(bkText('bk_kyc_resume_banner'), style: orpStyle(14, AppFont.regular, height: 1.35)),
        TextButton(
          key: const ValueKey('bk-kyc-resume-link'),
          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(48, 40)),
          onPressed: onResume,
          child: Text(bkText('bk_kyc_resume_link'),
              style: orpStyle(14, AppFont.semiBold, color: OrpColors.accent).copyWith(decoration: TextDecoration.underline)),
        ),
      ]),
    );
  }
}
