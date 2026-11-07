import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guard of the phase 1 of "KYC and documents" (cadrage §0, §9.6 and §9.7).
///
/// Phase 1 is the feature only: nothing may block, change or even touch the
/// booking flow, the payment, the reservation detail, the "Book" button, the
/// publication or the unpublication. The paths below are those flows; the
/// test compares the working tree with the commit the branch started from (`git merge-base
/// develop HEAD`) and fails when any of them differs. Phase 2 (blocking) will delete this guard on purpose.
///
/// Skipped on a machine without git or `develop`, but failing when `CI=true`; trivially green
/// once the branch is merged.
const List<String> reservationFlowPaths = [
  // booking: about the trip and the licence, payment type, confirm and pay, web payment, reservation detail
  'lib/screens/views/booking',
  'lib/screens/binding/booking_binding.dart',
  // vehicle page with the "Book" button, and the list of trips
  'lib/screens/views/home_item_detail',
  'lib/screens/views/guest/my_trips',
  // booking GraphQL: price calculation, promo code, creation, confirmation, PayPal, reservations, cancellation
  'lib/graphql/booking',
  'lib/graphql/Reservations',
  'lib/graphql/cancelReservation',
  'lib/graphql/reservation_fragment.graphql',
  'lib/graphql/reservation_payment_fragment.graphql',
  // payment helpers and booking options
  'lib/utils/mobile_payment_gateway.dart',
  'lib/utils/pawapay_selection.dart',
  'lib/utils/booking_options.dart',
  'lib/utils/booking_options_i18n.dart',
  'lib/utils/booking_options_texts.dart',
  'lib/utils/booking_option_icons.dart',
  'lib/utils/duration_discount.dart',
  'lib/screens/views/owner/step_three/listing_options_controller.dart',
];

/// Publication and unpublication of a listing (RF-PRO-05 is phase 2).
const List<String> publicationPaths = [
  'lib/graphql/manageListings',
  'lib/screens/views/owner/owner_property_list/owner_property_list_controller.dart',
  'lib/screens/views/owner/owner_property_list/owner_property_list_navigator.dart',
  'lib/screens/views/owner/step_final',
];

/// Removed lines tolerated in an existing file (a trailing comma added to the last enum value).
const Map<String, Set<String>> allowedRemovals = {
  'lib/screens/views/profile/profile_navigator.dart': {'ownerEarnings'},
};

ProcessResult? _git(List<String> args) {
  try {
    final result = Process.runSync('git', args);
    return result.exitCode == 0 ? result : null;
  } catch (_) {
    return null;
  }
}

/// The commit the branch started from: the guard compares with it, not with the tip of
/// `develop` (which may have moved on with other work).
String? _base() {
  final result = _git(['merge-base', 'develop', 'HEAD']);
  final value = (result?.stdout as String?)?.trim();
  return (value == null || value.isEmpty) ? null : value;
}

bool get _ci => Platform.environment['CI'] == 'true';

void main() {
  final base = _base();
  // Without git or `develop` the guard cannot compare: it is skipped on a developer machine and
  // it FAILS in CI (a guard that silently skips there would guard nothing).
  final skip = (base != null || _ci) ? null : 'git or the develop branch is not available';

  String need() {
    if (base == null) fail('CI: git or the develop branch is not available, the phase 1 guard cannot compare');
    return base;
  }

  test('every path of the guard exists (the list is not stale)', () {
    for (final path in [...reservationFlowPaths, ...publicationPaths]) {
      expect(FileSystemEntity.typeSync(path), isNot(FileSystemEntityType.notFound), reason: path);
    }
  });

  test('no file of the booking, payment and reservation flow differs from the start of the branch', skip: skip, () {
    final diff = _git(['diff', '--name-only', need(), '--', ...reservationFlowPaths])!;
    expect((diff.stdout as String).trim(), isEmpty, reason: 'the booking flow must not change in phase 1');
    final untracked = _git(['ls-files', '--others', '--exclude-standard', '--', ...reservationFlowPaths])!;
    expect((untracked.stdout as String).trim(), isEmpty, reason: 'no new file in the booking flow in phase 1');
  });

  test('no file of the publication and unpublication logic differs from the start of the branch', skip: skip, () {
    final diff = _git(['diff', '--name-only', need(), '--', ...publicationPaths])!;
    expect((diff.stdout as String).trim(), isEmpty, reason: 'publication must not change in phase 1');
  });

  test('every existing file the branch modified only gained lines, and none about publishing', skip: skip, () {
    final names = (_git(['diff', '--name-only', '--diff-filter=M', need(), '--', 'lib'])!.stdout as String)
        .split('\n')
        .where((n) => n.trim().isNotEmpty)
        .toList();
    expect(names, isNotEmpty);
    for (final path in names) {
      final diff = (_git(['diff', '--unified=0', need(), '--', path])!.stdout as String).split('\n');
      final removed = diff.where((l) => l.startsWith('-') && !l.startsWith('---')).map((l) => l.substring(1).trim()).toSet();
      final added = diff.where((l) => l.startsWith('+') && !l.startsWith('+++'));
      expect(removed.difference(allowedRemovals[path] ?? const {}), isEmpty, reason: '$path: no line of an existing file may be removed or edited');
      if (path.contains('__generated__')) continue;
      for (final line in added) {
        expect(line.toLowerCase(), isNot(contains('publish')), reason: '$path: $line');
      }
    }
  });

  test('the KYC state is read only: no code reads it to block or hide anything', () {
    // The KYC screens and models never gate a navigation, a button of the booking flow or a publication.
    final blockers = RegExp(r'kycRequired|ownerKycRequired|listingMustUnpublish|isPublished\s*=|managePublish', caseSensitive: false);
    for (final dir in ['lib/utils/kyc', 'lib/widgets/kyc', 'lib/screens/views/kyc']) {
      for (final entity in Directory(dir).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        expect(blockers.hasMatch(entity.readAsStringSync()), isFalse, reason: entity.path);
      }
    }
  });

  test('the legacy verification state is still read where it was', () {
    final readers = {
      'lib/screens/views/auth/auth_controller.dart': 'isIdVerification',
      'lib/utils/common_api_controller.dart': 'isIdVerification',
      'lib/screens/views/profile/edit_profile/edit_profile_controller.dart': 'isIdVerification',
      'lib/widgets/custom_list_item.dart': 'isIdVerification',
    };
    readers.forEach((path, token) {
      expect(File(path).readAsStringSync(), contains(token), reason: path);
    });
    expect(File('lib/screens/views/profile/document_verification/document_verification.dart').existsSync(), isTrue);
  });
}
