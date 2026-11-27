// Lot H, block H4 (§ 4.7 Profile): "Verified info" block and date of birth entry.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/pref/app_preference.dart';
import 'package:gozy/screens/views/profile/edit_profile/birth_date_picker.dart';
import 'package:gozy/screens/views/profile/profile_h4_texts.dart';
import 'package:intl/date_symbol_data_local.dart';

class _Pref implements AppPreference {
  @override
  String? get appTheme => 'light';

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  setUpAll(() async {
    Get.put<AppPreference>(_Pref());
    await initializeDateFormatting('fr');
    await initializeDateFormatting('en');
  });

  group('date of birth', () {
    test('French: day / month / year; English: month / day / year', () {
      expect(birthDateColumns('fr'), ['day', 'month', 'year']);
      expect(birthDateColumns('fr-FR'), ['day', 'month', 'year']);
      expect(birthDateColumns('en'), ['month', 'day', 'year']);
    });

    test('months in letters, in full, in the language of the user (juin and juillet stay apart)', () {
      final fr = birthMonthNames('fr');
      expect(fr.length, 12);
      expect(fr[0], 'janvier');
      expect(fr[5], 'juin');
      expect(fr[6], 'juillet');
      expect(birthMonthNames('en')[10], 'November');
    });

    test('the day stays inside the month and the date inside the limits', () {
      final first = DateTime(1920, 1, 1);
      final last = DateTime(2008, 11, 23);
      expect(birthDateFrom(year: 2001, month: 2, day: 31, first: first, last: last), DateTime(2001, 2, 28));
      expect(birthDateFrom(year: 2000, month: 2, day: 30, first: first, last: last), DateTime(2000, 2, 29));
      expect(birthDateFrom(year: 2008, month: 12, day: 1, first: first, last: last), last);
      expect(birthDateFrom(year: 1900, month: 1, day: 1, first: first, last: last), first);
    });

    test('the chosen date reads in the order of the language', () {
      expect(profileBirthDateText(DateTime(1990, 5, 1), 'fr'), '01/05/1990');
      expect(profileBirthDateText(DateTime(1990, 5, 1), 'en'), '5/1/1990');
    });

    testWidgets('the wheels follow the language and confirm the chosen day', (tester) async {
      DateTime? result = DateTime(1);
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ProfileBirthDateWheels(
            locale: 'fr',
            initial: DateTime(1990, 6, 15),
            first: DateTime(1920, 1, 1),
            last: DateTime(2008, 11, 23),
            title: 'Date de naissance',
            confirmLabel: 'Confirmer',
            cancelLabel: 'Annuler',
            onDone: (value) => result = value,
          ),
        ),
      ));
      final day = tester.getCenter(find.byKey(const ValueKey('birth-wheel-day'))).dx;
      final month = tester.getCenter(find.byKey(const ValueKey('birth-wheel-month'))).dx;
      final year = tester.getCenter(find.byKey(const ValueKey('birth-wheel-year'))).dx;
      expect(day < month && month < year, isTrue);
      expect(find.text('juin'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('birth-confirm')));
      expect(result, DateTime(1990, 6, 15));
      await tester.tap(find.byKey(const ValueKey('birth-cancel')));
      expect(result, isNull);
    });
  });

  group('verified info', () {
    tearDown(() => Get.locale = null);

    test('the texts of the Web, French and English', () {
      expect(profileH4Text('profile_verified_info', languageCode: 'fr'), 'Informations vérifiées');
      expect(profileH4Text('profile_email_confirmed', languageCode: 'fr'), 'E-mail confirmé');
      expect(profileH4Text('profile_documents_confirmed', languageCode: 'fr'), 'Documents confirmés');
      expect(profileH4Text('profile_phone_confirmed', languageCode: 'fr'), 'Numéro de téléphone confirmé');
      expect(profileH4Text('profile_phone_confirmed', languageCode: 'en'), 'Phone number confirmed');
      expect(profileTextFrH4.keys.toSet(), profileTextEnH4.keys.toSet());
    });

    test('a row says "confirmed" only once verified', () {
      Get.locale = const Locale('fr');
      expect(profileVerifiedLabel(verified: true, confirmedKey: 'profile_phone_confirmed', plainLabel: 'Téléphone'), 'Numéro de téléphone confirmé');
      expect(profileVerifiedLabel(verified: false, confirmedKey: 'profile_phone_confirmed', plainLabel: 'Téléphone'), 'Téléphone');
    });
  });
}
