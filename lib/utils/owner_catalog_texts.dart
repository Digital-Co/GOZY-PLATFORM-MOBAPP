import 'package:get/get.dart';

// Texts of the owner catalog (shared link /catalogue/:profileId). Fallback while the downloaded
// language files do not contain the keys (French or English only, as for the other lots).

const Map<String, String> ownerCatalogTextEn = {
  'catalog_menu': 'My catalog',
  'catalog_title': 'Catalog',
  'catalog_owner_title': "@name's catalog",
  'catalog_vehicles_count': '@count vehicle(s) available',
  'catalog_empty': 'No vehicle available at the moment.',
  'catalog_not_found': 'This catalog is not available.',
  'catalog_share': 'Share my catalog',
  'catalog_share_text': 'Discover my catalog on Gozy',
  'catalog_retry': 'Retry',
};

const Map<String, String> ownerCatalogTextFr = {
  'catalog_menu': 'Mon catalogue',
  'catalog_title': 'Catalogue',
  'catalog_owner_title': 'Catalogue de @name',
  'catalog_vehicles_count': '@count véhicule(s) disponible(s)',
  'catalog_empty': 'Aucun véhicule disponible pour le moment.',
  'catalog_not_found': "Ce catalogue n'est pas disponible.",
  'catalog_share': 'Partager mon catalogue',
  'catalog_share_text': 'Découvrez mon catalogue sur Gozy',
  'catalog_retry': 'Réessayer',
};

/// Translates a `catalog_*` key; French or English fallback instead of the raw key.
String catalogText(String key, [Map<String, String>? params]) {
  final translated = params == null ? key.tr : key.trParams(params);
  if (translated != key && translated.isNotEmpty) return translated;
  final map = Get.locale?.languageCode == 'fr' ? ownerCatalogTextFr : ownerCatalogTextEn;
  var text = map[key] ?? ownerCatalogTextEn[key] ?? key;
  params?.forEach((name, value) => text = text.replaceAll('@$name', value));
  return text;
}
