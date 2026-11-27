import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/screens/views/profile/profile_controller.dart';

void main() {
  test('owner account menu follows the client mock-up order (p.12)', () {
    final items = {
      for (final k in ['edit_profile', 'manage_your_account', 'reviews', 'kyc', 'settings', 'payout', 'owner_dashboard', 'owner_earnings', 'transaction_history', 'about', 'privacy'])
        k: k,
    };
    expect(ownerAccountMenuOrder(items).keys.toList(), [
      'edit_profile',
      'owner_dashboard',
      'owner_earnings',
      'transaction_history',
      'payout',
      'reviews',
      'kyc',
      'settings',
      'manage_your_account',
      'privacy',
      'about',
    ]);
  });

  test('unknown entries are kept at the end', () {
    expect(ownerAccountMenuOrder({'x': 1, 'settings': 2}).keys.toList(), ['settings', 'x']);
  });
}
