import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/payment/ebilling_card_return.dart';

void main() {
  const success = 'https://qa.gozyapp.com/payment/card/result?status=success&reservationId=7';
  const failed = 'https://qa.gozyapp.com/payment/card/result?status=failed&reservationId=7';
  EbillingCardReturn of(String url) => ebillingCardReturnOf(Uri.parse(url), successUrl: success, failedUrl: failed);

  test('success and failure are told apart by status, not by the shared path', () {
    expect(of('https://qa.gozyapp.com/payment/card/result?status=success&reservationId=7&lang=fr'), EbillingCardReturn.success);
    expect(of('https://qa.gozyapp.com/payment/card/result?status=failed&reservationId=7&lang=fr&token=x'), EbillingCardReturn.failed);
    expect(of('https://qa.gozyapp.com/payment/card/result?status=expired&reservationId=7&lang=fr'), EbillingCardReturn.expired);
  });

  test('other pages are not a card return', () {
    expect(of('https://qa.gozyapp.com/payment/card/7?token=x&lang=fr'), EbillingCardReturn.none);
    expect(of('https://evil.example/payment/card/result?status=success'), EbillingCardReturn.none);
    expect(of('https://qa.gozyapp.com/payment/card/result'), EbillingCardReturn.none);
    expect(ebillingCardReturnOf(null, successUrl: success), EbillingCardReturn.none);
    expect(ebillingCardReturnOf(Uri.parse(success)), EbillingCardReturn.none);
  });
}
