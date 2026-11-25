import 'package:flutter/material.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart' show appColors;
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart' show BadgeTone;

import '../trip_list_rules.dart';
import '../trip_texts_h6.dart';
import '../trip_widgets.dart';

dynamic _read(dynamic Function() getter) {
  try {
    return getter();
  } catch (_) {
    return null;
  }
}

String _text(dynamic value) => value == null ? '' : '$value'.trim();

/// Tabs shown by the detail: "Litige" only when a dispute file exists (from the list status or the loaded file).
List<String> tripDetailTabsFor(dynamic reservation, {bool disputeLoaded = false}) {
  final tabs = tripDetailTabs(TripSummary.of(reservation));
  if (disputeLoaded && !tabs.contains('dispute')) return const ['details', 'inspections', 'dispute'];
  return tabs;
}

/// Pure body of the reservation detail (tested without a server): header, tabs Détails / États des lieux /
/// Litige, cards Véhicule / Locataire / Propriétaire, reservation information, review and actions.
class TripDetailView extends StatelessWidget {
  const TripDetailView({
    super.key,
    required this.reservation,
    required this.inspectionsTab,
    this.disputeTab,
    this.disputeLoaded = false,
    this.initialTab,
    this.canWriteReview = false,
    this.onWriteReview,
    this.onCancel,
    this.onReceipt,
    this.onInbox,
    this.onOpenVehicle,
    this.formatDate,
  });

  final dynamic reservation;
  final Widget inspectionsTab;
  final Widget? disputeTab;
  final bool disputeLoaded;
  final String? initialTab;

  /// The server still has a review to write for the viewer (getPendingUserReview) and the rental is reviewable.
  final bool canWriteReview;
  final VoidCallback? onWriteReview;

  /// Null hides the button (closed rental, dispute, not approved...).
  final VoidCallback? onCancel;
  final VoidCallback? onReceipt;
  final VoidCallback? onInbox;
  final VoidCallback? onOpenVehicle;
  final String Function(dynamic millis)? formatDate;

  @override
  Widget build(BuildContext context) {
    final tabs = tripDetailTabsFor(reservation, disputeLoaded: disputeLoaded);
    final start = tabs.indexOf(initialTab ?? 'details');
    return DefaultTabController(
      length: tabs.length,
      initialIndex: start < 0 ? 0 : start,
      child: Column(children: [
        _header(),
        TabBar(
          key: const ValueKey('trip-detail-tabs'),
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelColor: appColors.primaryColor,
          unselectedLabelColor: appColors.textfieldHintColor,
          indicatorColor: appColors.primaryColor,
          labelStyle: inspStyle(14, AppFont.semiBold),
          tabs: [
            for (final tab in tabs)
              Tab(key: ValueKey('trip-detail-tab-$tab'), text: tripText(tripDetailTabTextKey(tab))),
          ],
        ),
        Expanded(
          child: TabBarView(children: [
            for (final tab in tabs)
              switch (tab) {
                'inspections' => ListView(padding: _pad, children: [TripPartyCards(reservation: reservation), inspectionsTab]),
                'dispute' => ListView(padding: _pad, children: [
                    disputeTab ?? InspBanner(text: tripText('trip_dispute_not_visible'), tone: BadgeTone.info),
                  ]),
                _ => ListView(padding: _pad, children: _details()),
              },
          ]),
        ),
      ]),
    );
  }

  static const EdgeInsets _pad = EdgeInsets.fromLTRB(16, 12, 16, 32);

  Widget _header() {
    final id = _read(() => reservation.id) ?? 0;
    final code = _text(_read(() => reservation.confirmationCode));
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
          Text(tripText('trip_detail_title', {'id': '$id'}), style: inspStyle(18, AppFont.semiBold)),
          TripStatusPill(item: reservation),
        ]),
        if (code.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(tripText('trip_detail_meta', {'code': code}),
              style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor)),
        ],
      ]),
    );
  }

  List<Widget> _details() {
    final summary = TripSummary.of(reservation);
    final days = (_read(() => reservation.dayDifference) as num?)?.toInt() ?? 0;
    final state = _text(_read(() => reservation.reservationState));
    String date(dynamic value) => value == null ? '-' : (formatDate?.call(value) ?? '$value');
    final rows = <(String, Widget)>[
      ('trip_info_id', _value('#${_read(() => reservation.id) ?? ''}')),
      ('trip_info_code', _value(_text(_read(() => reservation.confirmationCode)).isEmpty ? '-' : _text(_read(() => reservation.confirmationCode)))),
      ('trip_info_status', tripStatusBadge(summary) != null ? TripStatusPill(item: reservation) : _value(state)),
      ('trip_info_start', _value(date(_read(() => reservation.checkIn)))),
      ('trip_info_end', _value(date(_read(() => reservation.checkOut)))),
      if (days > 0) ('trip_info_duration', _value(tripDaysText(days))),
    ];
    return [
      TripPartyCards(reservation: reservation, onOpenVehicle: onOpenVehicle),
      _Card(
        title: tripText('trip_info_title'),
        child: Column(children: [
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Text(tripText(row.$1), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor))),
                const SizedBox(width: 8),
                Flexible(child: Align(alignment: AlignmentDirectional.centerEnd, child: row.$2)),
              ]),
            ),
        ]),
      ),
      if (canWriteReview && isTripReviewable(summary))
        _Card(
          key: const ValueKey('trip-review-card'),
          title: tripText('trip_review_title'),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(tripText('trip_review_text'), style: inspStyle(13, AppFont.regular)),
            const SizedBox(height: 10),
            InspButton(key: const ValueKey('trip-review-cta'), label: tripText('trip_review_cta'), onTap: onWriteReview),
          ]),
        ),
      const SizedBox(height: 4),
      if (onReceipt != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InspButton(key: const ValueKey('trip-receipt'), label: tripText('trip_see_receipt'), primary: false, onTap: onReceipt),
        ),
      if (onInbox != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InspButton(key: const ValueKey('trip-inbox'), label: tripText('trip_inbox'), primary: false, onTap: onInbox),
        ),
      if (onCancel != null && canCancelTrip(summary))
        InspButton(key: const ValueKey('trip-cancel'), label: tripText('trip_cancel'), primary: false, danger: true, onTap: onCancel),
    ];
  }

  Widget _value(String text) => Text(text, textAlign: TextAlign.end, style: inspStyle(13, AppFont.medium));
}

/// Vehicle / renter / owner cards (Canva p4, p12, p15).
class TripPartyCards extends StatelessWidget {
  const TripPartyCards({super.key, required this.reservation, this.onOpenVehicle});
  final dynamic reservation;
  final VoidCallback? onOpenVehicle;

  @override
  Widget build(BuildContext context) {
    final title = _text(_read(() => reservation.listTitle) ?? _read(() => reservation.listData?.title));
    final photo = _text(_read(() => reservation.listData?.listPhotoName));
    return Column(children: [
      _Card(
        key: const ValueKey('trip-card-vehicle'),
        title: tripText('trip_card_vehicle'),
        child: Row(children: [
          _Thumb(url: photo.isEmpty ? '' : imgListingMedium + photo, round: false),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title.isEmpty ? '-' : title, style: inspStyle(14, AppFont.semiBold)),
              if (onOpenVehicle != null)
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 36)),
                  onPressed: onOpenVehicle,
                  child: Text(tripText('trip_see_vehicle'), style: inspStyle(13, AppFont.medium, color: appColors.primaryColor)),
                ),
            ]),
          ),
        ]),
      ),
      _person('trip_card_renter', _read(() => reservation.guestData)),
      _person('trip_card_owner', _read(() => reservation.hostData)),
    ]);
  }

  Widget _person(String key, dynamic profile) {
    final name = _text(_read(() => profile?.firstName));
    final picture = _text(_read(() => profile?.picture));
    return _Card(
      key: ValueKey('trip-$key'),
      title: tripText(key),
      child: Row(children: [
        _Thumb(url: picture.isEmpty ? '' : profileSmallImagePath + picture, round: true),
        const SizedBox(width: 12),
        Expanded(child: Text(name.isEmpty ? '-' : name, style: inspStyle(14, AppFont.semiBold))),
      ]),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.url, required this.round});
  final String url;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(round ? 24 : 8);
    final placeholder = Container(
      width: round ? 48 : 64,
      height: 48,
      decoration: BoxDecoration(color: appColors.textfieldHintColor.withValues(alpha: 0.2), borderRadius: radius),
    );
    if (url.isEmpty) return placeholder;
    return ClipRRect(
      borderRadius: radius,
      child: Image.network(url, width: round ? 48 : 64, height: 48, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => placeholder),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({super.key, required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appColors.textfieldHintColor.withValues(alpha: 0.4)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: inspStyle(15, AppFont.semiBold)),
        const SizedBox(height: 10),
        child,
      ]),
    );
  }
}
