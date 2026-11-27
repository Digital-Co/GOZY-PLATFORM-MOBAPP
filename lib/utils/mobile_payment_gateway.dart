enum MobilePaymentGateway {
  paypal,
  stripe,
  pawaPay,
  ebillingCard,
  ebillingMoov
}

const int ebillingMethodId = 4;
const String ebillingMoovProvider = 'EBILLING_MOOV';

MobilePaymentGateway? mobilePaymentGatewayForMethod(
    {int? id, int? paymentType}) {
  if (id == ebillingMethodId) return MobilePaymentGateway.ebillingCard;
  return mobilePaymentGatewayForType(paymentType);
}

bool isVisibleMobilePaymentMethod({int? id, int? paymentType, bool? enabled}) {
  if (enabled == false || id == 2) return false;
  return mobilePaymentGatewayForMethod(id: id, paymentType: paymentType) !=
      null;
}

bool isEbillingStatusComplete(String? status) => status == 'COMPLETED';
bool isEbillingStatusFailed(String? status) => status == 'FAILED';

bool usesEbillingMoov({required String? country, required String? provider}) =>
    country?.toUpperCase() == 'GA' && provider == ebillingMoovProvider;

bool isUnavailableGabonMoov({
  required String? country,
  required String? provider,
  String? displayName,
}) =>
    country?.toUpperCase() == 'GA' &&
    provider != ebillingMoovProvider &&
    RegExp(r'moov', caseSensitive: false).hasMatch('$provider $displayName');

MobilePaymentGateway? mobilePaymentGatewayForType(int? paymentType) {
  switch (paymentType) {
    case 1:
      return MobilePaymentGateway.paypal;
    case 2:
      return MobilePaymentGateway.stripe;
    case 3:
      return MobilePaymentGateway.pawaPay;
    default:
      return null;
  }
}

extension MobilePaymentGatewayBehavior on MobilePaymentGateway {
  bool get usesStripePaymentSheet => this == MobilePaymentGateway.stripe;
  bool get supportsServicePlans => this != MobilePaymentGateway.pawaPay;
}
