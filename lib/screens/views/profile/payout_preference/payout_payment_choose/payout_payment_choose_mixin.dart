part of '../payout_preference_controller.dart';

mixin PayoutPaymentChooseMixin on ProfileController {
  List<GgetPaymentMethodsData_getPaymentMethods_results?> paymentlist =
      <GgetPaymentMethodsData_getPaymentMethods_results?>[].obs;
  RxInt selectedpaymentType = 0.obs;
  List<dynamic>? listOfPayPalCurrencies = [];

  Future<void> loadPawaPayPayoutOptions();




  Future<void> getPaymentTypes() async {
    // 5 = bank transfer (manual payout): the API returns it only when the app declares it.
    await getPaymentTypeList(operation: 'payout', supportedPaymentTypes: const [1, 2, 3, bankTransferPaymentType])
        .then((paymentListData) async {
      paymentlist.clear();
      paymentlist.addAll(paymentListData.getPaymentMethods?.results
          ?.where((item) =>
              mobilePaymentGatewayForType(item?.paymentType) != null || item?.paymentType == bankTransferPaymentType)
          .toList() ??
          []);
      selectedpaymentType.value = paymentlist.isEmpty ? 0 : (paymentlist.first?.paymentType ?? 0);
      selectedpaymentType.refresh();
      if (paymentlist.any((item) => item?.paymentType == 3)) {
        await loadPawaPayPayoutOptions();
      }
    });
    getPayPalCurrencyList();
  }

  void getPayPalCurrencyList() {
    debugPrint("CurrencySymbol--> ${intl.NumberFormat.simpleCurrency(name: "ZAR").currencySymbol}");
    if(listOfPayPalCurrencies?.isEmpty ?? false) {
      getCurrencyList().then((currencylistdata) {
        listOfPayPalCurrencies?.clear();
        currencylistdata.getCurrencies?.results?.forEach((p0) {
          if ((p0?.isEnable ?? false) && (p0?.isPayment ?? false)) {
            String currency = "${getCurrencySymbol(currency: p0?.symbol)} ${p0
                ?.symbol}";
            if (listOfPayPalCurrencies?.contains(currency) == false) {
              listOfPayPalCurrencies?.add(currency);
            }
          }
        });
      });
    }
  }
}
