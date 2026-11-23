import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:gozy/screens/views/owner/owner_property_list/owner_listing_status.dart';
import 'package:gozy/screens/views/owner/owner_texts.dart';
import 'package:gozy/utils/owner_reporting_texts.dart';

void main() {
  group('ownerListingStatus (same rule as the Web list)', () {
    test('not ready is in progress, whatever isPublished says', () {
      expect(ownerListingStatus(isReady: false, isPublished: false), OwnerListingStatus.inProgress);
      expect(ownerListingStatus(isReady: false, isPublished: true), OwnerListingStatus.inProgress);
    });
    test('ready vehicles are published or unpublished', () {
      expect(ownerListingStatus(isReady: true, isPublished: true), OwnerListingStatus.published);
      expect(ownerListingStatus(isReady: true, isPublished: false), OwnerListingStatus.unpublished);
    });
  });

  group('PublishOutcome', () {
    const kycRequired =
        'Votre vérification doit être validée avant de publier un véhicule. Vous pouvez continuer à préparer votre annonce en brouillon.';

    test('status 200 is accepted', () {
      final outcome = PublishOutcome.fromResponse(status: 200);
      expect(outcome.accepted, isTrue);
    });

    test('a KYC refusal keeps the server text as is', () {
      final outcome = PublishOutcome.fromResponse(status: 403, errorMessage: kycRequired);
      expect(outcome.accepted, isFalse);
      expect(outcome.refusalText((k) => 'fallback'), kycRequired);
    });

    test('a refusal without text uses the generic message', () {
      final outcome = PublishOutcome.fromResponse(status: 400, errorMessage: '  ');
      expect(outcome.accepted, isFalse);
      expect(outcome.refusalText((k) => ownerFallbackText(k, languageCode: 'fr')),
          ownerTextFr['own_publish_refused_default']);
    });

    test('no answer is not an acceptance', () {
      expect(PublishOutcome.fromResponse().accepted, isFalse);
    });
  });

  test('fr and en fallbacks define the same keys', () {
    expect(ownerTextFr.keys.toSet(), ownerTextEn.keys.toSet());
  });

  testWidgets('the status chip shows the translated label', (tester) async {
    Get.locale = const Locale('fr');
    await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: OwnerListingStatusChip(status: OwnerListingStatus.unpublished))));
    expect(find.text('Non publié'), findsOneWidget);
  });

  test('the Docs i18n file of lot H7 lists every new key with the fallback texts', () {
    final file = File('../Docs/flutter-i18n-h7.json');
    if (!file.existsSync()) return; // Docs lives outside the repository
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final en = {...ownerTextEn, for (final k in ownerReportingLotHKeys) k: ownerReportingTextEn[k]!};
    final fr = {...ownerTextFr, for (final k in ownerReportingLotHKeys) k: ownerReportingTextFr[k]!};
    expect(Map<String, String>.from(json['en'] as Map), en);
    expect(Map<String, String>.from(json['fr'] as Map), fr);
  });
}
