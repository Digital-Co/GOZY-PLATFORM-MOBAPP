// English and French texts of the manual payouts ("Virement bancaire" payout method).
// Fallback used while the downloaded language files do not yet contain the keys; same texts as
// Docs/flutter-i18n-manual-payouts.json (keep both in sync). Other languages: English fallback.

import 'package:get/get.dart';

const Map<String, String> payoutBankTextEn = {
  'payout_bank_transfer': 'Bank transfer',
  'payout_bank_word': 'Bank',
  'payout_bank_form_title': 'Bank details',
  'payout_bank_country': 'Country',
  'payout_bank_currency': 'Currency',
  'payout_bank_holder': 'Account holder name',
  'payout_bank_name': 'Bank name',
  'payout_bank_code': 'Bank code',
  'payout_bank_branch_code': 'Branch code',
  'payout_bank_account_number': 'Account number',
  'payout_bank_rib_key': 'RIB key',
  'payout_bank_iban': 'IBAN',
  'payout_bank_bic': 'BIC / SWIFT',
  'payout_bank_address': 'Bank address',
  'payout_bank_optional': 'optional',
  'payout_bank_no_country': 'Bank transfer is not available in your country yet.',
  'payout_bank_failed': 'Your bank details could not be saved. Please try again.',
  'payout_bank_err_required': 'This field is required.',
  'payout_bank_err_too_long': 'This field is too long.',
  'payout_bank_err_length': 'Enter exactly @count characters (letters or digits).',
  'payout_bank_err_rib_key': 'Enter exactly @count digits.',
  'payout_bank_err_format': 'This value is not valid.',
  'payout_bank_err_iban': 'This IBAN is not valid.',
  'payout_bank_err_bic': 'This BIC / SWIFT code is not valid.',
  'payout_bank_manual_info': 'Bank transfers are made manually by the GOZY team.',
  'label_payout_method': 'Payout method',
  'payout_manual_transfer': 'Manual payout',
};

const Map<String, String> payoutBankTextFr = {
  'payout_bank_transfer': 'Virement bancaire',
  'payout_bank_word': 'Banque',
  'payout_bank_form_title': 'Coordonnées bancaires',
  'payout_bank_country': 'Pays',
  'payout_bank_currency': 'Devise',
  'payout_bank_holder': 'Nom du titulaire du compte',
  'payout_bank_name': 'Nom de la banque',
  'payout_bank_code': 'Code banque',
  'payout_bank_branch_code': 'Code guichet',
  'payout_bank_account_number': 'Numéro de compte',
  'payout_bank_rib_key': 'Clé RIB',
  'payout_bank_iban': 'IBAN',
  'payout_bank_bic': 'BIC / SWIFT',
  'payout_bank_address': 'Adresse de la banque',
  'payout_bank_optional': 'facultatif',
  'payout_bank_no_country': 'Le virement bancaire n\'est pas encore disponible dans votre pays.',
  'payout_bank_failed': 'Vos coordonnées bancaires n\'ont pas pu être enregistrées. Veuillez réessayer.',
  'payout_bank_err_required': 'Ce champ est obligatoire.',
  'payout_bank_err_too_long': 'Ce champ est trop long.',
  'payout_bank_err_length': 'Saisissez exactement @count caractères (lettres ou chiffres).',
  'payout_bank_err_rib_key': 'Saisissez exactement @count chiffres.',
  'payout_bank_err_format': 'Cette valeur n\'est pas valide.',
  'payout_bank_err_iban': 'Cet IBAN n\'est pas valide.',
  'payout_bank_err_bic': 'Ce code BIC / SWIFT n\'est pas valide.',
  'payout_bank_manual_info': 'Les virements bancaires sont effectués manuellement par l\'équipe GOZY.',
  'label_payout_method': 'Moyen de versement',
  'payout_manual_transfer': 'Virement manuel',
};

/// Translated text of [key]; the fallback above when the language file lacks it.
String payoutBankText(String key, [Map<String, String>? params]) {
  final translated = params == null ? key.tr : key.trParams(params);
  if (translated != key && translated.isNotEmpty) return translated;
  final map = Get.locale?.languageCode == 'fr' ? payoutBankTextFr : payoutBankTextEn;
  var text = map[key] ?? payoutBankTextEn[key] ?? key;
  params?.forEach((name, value) => text = text.replaceAll('@$name', value));
  return text;
}
