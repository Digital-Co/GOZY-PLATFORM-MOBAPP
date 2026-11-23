import 'package:get/get.dart';

// Profile texts of lot H (block H4): "Verified info" block, as on the Web (verifiedInfo, emailConfirmed,
// documentVerified, phoneVerified). Fallback while the downloaded language files do not contain the keys;
// source of Docs/flutter-i18n-h4.json (keep both in sync). No constant in app_lang.dart yet.

const Map<String, String> profileTextEnH4 = {
  'profile_verified_info': 'Verified info',
  'profile_email_confirmed': 'Email confirmed',
  'profile_documents_confirmed': 'Documents confirmed',
  'profile_phone_confirmed': 'Phone number confirmed',
};

const Map<String, String> profileTextFrH4 = {
  'profile_verified_info': 'Informations vérifiées',
  'profile_email_confirmed': 'E-mail confirmé',
  'profile_documents_confirmed': 'Documents confirmés',
  'profile_phone_confirmed': 'Numéro de téléphone confirmé',
};

/// Translates a `profile_*` key of H4; French or English fallback instead of the raw key.
String profileH4Text(String key, {String? languageCode}) {
  final translated = key.tr;
  if (languageCode == null && translated != key && translated.isNotEmpty) return translated;
  final code = languageCode ?? Get.locale?.languageCode;
  final map = code == 'fr' ? profileTextFrH4 : profileTextEnH4;
  return map[key] ?? profileTextEnH4[key] ?? key;
}

/// Label of a row of the "Verified info" block: the confirmed wording once verified, the plain name otherwise.
String profileVerifiedLabel({required bool verified, required String confirmedKey, required String plainLabel}) =>
    verified ? profileH4Text(confirmedKey) : plainLabel;
