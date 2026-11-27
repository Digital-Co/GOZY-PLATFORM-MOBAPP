import 'package:get/get.dart';

/// Texts of the owner screens added by lot H (`own_*` keys). They are downloaded
/// with the language files; while a key is missing there, the French or English
/// fallback below is used instead of the raw key (same rule as `orpText`).
const Map<String, String> ownerTextFr = {
  'own_status_in_progress': 'En cours',
  'own_status_published': 'Publié',
  'own_status_unpublished': 'Non publié',
  'own_publish_refused_title': 'Publication impossible',
  'own_publish_refused_default':
      "Votre véhicule n'a pas pu être publié. Il reste enregistré en brouillon.",
};

const Map<String, String> ownerTextEn = {
  'own_status_in_progress': 'In progress',
  'own_status_published': 'Published',
  'own_status_unpublished': 'Unpublished',
  'own_publish_refused_title': 'Publication not possible',
  'own_publish_refused_default': 'Your vehicle could not be published. It stays saved as a draft.',
};

String ownerText(String key) {
  final translated = key.tr;
  if (translated != key && translated.isNotEmpty) return translated;
  return ownerFallbackText(key, languageCode: Get.locale?.languageCode);
}

String ownerFallbackText(String key, {String? languageCode}) {
  final map = languageCode == 'fr' ? ownerTextFr : ownerTextEn;
  return map[key] ?? ownerTextEn[key] ?? key;
}
