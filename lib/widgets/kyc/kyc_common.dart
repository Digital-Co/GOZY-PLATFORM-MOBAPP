import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart' show appColors;
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Shared pieces of the KYC screens. They reuse the colors, cards and text
/// style of the reporting screens (`OrpColors`, `OrpCard`, `orpStyle`), which
/// already follow the app theme in light and dark mode.

const double kycMinTouch = orpMinTouch;

String kycLocale() => Get.locale?.toString() ?? 'en';

/// Colors of a tone: icon AND text are always shown, never color alone.
Color kycToneColor(KycTone tone) {
  switch (tone) {
    case KycTone.success:
      return OrpColors.good;
    case KycTone.warning:
      return OrpColors.pending;
    case KycTone.danger:
      return OrpColors.bad;
    case KycTone.info:
      return OrpColors.upcoming;
    case KycTone.neutral:
      return OrpColors.muted;
  }
}

IconData kycToneIcon(KycTone tone) {
  switch (tone) {
    case KycTone.success:
      return Icons.check_circle_outline;
    case KycTone.warning:
      return Icons.schedule;
    case KycTone.danger:
      return Icons.error_outline;
    case KycTone.info:
      return Icons.hourglass_empty;
    case KycTone.neutral:
      return Icons.remove_circle_outline;
  }
}

/// Text of a failure: the server message only for a code the app does not know.
String kycFailureText(KycFailure failure) {
  final server = failure.serverMessage;
  final hasServer = server != null && server.trim().isNotEmpty;
  if (hasServer && (failure.preferServerMessage || failure.textKey == 'kyc_error_upload')) return server.trim();
  return kycText(failure.textKey);
}

/// Text of a KYC block returned by a booking or a publication (`kycRequired…`, `kycExpired…`,
/// `kycLicenseNumberRequired`, `kycBirthDateRequired`, `renterUnderage`): the server message as is,
/// the app text only when the server sent none. Null when the code is not a KYC block.
String? kycBlockText({String? errorCode, String? errorMessage}) {
  final block = kycBlockOf(errorCode: errorCode, errorMessage: errorMessage);
  if (block == null) return null;
  return block.message ?? kycText(block.key!);
}

class KycBadge extends StatelessWidget {
  const KycBadge({super.key, required this.badge});

  final KycBadgeInfo badge;

  @override
  Widget build(BuildContext context) {
    final color = kycToneColor(badge.tone);
    final label = kycText(badge.labelKey, badge.params);
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.55)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(kycToneIcon(badge.tone), size: 13, color: color),
            const SizedBox(width: 4),
            Flexible(child: Text(label, style: orpStyle(11.5, AppFont.semiBold, color: color), softWrap: true)),
          ],
        ),
      ),
    );
  }
}

class KycButton extends StatelessWidget {
  const KycButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.filled = false,
    this.busy = false,
  });

  final String label;

  /// Null disables the button (dimmed, no tap).
  final VoidCallback? onTap;
  final IconData? icon;
  final bool filled;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null && !busy;
    final fg = filled ? appColors.buttonTextColor : OrpColors.accent;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kycMinTouch, minWidth: kycMinTouch),
        child: Material(
          color: filled ? OrpColors.accent : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: OrpColors.accent),
          ),
          child: InkWell(
            customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            onTap: enabled ? onTap : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (busy)
                    SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: fg))
                  else if (icon != null)
                    Icon(icon, size: 18, color: fg),
                  if (busy || icon != null) const SizedBox(width: 6),
                  Flexible(
                    child: Text(label, textAlign: TextAlign.center, style: orpStyle(14, AppFont.semiBold, color: fg)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "My KYC status": title and text of the state computed by the server.
class KycStatusPanel extends StatelessWidget {
  const KycStatusPanel({super.key, required this.state});

  final KycStateInfo? state;

  @override
  Widget build(BuildContext context) {
    final view = kycStateView(state?.state);
    final color = kycToneColor(view.tone);
    return OrpCard(
      child: Semantics(
        container: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(kycText('kyc_my_status'), style: orpStyle(16, AppFont.bold)),
                Container(
                  key: const ValueKey('kyc-state-badge'),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withValues(alpha: 0.55)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(kycToneIcon(view.tone), size: 14, color: color),
                    const SizedBox(width: 4),
                    Flexible(child: Text(kycText(view.titleKey), style: orpStyle(12.5, AppFont.semiBold, color: color))),
                  ]),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(kycText(view.textKey), style: orpStyle(13.5, AppFont.regular, color: OrpColors.muted, height: 1.35)),
          ],
        ),
      ),
    );
  }
}

/// Text of one notice: "Identity document: Expires in 13 days". Information only.
String kycNoticeLine(KycExpiryNotice notice) {
  final title = (notice.typeCode == 'other' && (notice.customLabel ?? '').trim().isNotEmpty)
      ? notice.customLabel!.trim()
      : kycText(kycTypeKey(notice.typeCode));
  final text = kycNoticeText(notice, kycLocale());
  return '$title : ${kycText(text.key, text.params)}';
}

/// Banner of the page: one line per document expired or expiring soon. It never blocks anything.
class KycExpiryBanner extends StatelessWidget {
  const KycExpiryBanner({super.key, required this.notices});

  final List<KycExpiryNotice> notices;

  @override
  Widget build(BuildContext context) {
    if (notices.isEmpty) return const SizedBox.shrink();
    final expired = notices.any((n) => n.kind == KycNoticeKind.expired);
    final tone = expired ? KycTone.danger : KycTone.warning;
    final color = kycToneColor(tone);
    return Container(
      key: const ValueKey('kyc-expiry-banner'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Semantics(
        liveRegion: true,
        container: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(kycToneIcon(tone), size: 18, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  kycText(expired ? 'kyc_banner_expired_title' : 'kyc_banner_expiring_title'),
                  style: orpStyle(14, AppFont.bold, color: color),
                ),
              ),
            ]),
            const SizedBox(height: 6),
            for (final notice in notices)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(kycNoticeLine(notice), style: orpStyle(13, AppFont.regular)),
              ),
            const SizedBox(height: 4),
            Text(kycText('kyc_banner_expiry_note'), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
          ],
        ),
      ),
    );
  }
}

/// Reason and comment of a refusal (RF-KYC-04, RF-LOC-06).
class KycRejectionNote extends StatelessWidget {
  const KycRejectionNote({super.key, required this.document, this.prefix = ''});

  final KycDocumentInfo document;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    final comment = document.rejectionComment?.trim();
    return Container(
      key: const ValueKey('kyc-rejection-note'),
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: OrpColors.bad.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: OrpColors.bad.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: '${kycText('kyc_rejected_reason')} ', style: orpStyle(13, AppFont.bold, color: OrpColors.bad)),
              TextSpan(text: kycText(kycRejectionKey(document.rejectionReasonCode)), style: orpStyle(13, AppFont.regular)),
            ]),
          ),
          if (comment != null && comment.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(children: [
                TextSpan(text: '${kycText('kyc_rejected_comment')} ', style: orpStyle(13, AppFont.bold)),
                TextSpan(text: comment, style: orpStyle(13, AppFont.regular)),
              ]),
            ),
          ],
        ],
      ),
    );
  }
}

/// Loads the bytes of a stored file through the private route (header `auth`).
typedef KycPreviewLoader = Future<KycPreviewResult> Function(int documentId);

/// Thumbnail of a stored document. An image opens full screen; a PDF is shown
/// as a labelled tile (no viewer is bundled in the app). The file is read only
/// through the private route, never from a static folder.
class KycDocumentPreview extends StatefulWidget {
  const KycDocumentPreview({super.key, required this.document, required this.loader});

  final KycDocumentInfo document;
  final KycPreviewLoader loader;

  @override
  State<KycDocumentPreview> createState() => _KycDocumentPreviewState();
}

class _KycDocumentPreviewState extends State<KycDocumentPreview> {
  Future<KycPreviewResult>? _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant KycDocumentPreview old) {
    super.didUpdateWidget(old);
    if (old.document.id != widget.document.id) _load();
  }

  void _load() {
    final id = widget.document.id;
    _future = (id == null || !widget.document.isImage) ? null : widget.loader(id);
  }

  void _open(Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(12),
        child: Stack(children: [
          InteractiveViewer(child: Image.memory(bytes, fit: BoxFit.contain, semanticLabel: kycText('kyc_preview_alt'))),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: IconButton(
              tooltip: kycText('kyc_close'),
              constraints: const BoxConstraints(minWidth: kycMinTouch, minHeight: kycMinTouch),
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _tile(IconData icon, String label) => Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: OrpColors.border,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 24, color: OrpColors.muted),
          Text(label, style: orpStyle(10, AppFont.semiBold, color: OrpColors.muted)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final document = widget.document;
    if (document.isPdf) {
      return Semantics(label: kycText('kyc_pdf_document'), child: _tile(Icons.picture_as_pdf_outlined, 'PDF'));
    }
    final future = _future;
    if (future == null) return _tile(Icons.insert_drive_file_outlined, '');
    return FutureBuilder<KycPreviewResult>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox(width: 64, height: 64, child: OrpSkeleton(height: 64, width: 64));
        }
        final result = snapshot.data;
        final bytes = result?.bytes;
        if (result == null || bytes == null) {
          return Semantics(label: kycText('kyc_preview_unavailable'), child: _tile(Icons.image_not_supported_outlined, ''));
        }
        return Semantics(
          button: true,
          label: kycText('kyc_view_file'),
          child: InkWell(
            key: const ValueKey('kyc-preview-image'),
            borderRadius: BorderRadius.circular(8),
            onTap: () => _open(bytes),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(bytes, width: 64, height: 64, fit: BoxFit.cover, gaplessPlayback: true),
            ),
          ),
        );
      },
    );
  }
}

/// Error message with a retry button (loading failed), or a log in button when the session is gone.
class KycErrorView extends StatelessWidget {
  const KycErrorView({super.key, required this.message, required this.onRetry, this.onLogin});

  final String message;
  final VoidCallback onRetry;

  /// Set when the session expired: replaces the retry button.
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 8),
      child: Column(
        children: [
          Icon(Icons.error_outline, size: 40, color: OrpColors.bad),
          const SizedBox(height: 10),
          Text(message, textAlign: TextAlign.center, style: orpStyle(14, AppFont.regular)),
          const SizedBox(height: 14),
          if (onLogin != null)
            KycButton(key: const ValueKey('kyc-login'), label: kycText('kyc_log_in_again'), onTap: onLogin, filled: true)
          else
            KycButton(key: const ValueKey('kyc-retry'), label: kycText('kyc_retry'), icon: Icons.refresh, onTap: onRetry),
        ],
      ),
    );
  }
}

/// Discreet line shown while the screen reads the server again after an action.
class KycRefreshingLine extends StatelessWidget {
  const KycRefreshingLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: const ValueKey('kyc-refreshing'),
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        liveRegion: true,
        child: Row(children: [
          const SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 1.6)),
          const SizedBox(width: 8),
          Text(kycText('kyc_refreshing'), style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
        ]),
      ),
    );
  }
}

/// Three grey blocks while the first load runs (no full screen loader).
class KycLoadingView extends StatelessWidget {
  const KycLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: kycText('kyc_loading'),
      child: const Column(children: [
        OrpSkeleton(height: 84, radius: 14),
        SizedBox(height: 12),
        OrpSkeleton(height: 150, radius: 14),
        SizedBox(height: 12),
        OrpSkeleton(height: 150, radius: 14),
      ]),
    );
  }
}

/// Preview loader of the app: reads the file with the `auth` header of the logged user.
KycPreviewLoader defaultKycPreviewLoader() {
  final files = HttpKycFiles(accessToken: () => appPreference.accessToken);
  return files.preview;
}
