/// Return of the eBilling card page (GOZY-WEB `/payment/card/result?status=success|failed&reservationId=…`).
///
/// The success and failed URLs share the same path: only the `status` query parameter tells them apart.
/// `expired`: the page link (15 min token) is no longer valid; the app loads a fresh link without asking anything.
enum EbillingCardReturn { none, success, failed, expired }

EbillingCardReturn ebillingCardReturnOf(Uri? uri, {String? successUrl, String? failedUrl}) {
  if (uri == null) return EbillingCardReturn.none;
  final target = Uri.tryParse(successUrl ?? failedUrl ?? '');
  if (target == null || uri.host != target.host || uri.path != target.path) return EbillingCardReturn.none;
  switch (uri.queryParameters['status']) {
    case 'success':
      return EbillingCardReturn.success;
    case 'failed':
      return EbillingCardReturn.failed;
    case 'expired':
      return EbillingCardReturn.expired;
    default:
      return EbillingCardReturn.none;
  }
}
