import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/mobile_payment_gateway.dart';

void main() {
  group('mobile payment method routing', () {
    test('distinguishes eBilling card from PawaPay by method id', () {
      expect(mobilePaymentGatewayForMethod(id: 4, paymentType: 3),
          MobilePaymentGateway.ebillingCard);
      expect(mobilePaymentGatewayForMethod(id: 3, paymentType: 3),
          MobilePaymentGateway.pawaPay);
    });

    test('hides Stripe and disabled methods, keeps enabled gateways', () {
      expect(isVisibleMobilePaymentMethod(id: 2, paymentType: 2, enabled: true),
          false);
      expect(
          isVisibleMobilePaymentMethod(id: 3, paymentType: 3, enabled: false),
          false);
      expect(isVisibleMobilePaymentMethod(id: 4, paymentType: 3, enabled: true),
          true);
      expect(isVisibleMobilePaymentMethod(id: 1, paymentType: 1, enabled: true),
          true);
    });

    test('routes Moov only for Gabon and the virtual provider', () {
      expect(usesEbillingMoov(country: 'GA', provider: ebillingMoovProvider),
          true);
      expect(usesEbillingMoov(country: 'CI', provider: ebillingMoovProvider),
          false);
      expect(usesEbillingMoov(country: 'GA', provider: 'AIRTEL'), false);
      expect(
          isUnavailableGabonMoov(
              country: 'GA', provider: 'MOOV', displayName: 'Moov Money'),
          true);
      expect(
          isUnavailableGabonMoov(
              country: 'GA',
              provider: ebillingMoovProvider,
              displayName: 'Moov Money'),
          false);
    });
  });

  group('eBilling status', () {
    test('PENDING never succeeds', () {
      expect(isEbillingStatusComplete('PENDING'), false);
      expect(isEbillingStatusComplete('FAILED'), false);
      expect(isEbillingStatusComplete('COMPLETED'), true);
      expect(isEbillingStatusFailed('FAILED'), true);
      expect(isEbillingStatusFailed('PENDING'), false);
    });
  });
}
