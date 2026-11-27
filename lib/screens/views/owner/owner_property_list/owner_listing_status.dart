import 'package:flutter/material.dart';
import 'package:gozy/screens/views/owner/owner_texts.dart';

/// Status of a vehicle in "My vehicles", same rule as the Web list (GOZY-WEB
/// ManageListing): not ready yet -> in progress, otherwise published or not.
enum OwnerListingStatus { inProgress, published, unpublished }

OwnerListingStatus ownerListingStatus({required bool isReady, required bool isPublished}) {
  if (!isReady) return OwnerListingStatus.inProgress;
  return isPublished ? OwnerListingStatus.published : OwnerListingStatus.unpublished;
}

String ownerListingStatusKey(OwnerListingStatus status) => switch (status) {
      OwnerListingStatus.inProgress => 'own_status_in_progress',
      OwnerListingStatus.published => 'own_status_published',
      OwnerListingStatus.unpublished => 'own_status_unpublished',
    };

/// Outcome of the `managePublishStatus` answer. The server decides: a refusal
/// (for example `kycRequiredOwner` / `kycExpiredOwner`) carries its message,
/// shown as is; the vehicle then stays a draft.
class PublishOutcome {
  const PublishOutcome._(this.accepted, this.message);

  final bool accepted;
  final String? message;

  factory PublishOutcome.fromResponse({int? status, String? errorMessage}) {
    if (status == 200) return const PublishOutcome._(true, null);
    final text = errorMessage?.trim();
    return PublishOutcome._(false, (text == null || text.isEmpty) ? null : text);
  }

  /// Message to display for a refusal (server text first, generic text otherwise).
  String refusalText(String Function(String key) translate) =>
      message ?? translate('own_publish_refused_default');
}

/// Small coloured badge with the status of a vehicle.
class OwnerListingStatusChip extends StatelessWidget {
  const OwnerListingStatusChip({super.key, required this.status});

  final OwnerListingStatus status;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (status) {
      OwnerListingStatus.published => (const Color(0xffe3f5ea), const Color(0xff1b7a43)),
      OwnerListingStatus.unpublished => (const Color(0xffeef0f3), const Color(0xff4b5563)),
      OwnerListingStatus.inProgress => (const Color(0xfffff3df), const Color(0xff9a5b00)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        ownerText(ownerListingStatusKey(status)),
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
