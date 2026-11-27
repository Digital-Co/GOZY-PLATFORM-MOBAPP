import 'package:get/get.dart';

// Texts of the trips / bookings lists and of the reservation detail (lot H, bloc H6). Same keys as
// Docs/flutter-i18n-h6.json (checked by test/my_trips_rules_test.dart); taken from
// GOZY-WEB/mobile_languages/web/{fr,en}.json. Until the keys are in the downloaded language files the French or
// English text below is shown instead of the raw key.

const Map<String, String> tripTextEn = {
  'trip_tab_all': 'All',
  'trip_tab_upcoming': 'Upcoming',
  'trip_tab_in_progress': 'In progress',
  'trip_tab_completed': 'Completed',
  'trip_tab_dispute': 'Disputes',
  'trip_tab_cancelled': 'Cancelled',
  'trip_tab_with_count': '@label (@count)',
  'trip_tab_empty': 'No reservation in this tab.',
  'trip_status_upcoming': 'Upcoming',
  'trip_status_in_progress': 'In progress',
  'trip_status_completed': 'Completed',
  'trip_status_closed': 'Closed',
  'trip_status_dispute': 'Dispute',
  'trip_line_departure_validated': 'Departure validated',
  'trip_line_departure_to_validate': 'Departure to validate',
  'trip_line_departure_pending': 'Departure pending',
  'trip_line_departure_changes': 'Correction requested',
  'trip_line_return_validated': 'Return validated',
  'trip_line_return_to_validate': 'Return to validate',
  'trip_line_return_pending': 'Return pending',
  'trip_line_return_damage': 'Damage declared',
  'trip_line_return_contested': 'Contested',
  'trip_menu_see_detail': 'View details',
  'trip_detail_title': 'Reservation #@id',
  'trip_detail_meta': 'Confirmation code: @code',
  'trip_detail_tab_details': 'Reservation details',
  'trip_detail_tab_inspections': 'Inspections',
  'trip_detail_tab_dispute': 'Dispute',
  'trip_card_vehicle': 'Vehicle',
  'trip_card_renter': 'Renter',
  'trip_card_owner': 'Owner',
  'trip_see_vehicle': 'View the vehicle',
  'trip_info_title': 'Reservation information',
  'trip_info_id': 'Identifier (ID)',
  'trip_info_code': 'Confirmation code',
  'trip_info_status': 'Status',
  'trip_info_start': 'Rental start date',
  'trip_info_end': 'Rental end date',
  'trip_info_duration': 'Duration',
  'trip_days_one': '@count day',
  'trip_days_other': '@count days',
  'trip_see_receipt': 'View receipt',
  'trip_inbox': 'Inbox',
  'trip_cancel': 'Cancel the reservation',
  'trip_review_title': 'Rate this rental',
  'trip_review_text': 'The rental is over. Share your experience with a rating and a comment.',
  'trip_review_cta': 'Write a review',
  'trip_dispute_text': 'A dispute file exists for this reservation.',
  'trip_see_dispute': 'View the dispute',
  'trip_dispute_not_visible': 'The dispute of this reservation is not available.',
  'trip_load_failed': 'Unable to load this page. Please try again.',
  'trip_not_found': 'This reservation could not be found or is not yours.',
  'trip_retry': 'Retry',
};

const Map<String, String> tripTextFr = {
  'trip_tab_all': 'Toutes',
  'trip_tab_upcoming': 'À venir',
  'trip_tab_in_progress': 'En cours',
  'trip_tab_completed': 'Terminées',
  'trip_tab_dispute': 'Litiges',
  'trip_tab_cancelled': 'Annulées',
  'trip_tab_with_count': '@label (@count)',
  'trip_tab_empty': 'Aucune réservation dans cet onglet.',
  'trip_status_upcoming': 'À venir',
  'trip_status_in_progress': 'En cours',
  'trip_status_completed': 'Terminée',
  'trip_status_closed': 'Clôturée',
  'trip_status_dispute': 'Litige',
  'trip_line_departure_validated': 'Départ validé',
  'trip_line_departure_to_validate': 'Départ à valider',
  'trip_line_departure_pending': 'Départ en attente',
  'trip_line_departure_changes': 'Correction demandée',
  'trip_line_return_validated': 'Retour validé',
  'trip_line_return_to_validate': 'Retour à valider',
  'trip_line_return_pending': 'Retour en attente',
  'trip_line_return_damage': 'Dommage déclaré',
  'trip_line_return_contested': 'Contesté',
  'trip_menu_see_detail': 'Voir le détail',
  'trip_detail_title': 'Réservation #@id',
  'trip_detail_meta': 'Code de confirmation : @code',
  'trip_detail_tab_details': 'Détails de la réservation',
  'trip_detail_tab_inspections': 'États des lieux',
  'trip_detail_tab_dispute': 'Litige',
  'trip_card_vehicle': 'Véhicule',
  'trip_card_renter': 'Locataire',
  'trip_card_owner': 'Propriétaire',
  'trip_see_vehicle': 'Voir le véhicule',
  'trip_info_title': 'Informations de la réservation',
  'trip_info_id': 'Identifiant (ID)',
  'trip_info_code': 'Code de confirmation',
  'trip_info_status': 'Statut',
  'trip_info_start': 'Date de début de location',
  'trip_info_end': 'Date de fin de location',
  'trip_info_duration': 'Durée',
  'trip_days_one': '@count jour',
  'trip_days_other': '@count jours',
  'trip_see_receipt': 'Voir le reçu',
  'trip_inbox': 'Boîte de réception',
  'trip_cancel': 'Annuler la réservation',
  'trip_review_title': 'Évaluer cette location',
  'trip_review_text': 'La location est terminée. Partagez votre expérience avec une note et un commentaire.',
  'trip_review_cta': 'Écrire un avis',
  'trip_dispute_text': 'Un dossier de litige existe pour cette réservation.',
  'trip_see_dispute': 'Voir le litige',
  'trip_dispute_not_visible': "Le litige de cette réservation n'est pas disponible.",
  'trip_load_failed': 'Impossible de charger cette page. Veuillez réessayer.',
  'trip_not_found': 'Cette réservation est introuvable ou ne vous appartient pas.',
  'trip_retry': 'Réessayer',
};

/// Translated text of [key] (`trip_*`), with the French / English fallback while the key is not downloaded.
String tripText(String key, [Map<String, String>? params]) {
  final translated = params == null ? key.tr : key.trParams(params);
  if (translated != key && translated.isNotEmpty) return translated;
  return tripFallbackText(key, languageCode: Get.locale?.languageCode, params: params);
}

String tripFallbackText(String key, {String? languageCode, Map<String, String>? params}) {
  var text = (languageCode == 'fr' ? tripTextFr[key] : null) ?? tripTextEn[key] ?? key;
  params?.forEach((name, value) => text = text.replaceAll('@$name', value));
  return text;
}

String tripDaysText(int count) =>
    tripText(count > 1 ? 'trip_days_other' : 'trip_days_one', {'count': '$count'});
