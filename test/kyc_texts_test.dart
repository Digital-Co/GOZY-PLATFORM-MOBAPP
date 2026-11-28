import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/resources/app_lang.dart' as lang;
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/screens/views/profile/profile_h4_texts.dart';
import 'package:gozy/utils/kyc/kyc_texts.dart';

File? _docsFile([String name = 'flutter-i18n-documents.json']) {
  for (final path in ['../Docs/$name', '../../Docs/$name', '../../../../Docs/$name']) {
    final file = File(path);
    if (file.existsSync()) return file;
  }
  return null;
}

void main() {
  test('English and French have the same keys and the same parameters', () {
    expect(kycTextFr.keys.toSet(), kycTextEn.keys.toSet());
    final param = RegExp(r'@[a-zA-Z]+');
    for (final key in kycTextEn.keys) {
      expect(param.allMatches(kycTextFr[key]!).map((m) => m.group(0)).toSet(), param.allMatches(kycTextEn[key]!).map((m) => m.group(0)).toSet(),
          reason: key);
      expect(kycTextEn[key]!.trim(), isNotEmpty, reason: key);
      expect(kycTextFr[key]!.trim(), isNotEmpty, reason: key);
    }
  });

  test('every kyc_ key used in the code has an English and a French text', () {
    final keys = <String>{};
    final pattern = RegExp(r"'(kyc_[a-z0-9_]+)'");
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (entity.path.contains('__generated__') || entity.path.endsWith('app_lang.dart')) continue;
      if (entity.path.endsWith('kyc_texts.dart')) continue;
      for (final m in pattern.allMatches(entity.readAsStringSync())) {
        keys.add(m.group(1)!);
      }
    }
    expect(keys, isNotEmpty);
    for (final key in keys) {
      expect(kycTextEn.containsKey(key) || kycTextEnH4.containsKey(key), isTrue, reason: 'missing English text $key');
      expect(kycTextFr.containsKey(key) || kycTextFrH4.containsKey(key), isTrue, reason: 'missing French text $key');
    }
  });

  test('every text has a constant in app_lang.dart, and every constant a text', () {
    final constants = RegExp(r"const String (kyc_[a-z0-9_]+) =\s*'\1';")
        .allMatches(File('lib/resources/app_lang.dart').readAsStringSync())
        .map((m) => m.group(1)!)
        .toSet();
    // Lot H8 added the constants of the H4 keys (kyc_*) next to the former ones.
    expect(constants, {...kycTextEn.keys, ...kycTextEnH4.keys.where((k) => k.startsWith('kyc_'))});
    expect(lang.kyc_title, 'kyc_title');
  });

  test('the import file Docs/flutter-i18n-documents.json has the same keys and texts in en and fr', () {
    final file = _docsFile();
    if (file == null) return; // Docs lives outside the repository
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final en = Map<String, String>.from(json['en'] as Map);
    final fr = Map<String, String>.from(json['fr'] as Map);
    expect(en.keys.toSet(), kycTextEn.keys.toSet());
    expect(fr.keys.toSet(), kycTextFr.keys.toSet());
    for (final key in kycTextEn.keys) {
      expect(en[key], kycTextEn[key], reason: 'en $key');
      expect(fr[key], kycTextFr[key], reason: 'fr $key');
    }
  });

  test('every server error code of the contract has a text', () {
    const contractCodes = [
      'unknownDocumentType', 'documentListingRequired', 'invalidDocumentSubject', 'documentListingNotFound', 'invalidDocumentFile',
      'documentExpiryRequired', 'invalidDocumentExpiry', 'documentExpiryInPast', 'documentLabelRequired', 'invalidCountryCode',
      'loginError', 'documentUserOnly', 'checkUserStatus', 'findAccount', 'invalidKycAudience', 'documentNotFound',
      'documentNotReplaceable', 'invalidAccountType', 'invalidKycEmail', 'companyNameRequired', 'kycIncomplete', 'kycNotCertified',
    ];
    for (final code in contractCodes) {
      final key = kycErrorCodeKeys[code];
      expect(key, isNotNull, reason: code);
      expect(kycTextEn.containsKey(key), isTrue, reason: '$code -> $key');
      expect(kycTextFr.containsKey(key), isTrue, reason: '$code -> $key');
    }
  });

  test('every status, type and refusal reason of the contract has a text', () {
    for (final status in ['approved', 'submitted', 'rejected', 'expired', 'expiring_soon', 'requested', 'to_complete', 'not_provided', 'superseded', null]) {
      expect(kycTextEn.containsKey(kycBadge(status).labelKey), isTrue, reason: '$status');
    }
    for (final state in ['validated', 'pending', 'rejected', 'incomplete', null]) {
      final view = kycStateView(state);
      expect(kycTextEn.containsKey(view.titleKey), isTrue, reason: '$state');
      expect(kycTextEn.containsKey(view.textKey), isTrue, reason: '$state');
    }
    for (final type in ['national_id', 'driving_licence', 'proof_of_address', 'company_registration', 'legal_rep_id', 'vehicle_registration', 'vehicle_insurance', 'vehicle_inspection', 'other']) {
      expect(kycTextEn.containsKey(kycTypeKey(type)), isTrue, reason: type);
      expect(kycTextEn.containsKey(kycTypeHintKey(type)), isTrue, reason: type);
    }
    for (final code in ['unreadable', 'expired', 'mismatch', 'incomplete', 'wrong_type', 'suspicious', 'other']) {
      expect(kycTextEn.containsKey(kycRejectionKey(code)), isTrue, reason: code);
    }
  });

  test('the file size limit is never written in a text: it comes from the constant', () {
    expect(kycFallbackText('kyc_formats', languageCode: 'fr', params: {'size': '$kycMaxFileMegabytes'}), 'JPG, PNG ou PDF (max. 5 Mo)');
    expect(kycTextEn['kyc_error_file_size'], contains('@size'));
    expect(kycTextFr['kyc_error_server_too_large'], contains('@size'));
  });

  test('vocabulary: sentence case and the statuses of the client', () {
    expect(kycTextFr['kyc_title'], "Vérification d'identité (KYC)");
    for (final entry in {
      'kyc_status_submitted': 'Soumis',
      'kyc_status_in_review': 'En vérification',
      'kyc_status_approved': 'Validé',
      'kyc_status_rejected': 'Refusé',
      'kyc_status_expired': 'Expiré',
      'kyc_status_to_complete': 'À compléter',
      'kyc_status_requested': 'Demandé',
    }.entries) {
      expect(kycTextFr[entry.key], entry.value);
    }
  });

  test('fallback: French for fr, English otherwise, parameters replaced, never the raw key', () {
    expect(kycFallbackText('kyc_retry', languageCode: 'fr'), 'Réessayer');
    expect(kycFallbackText('kyc_retry', languageCode: 'de'), 'Try again');
    expect(kycFallbackText('kyc_expires_in_other', languageCode: 'fr', params: {'days': '13'}), 'Expire dans 13 jours');
    expect(kycFallbackText('kyc_expired_on', languageCode: 'en', params: {'date': '4 Nov 2026'}), 'Expired on 4 Nov 2026');
    expect(kycFallbackText('kyc_does_not_exist'), 'kyc_does_not_exist');
  });

  group('lot H, block H4 texts', () {
    test('English and French have the same keys and parameters, none clashes with the documents texts', () {
      expect(kycTextFrH4.keys.toSet(), kycTextEnH4.keys.toSet());
      for (final key in kycTextEnH4.keys) {
        expect(kycTextEn.containsKey(key), isFalse, reason: 'already a documents key: $key');
        expect(kycTextEnH4[key]!.trim(), isNotEmpty, reason: key);
        expect(kycTextFrH4[key]!.trim(), isNotEmpty, reason: key);
      }
    });

    test('the import file Docs/flutter-i18n-h4.json has the H4 texts (kyc and profile) in en and fr', () {
      final file = _docsFile('flutter-i18n-h4.json');
      if (file == null) return; // Docs lives outside the repository
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final en = Map<String, String>.from(json['en'] as Map);
      final fr = Map<String, String>.from(json['fr'] as Map);
      expect(en, {...kycTextEnH4, ...profileTextEnH4});
      expect(fr, {...kycTextFrH4, ...profileTextFrH4});
    });

    test('the texts of the Web and the server are kept word for word', () {
      expect(kycTextFrH4['kyc_return_link'], 'Retour à ma réservation');
      expect(kycTextFrH4['kyc_step_review'], 'En vérification');
      expect(kycTextFrH4['kyc_block_underage'], 'Vous devez avoir au moins 18 ans pour réserver un véhicule.');
      expect(kycFallbackText('kyc_birth_date', languageCode: 'fr'), 'Date de naissance');
      expect(kycFallbackText('kyc_birth_date', languageCode: 'en'), 'Date of birth');
      expect(kycFallbackText('kyc_state_expired_text', languageCode: 'de'), kycTextEnH4['kyc_state_expired_text']);
    });

    test('every block code and every new error code has a text', () {
      for (final key in kycBlockCodeKeys.values) {
        expect(kycTextEnH4.containsKey(key), isTrue, reason: key);
      }
      for (final code in ['licenseNumberRequired', 'invalidLicenseNumber', 'birthDateRequired', 'invalidBirthDate', 'birthDateInFuture']) {
        final key = kycErrorCodeKeys[code];
        expect(key, isNotNull, reason: code);
        expect(kycTextEnH4.containsKey(key), isTrue, reason: '$code -> $key');
      }
      final expired = kycStateView('expired');
      expect(kycTextEn.containsKey(expired.titleKey), isTrue);
      expect(kycTextEnH4.containsKey(expired.textKey), isTrue);
    });
  });
}
