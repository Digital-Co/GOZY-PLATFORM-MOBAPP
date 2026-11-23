import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_document_card.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Builds the card of a requirement wired to a [KycScreenModel]: sending
/// reloads the model, and every card is disabled while one is sending.
Widget buildKycCard(
  KycScreenModel model,
  KycRequirementInfo item, {
  KycFilePicker picker = const DeviceKycFilePicker(),
  KycPreviewLoader? previewLoader,
  bool compact = false,
  bool vehicle = false,
}) {
  return KycDocumentCard(
    key: ValueKey('kyc-doc-${item.typeCode}'),
    item: item,
    onSave: model.saveDocument,
    onSaveBirthDate: model.saveBirthDate,
    onSaveNumber: model.saveLicenseNumber,
    picker: picker,
    previewLoader: previewLoader ?? defaultKycPreviewLoader(),
    disabled: model.busy,
    compact: compact,
    vehicle: vehicle,
  );
}

/// Session gone (401): says so once, whatever the screen shows.
class KycSessionBanner extends StatelessWidget {
  const KycSessionBanner({super.key, required this.onLogin});

  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('kyc-session-banner'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: OrpColors.bad.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OrpColors.bad.withValues(alpha: 0.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kycText('kyc_session_expired'), style: orpStyle(13.5, AppFont.semiBold, color: OrpColors.bad)),
        const SizedBox(height: 8),
        KycButton(label: kycText('kyc_log_in_again'), onTap: onLogin, filled: true),
      ]),
    );
  }
}

/// Opened from a booking: "Once your documents are sent, go back to your booking in progress." and the
/// button "Back to my booking" (Web `bkKycReturnBanner` / `bkKycReturnLink`).
class KycReturnBanner extends StatelessWidget {
  const KycReturnBanner({super.key, required this.onReturn});

  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('kyc-return-banner'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: OrpColors.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OrpColors.accent.withValues(alpha: 0.45)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Semantics(liveRegion: true, child: Text(kycText('kyc_return_banner'), style: orpStyle(13.5, AppFont.regular, height: 1.35))),
        const SizedBox(height: 8),
        KycButton(key: const ValueKey('kyc-return-booking'), label: kycText('kyc_return_link'), icon: Icons.arrow_back, onTap: onReturn),
      ]),
    );
  }
}
