import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Progress of the verification: Information, Documents, Under review, Validation.
/// The current step comes from the state computed by the server (information only).
class KycSteps extends StatelessWidget {
  const KycSteps({super.key, required this.state});

  final String? state;

  @override
  Widget build(BuildContext context) {
    final current = kycStepIndex(state);
    final validated = state == 'validated';
    return Semantics(
      container: true,
      label: kycText('kyc_steps_label'),
      child: Padding(
        key: const ValueKey('kyc-steps'),
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < kycStepKeys.length; i++)
              Expanded(child: _step(i + 1, kycStepKeys[i], current, validated)),
          ],
        ),
      ),
    );
  }

  Widget _step(int number, String key, int current, bool validated) {
    final done = number < current || (validated && number == current);
    final active = number == current && !done;
    final color = done ? OrpColors.good : (active ? OrpColors.accent : OrpColors.muted);
    return Semantics(
      key: ValueKey('kyc-step-$number'),
      selected: number == current,
      child: Column(children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: done || active ? color : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5),
          ),
          child: done
              ? const Icon(Icons.check, size: 16, color: Colors.white)
              : Text('$number', style: orpStyle(13, AppFont.bold, color: active ? Colors.white : color)),
        ),
        const SizedBox(height: 4),
        Text(
          kycText(key),
          textAlign: TextAlign.center,
          maxLines: 2,
          style: orpStyle(11.5, active ? AppFont.bold : AppFont.regular, color: active ? OrpColors.text : OrpColors.muted),
        ),
      ]),
    );
  }
}

/// The help column of the Web, folded on mobile: why this verification, booking not available yet
/// (renter, until validated), frequently asked questions.
class KycHelpBlocks extends StatelessWidget {
  const KycHelpBlocks({super.key, required this.state, this.showBookingBlock = true});

  final String? state;

  /// Renter page: "Booking not available yet" while the KYC is not validated.
  final bool showBookingBlock;

  @override
  Widget build(BuildContext context) {
    const faq = [
      ('kyc_faq_docs_q', 'kyc_faq_docs_a'),
      ('kyc_faq_delay_q', 'kyc_faq_delay_a'),
      ('kyc_faq_refused_q', 'kyc_faq_refused_a'),
    ];
    return Column(
      key: const ValueKey('kyc-help'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showBookingBlock && state != 'validated')
          Container(
            key: const ValueKey('kyc-booking-blocked'),
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kycToneColor(KycTone.warning).withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kycToneColor(KycTone.warning).withValues(alpha: 0.45)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(kycText('kyc_blocked_title'), style: orpStyle(14, AppFont.bold)),
              const SizedBox(height: 4),
              Text(kycText('kyc_blocked_text'), style: orpStyle(13, AppFont.regular, color: OrpColors.muted, height: 1.35)),
            ]),
          ),
        _Fold(
          id: 'why',
          title: kycText('kyc_why_title'),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final key in const ['kyc_why_one', 'kyc_why_two', 'kyc_why_three', 'kyc_why_four'])
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle_outline, size: 16, color: OrpColors.good),
                  const SizedBox(width: 6),
                  Expanded(child: Text(kycText(key), style: orpStyle(13, AppFont.regular))),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 8),
        OrpCard(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(kycText('kyc_faq_title'), style: orpStyle(14, AppFont.bold)),
            for (final (question, answer) in faq)
              _Fold(id: question, title: kycText(question), plain: true, child: Text(kycText(answer), style: orpStyle(13, AppFont.regular, color: OrpColors.muted))),
          ]),
        ),
      ],
    );
  }
}

/// One folded help block (opened by a tap, closed by default).
class _Fold extends StatelessWidget {
  const _Fold({required this.id, required this.title, required this.child, this.plain = false});

  final String id;
  final String title;
  final Widget child;
  final bool plain;

  @override
  Widget build(BuildContext context) {
    final tile = Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: ValueKey('kyc-fold-$id'),
        tilePadding: EdgeInsets.symmetric(horizontal: plain ? 0 : 12),
        childrenPadding: EdgeInsets.fromLTRB(plain ? 0 : 12, 0, plain ? 0 : 12, 10),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        minTileHeight: kycMinTouch,
        title: Text(title, style: orpStyle(plain ? 13.5 : 14, plain ? AppFont.semiBold : AppFont.bold)),
        children: [child],
      ),
    );
    return plain ? tile : OrpCard(padding: EdgeInsets.zero, child: tile);
  }
}
