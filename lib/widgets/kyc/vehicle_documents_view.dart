import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// "Vehicle documents (optional)": the four slots of RF-VEH-02 as the server
/// returns them (`getListingDocuments`). Nothing is required: the owner can
/// continue without any document and add them later.
class VehicleDocumentsView extends StatelessWidget {
  const VehicleDocumentsView({
    super.key,
    required this.overview,
    required this.isLoading,
    required this.cardBuilder,
    required this.onRetry,
    this.loadFailure,
    this.onLogin,
    this.showTitle = true,
  });

  final KycOverview? overview;
  final bool isLoading;
  final KycFailure? loadFailure;
  final Widget Function(KycRequirementInfo item) cardBuilder;
  final VoidCallback onRetry;
  final VoidCallback? onLogin;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final data = overview;
    if (data == null) {
      if (isLoading) return const KycLoadingView();
      final failure = loadFailure;
      final session = failure?.sessionExpired ?? false;
      return KycErrorView(
        message: session ? kycText('kyc_session_expired') : (failure == null ? kycText('kyc_load_error') : kycFailureText(failure)),
        onRetry: onRetry,
        onLogin: session ? onLogin : null,
      );
    }
    final notices = kycExpiryNotices(data.requirements);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isLoading) const KycRefreshingLine(),
        if (showTitle) ...[
          Semantics(header: true, child: Text(kycText('kyc_vehicle_title'), style: orpStyle(17, AppFont.bold))),
          const SizedBox(height: 6),
        ],
        Text(kycText('kyc_vehicle_hint'), style: orpStyle(13, AppFont.regular, color: OrpColors.muted, height: 1.35)),
        const SizedBox(height: 12),
        // An expired document is shown (badge and alert); it unpublishes nothing in phase 1.
        KycExpiryBanner(notices: notices),
        if (data.requirements.isEmpty)
          OrpCard(child: Text(kycText('kyc_no_requirement'), style: orpStyle(13.5, AppFont.regular)))
        else
          for (final item in data.requirements) Padding(padding: const EdgeInsets.only(bottom: 12), child: cardBuilder(item)),
        const SizedBox(height: 4),
        Text(kycText('kyc_vehicle_later'), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
      ],
    );
  }
}

/// One badge per document on a vehicle of "My vehicles": the label and the
/// color come from the server `displayStatus`; the days from `daysLeft`.
class VehicleDocumentBadgesView extends StatelessWidget {
  const VehicleDocumentBadgesView({super.key, required this.requirements, this.onManage});

  final List<KycRequirementInfo> requirements;

  /// Opens the documents of the vehicle (add or replace).
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    if (requirements.isEmpty) return const SizedBox.shrink();
    final notices = kycExpiryNotices(requirements);
    final replacing = requirements.any((r) => r.document != null);
    return Container(
      key: const ValueKey('kyc-vehicle-badges'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kycText('kyc_vehicle_title_short'), style: orpStyle(13.5, AppFont.bold)),
        const SizedBox(height: 8),
        Wrap(spacing: 10, runSpacing: 8, children: [
          for (final item in requirements)
            Column(
              key: ValueKey('kyc-vehicle-badge-${item.typeCode}'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kycCustomTitle(item) ?? kycText(kycTypeKey(item.typeCode)),
                  style: orpStyle(11.5, AppFont.regular, color: OrpColors.muted),
                ),
                const SizedBox(height: 2),
                KycBadge(badge: kycBadge(item.displayStatus, daysLeft: item.document?.daysLeft, vehicle: true)),
              ],
            ),
        ]),
        for (final notice in notices)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(
                kycToneIcon(notice.kind == KycNoticeKind.expired ? KycTone.danger : KycTone.warning),
                size: 15,
                color: kycToneColor(notice.kind == KycNoticeKind.expired ? KycTone.danger : KycTone.warning),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  kycNoticeLine(notice),
                  key: ValueKey('kyc-vehicle-alert-${notice.typeCode}'),
                  style: orpStyle(
                    12.5,
                    AppFont.semiBold,
                    color: kycToneColor(notice.kind == KycNoticeKind.expired ? KycTone.danger : KycTone.warning),
                  ),
                ),
              ),
            ]),
          ),
        if (onManage != null) ...[
          const SizedBox(height: 8),
          KycButton(
            key: const ValueKey('kyc-vehicle-manage'),
            label: kycText(replacing ? 'kyc_vehicle_manage' : 'kyc_vehicle_add'),
            onTap: onManage,
          ),
        ],
      ]),
    );
  }
}
