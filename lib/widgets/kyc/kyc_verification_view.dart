import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_owner_form.dart';
import 'package:gozy/widgets/kyc/kyc_steps_help.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Body of the "Identity verification (KYC)" screen for one audience
/// (renter or owner): loading, error, or the status, the expiry banner and the
/// documents the server asks for. Everything displayed comes from `getMyKyc`.
class KycVerificationView extends StatelessWidget {
  const KycVerificationView({
    super.key,
    required this.audience,
    required this.overview,
    required this.isLoading,
    required this.cardBuilder,
    required this.onRetry,
    required this.onSaveProfile,
    required this.onSubmitOwner,
    this.loadFailure,
    this.onLogin,
    this.countries,
    this.disabled = false,
  });

  /// `renter` or `owner`.
  final String audience;
  final KycOverview? overview;
  final bool isLoading;
  final KycFailure? loadFailure;
  final Widget Function(KycRequirementInfo item) cardBuilder;
  final VoidCallback onRetry;
  final VoidCallback? onLogin;
  final KycSaveProfile onSaveProfile;
  final KycSubmitOwner onSubmitOwner;
  final List<KycCountry>? countries;
  final bool disabled;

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
    final owner = audience == 'owner';
    final ownerHint = owner ? kycOwnerHintKey(data.profile) : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isLoading) const KycRefreshingLine(),
        KycSteps(state: data.state?.state),
        if (loadFailure != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(kycFailureText(loadFailure!), key: const ValueKey('kyc-refresh-error'), style: orpStyle(13, AppFont.semiBold, color: OrpColors.bad)),
          ),
        KycExpiryBanner(notices: notices),
        KycStatusPanel(state: data.state),
        if (ownerHint != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Semantics(
              liveRegion: true,
              child: Text(kycText(ownerHint), key: const ValueKey('kyc-owner-hint'), style: orpStyle(13, AppFont.semiBold, color: OrpColors.accent)),
            ),
          ),
        if (owner)
          KycOwnerForm(
            // A new audience (type of account saved) keeps the typed values; the form reads the saved type.
            key: const ValueKey('kyc-owner-form'),
            overview: data,
            onSaveProfile: onSaveProfile,
            onSubmit: onSubmitOwner,
            cardBuilder: cardBuilder,
            countries: countries,
            disabled: disabled,
          )
        else ...[
          OrpSectionTitle(kycText('kyc_my_documents')),
          Text(kycText('kyc_renter_hint'), style: orpStyle(13, AppFont.regular, color: OrpColors.muted)),
          const SizedBox(height: 10),
          if (data.requirements.isEmpty)
            OrpCard(child: Text(kycText('kyc_no_requirement'), style: orpStyle(13.5, AppFont.regular)))
          else
            for (final item in data.requirements) Padding(padding: const EdgeInsets.only(bottom: 12), child: cardBuilder(item)),
        ],
        const SizedBox(height: 16),
        KycHelpBlocks(state: data.state?.state, showBookingBlock: !owner),
        const SizedBox(height: 8),
        Text(kycText('kyc_privacy'), style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
      ],
    );
  }
}
