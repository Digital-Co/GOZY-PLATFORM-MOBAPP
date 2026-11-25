import 'package:get/get.dart';

// Texts of the KYC step of the booking (keys `bk_kyc_*`, delivered in Docs/flutter-i18n-h5.json).
// Wording validated on the Web (GOZY-WEB/mobile_languages/web/{fr,en}.json, keys bkKyc*). While a key
// is missing in the downloaded language files, the French or English fallback below is used.

const Map<String, String> bookingKycTextEn = {
  'bk_kyc_title': 'Identity verification',
  'bk_kyc_subtitle': 'Two quick checks before your first rental',
  'bk_kyc_lead': 'To rent a vehicle on Gozy, you must have your identity and your driving licence verified.',
  'bk_kyc_driving_licence': 'Driving licence',
  'bk_kyc_driving_licence_hint': 'Front and back, valid.',
  'bk_kyc_identity': 'ID card or passport',
  'bk_kyc_identity_hint': 'Valid document.',
  'bk_kyc_rejected': 'Document refused: please add it again.',
  'bk_kyc_expired': 'Document expired: please add it again.',
  'bk_kyc_added': 'Added',
  'bk_kyc_add': 'Add',
  'bk_kyc_privacy': 'Your documents stay confidential and are not visible to owners.',
  'bk_kyc_continue': 'Continue',
  'bk_kyc_continue_help': 'Add both documents to continue your booking.',
  'bk_kyc_awaiting_note':
      'Your documents are being checked by GOZY. You will be able to continue your booking as soon as they are validated (you will be notified by e-mail and on the platform).',
  'bk_kyc_back_to_cars': 'Back to vehicles',
  'bk_kyc_banner_missing': 'Your identity must be verified before you pay: add your driving licence and your ID.',
  'bk_kyc_banner_missing_link': 'Identity verification',
  'bk_kyc_banner_pending': 'Your documents are being checked by GOZY. You will be able to pay as soon as they are validated.',
  'bk_kyc_resume_banner': 'You have a booking in progress, to resume as soon as your verification is validated.',
  'bk_kyc_resume_link': 'Resume my booking',
};

const Map<String, String> bookingKycTextFr = {
  'bk_kyc_title': "Vérification d'identité",
  'bk_kyc_subtitle': 'Deux vérifications rapides avant votre première location',
  'bk_kyc_lead': 'Pour louer un véhicule sur Gozy, vous devez faire vérifier votre identité et votre permis de conduire.',
  'bk_kyc_driving_licence': 'Permis de conduire',
  'bk_kyc_driving_licence_hint': 'Recto et verso, en cours de validité.',
  'bk_kyc_identity': "Carte d'identité ou passeport",
  'bk_kyc_identity_hint': 'Document en cours de validité.',
  'bk_kyc_rejected': 'Document refusé : ajoutez-le à nouveau.',
  'bk_kyc_expired': 'Document expiré : ajoutez-le à nouveau.',
  'bk_kyc_added': 'Ajouté',
  'bk_kyc_add': 'Ajouter',
  'bk_kyc_privacy': 'Vos documents restent confidentiels et ne sont pas visibles par les propriétaires.',
  'bk_kyc_continue': 'Continuer',
  'bk_kyc_continue_help': 'Ajoutez les deux documents pour continuer votre réservation.',
  'bk_kyc_awaiting_note':
      'Vos documents sont en cours de vérification par GOZY. Vous pourrez continuer votre réservation dès qu\'ils seront validés (vous serez prévenu par e-mail et sur la plateforme).',
  'bk_kyc_back_to_cars': 'Retour aux véhicules',
  'bk_kyc_banner_missing':
      "Votre identité doit être vérifiée avant de payer : ajoutez votre permis de conduire et votre pièce d'identité.",
  'bk_kyc_banner_missing_link': "Vérification d'identité",
  'bk_kyc_banner_pending':
      "Vos documents sont en cours de vérification par GOZY. Vous pourrez payer dès qu'ils seront validés.",
  'bk_kyc_resume_banner': 'Vous avez une réservation en cours, à reprendre dès que votre vérification est validée.',
  'bk_kyc_resume_link': 'Reprendre ma réservation',
};

/// Fallback text of [key] (French for `fr`, English otherwise).
String bookingKycFallback(String key, {String? languageCode}) {
  final map = languageCode == 'fr' ? bookingKycTextFr : bookingKycTextEn;
  return map[key] ?? bookingKycTextEn[key] ?? key;
}

/// Translated text of [key], or its fallback while the language files do not have it.
String bkText(String key) {
  final translated = key.tr;
  if (translated != key && translated.isNotEmpty) return translated;
  return bookingKycFallback(key, languageCode: Get.locale?.languageCode);
}
