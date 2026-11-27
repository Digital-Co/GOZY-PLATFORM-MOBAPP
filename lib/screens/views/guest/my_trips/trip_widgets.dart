import 'package:flutter/material.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';

import 'trip_list_rules.dart';
import 'trip_texts_h6.dart';

/// Color and text of the rental status pill (À venir, En cours, Terminée, Clôturée, Litige), in the shape used by
/// the existing list items. Null: the label of the reservation state is kept.
(Color, String)? tripStatusColorOf(dynamic item) {
  final badge = tripStatusBadge(TripSummary.of(item));
  if (badge == null) return null;
  return (toneColor(badge.tone), tripText(badge.textKey));
}

/// Rental status pill of the detail header.
class TripStatusPill extends StatelessWidget {
  const TripStatusPill({super.key, required this.item});
  final dynamic item;

  @override
  Widget build(BuildContext context) {
    final badge = tripStatusBadge(TripSummary.of(item));
    if (badge == null) return const SizedBox.shrink();
    return InspBadge(key: ValueKey('trip-status-${badge.textKey}'), text: tripText(badge.textKey), tone: badge.tone);
  }
}

/// "Départ ..." / "Retour ..." pills of a row (Canva p11 / p18). Nothing for an unconfirmed reservation or when the
/// inspections are off.
class TripInspectionLines extends StatelessWidget {
  const TripInspectionLines({super.key, required this.item});
  final dynamic item;

  @override
  Widget build(BuildContext context) {
    final lines = tripInspectionLines(TripSummary.of(item));
    if (lines == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(spacing: 6, runSpacing: 6, children: [
        for (final line in lines)
          InspBadge(key: ValueKey('trip-line-${line.textKey}'), text: tripText(line.textKey), tone: line.tone),
      ]),
    );
  }
}
