part of '../payout_preference_controller.dart';

/// "Virement bancaire" payout method (methodId 5): countries and rules from
/// `getPayoutBankCountries`, local validation (lib/utils/payout_bank.dart), `addPayout`.
mixin PayoutBankDetailsMixin on ProfileController {
  List<GgetPayoutBankCountriesData_getPayoutBankCountries> payoutBankCountries = [];
  String? payoutBankCountryCode;
  String? payoutBankCurrency;
  Map<PayoutBankField, PayoutBankError> payoutBankErrors = {};
  String? payoutBankServerError;
  RxBool isPayoutBankCountriesLoading = false.obs;
  RxBool isPayoutBankSubmitting = false.obs;

  /// CEMAC countries: the owner gives either the IBAN or the 4 RIB fields.
  PayoutBankEntryMode payoutBankEntryMode = PayoutBankEntryMode.iban;

  /// Text fields of the form (country and currency are picked from the API list).
  final Map<PayoutBankField, TextEditingController> payoutBankControllers = {
    for (final field in const [
      PayoutBankField.accountHolderName,
      PayoutBankField.bankName,
      PayoutBankField.bankCode,
      PayoutBankField.branchCode,
      PayoutBankField.accountNumber,
      PayoutBankField.ribKey,
      PayoutBankField.iban,
      PayoutBankField.bicSwift,
      PayoutBankField.bankAddress,
    ])
      field: TextEditingController(),
  };

  void getPayouts();

  /// Country of the payout address (previous step), PayoutCountrySearchMixin.
  String get selectedCountryCode;

  PayoutPreferenceNavigator? get payoutBankNavigator;

  GgetPayoutBankCountriesData_getPayoutBankCountries? get selectedPayoutBankCountry =>
      payoutBankCountries.firstWhereOrNull((item) => item.countryCode == payoutBankCountryCode);

  PayoutBankRulesInput get payoutBankRules {
    final rules = selectedPayoutBankCountry?.rules;
    if (rules == null) return PayoutBankRulesInput.unknown;
    return PayoutBankRulesInput(
      bankCodeLength: rules.bankCodeLength,
      branchCodeLength: rules.branchCodeLength,
      accountNumberLength: rules.accountNumberLength,
      ribKeyLength: rules.ribKeyLength,
      ibanRequired: rules.ibanRequired ?? false,
      bicRequired: rules.bicRequired ?? false,
    );
  }

  /// The list is a GraphQL array at the root of the response: it does not go through
  /// FerryLoggerClient.makeRequest, which expects an object with a status.
  Future<void> loadPayoutBankCountries() async {
    isPayoutBankCountriesLoading.value = true;
    update();
    try {
      if (FerryLoggerClient.client == null) getLink();
      final response = await FerryLoggerClient.client!
          .request(GgetPayoutBankCountriesReq((b) => b..fetchPolicy = FetchPolicy.NetworkOnly))
          .first
          .timeout(const Duration(seconds: 60));
      payoutBankCountries = response.data?.getPayoutBankCountries
              ?.whereType<GgetPayoutBankCountriesData_getPayoutBankCountries>()
              .where((item) => (item.countryCode ?? '').isNotEmpty)
              .toList() ??
          [];
      selectPayoutBankCountry(pickPayoutBankCountry(
        payoutBankCountries.map((item) => item.countryCode!).toList(),
        addressCountry: selectedCountryCode,
        current: payoutBankCountryCode,
      ));
    } catch (error) {
      debugPrint('loadPayoutBankCountries: $error');
      payoutBankCountries = [];
    } finally {
      isPayoutBankCountriesLoading.value = false;
      update();
    }
  }

  bool get isPayoutBankCemac => isCemacCountry(payoutBankCountryCode);

  /// Fields shown in the form: for a CEMAC country, the IBAN or the RIB fields only.
  List<PayoutBankField> get payoutBankVisibleFields {
    final fields = payoutBankControllers.keys.toList();
    if (!isPayoutBankCemac) return fields;
    const ribFields = [
      PayoutBankField.bankCode,
      PayoutBankField.branchCode,
      PayoutBankField.accountNumber,
      PayoutBankField.ribKey,
    ];
    return payoutBankEntryMode == PayoutBankEntryMode.iban
        ? fields.where((field) => !ribFields.contains(field)).toList()
        : fields.where((field) => field != PayoutBankField.iban).toList();
  }

  void selectPayoutBankEntryMode(PayoutBankEntryMode mode) {
    if (payoutBankEntryMode == mode) return;
    payoutBankEntryMode = mode;
    payoutBankErrors = {};
    payoutBankServerError = null;
    update();
  }

  void selectPayoutBankCountry(String? countryCode) {
    payoutBankCountryCode = countryCode;
    payoutBankCurrency = selectedPayoutBankCountry?.currency;
    payoutBankErrors.remove(PayoutBankField.countryCode);
    payoutBankErrors.remove(PayoutBankField.currency);
    update();
  }

  Map<PayoutBankField, String?> get payoutBankValues => {
        PayoutBankField.countryCode: payoutBankCountryCode,
        PayoutBankField.currency: payoutBankCurrency,
        for (final entry in payoutBankControllers.entries) entry.key: entry.value.text,
      };

  /// Translated message of the local error of [field], null when the field is valid.
  String? payoutBankErrorText(PayoutBankField field) {
    final error = payoutBankErrors[field];
    if (error == null) return null;
    final rules = payoutBankRules;
    final length = switch (field) {
      PayoutBankField.bankCode => rules.bankCodeLength,
      PayoutBankField.branchCode => rules.branchCodeLength,
      PayoutBankField.accountNumber => rules.accountNumberLength,
      PayoutBankField.ribKey => rules.ribKeyLength ?? 2,
      _ => null,
    };
    switch (error) {
      case PayoutBankError.required:
        return payoutBankText(payout_bank_err_required);
      case PayoutBankError.tooLong:
        return payoutBankText(payout_bank_err_too_long);
      case PayoutBankError.ribKeyFormat:
        return payoutBankText(payout_bank_err_rib_key, {'count': '${length ?? 2}'});
      case PayoutBankError.bankCodeFormat:
      case PayoutBankError.branchCodeFormat:
      case PayoutBankError.accountNumberFormat:
        return length != null && length > 0
            ? payoutBankText(payout_bank_err_length, {'count': '$length'})
            : payoutBankText(payout_bank_err_format);
      case PayoutBankError.ibanFormat:
        return payoutBankText(payout_bank_err_iban);
      case PayoutBankError.ibanCountry:
        return payoutBankText(payout_bank_err_iban_country, {'country': payoutBankCountryCode ?? ''});
      case PayoutBankError.ibanLength:
        return payoutBankText(payout_bank_err_iban_length, {'count': '$cemacIbanLength'});
      case PayoutBankError.ribKeyMismatch:
        return payoutBankText(payout_bank_err_rib_key_mismatch);
      case PayoutBankError.bicFormat:
        return payoutBankText(payout_bank_err_bic);
    }
  }

  void clearPayoutBankForm() {
    for (final controller in payoutBankControllers.values) {
      controller.clear();
    }
    payoutBankErrors = {};
    payoutBankServerError = null;
    payoutBankEntryMode = PayoutBankEntryMode.iban;
  }

  Future<void> submitPayoutBank() async {
    if (isPayoutBankSubmitting.value) return;
    FocusManager.instance.primaryFocus?.unfocus();
    payoutBankServerError = null;
    // CEMAC: the RIB fields are taken from the IBAN, or the IBAN is built from the RIB.
    final entry = preparePayoutBankEntry(payoutBankValues, payoutBankRules, payoutBankEntryMode);
    payoutBankErrors = entry.errors;
    update();
    if (!entry.isValid) return;

    final values = entry.values;
    String? optional(PayoutBankField field) => values[field]!.isEmpty ? null : values[field];
    isPayoutBankSubmitting.value = true;
    update();
    final params = GaddBankPayoutReq((b) => b.vars
      ..countryCode = values[PayoutBankField.countryCode]
      ..currency = values[PayoutBankField.currency]
      ..accountHolderName = values[PayoutBankField.accountHolderName]
      ..bankName = values[PayoutBankField.bankName]
      ..bankCode = optional(PayoutBankField.bankCode)
      ..branchCode = optional(PayoutBankField.branchCode)
      ..accountNumber = optional(PayoutBankField.accountNumber)
      ..ribKey = optional(PayoutBankField.ribKey)
      ..iban = optional(PayoutBankField.iban)
      ..bicSwift = optional(PayoutBankField.bicSwift)
      ..bankAddress = optional(PayoutBankField.bankAddress));
    try {
      final response = await FerryLoggerClient.makeRequest(
        params,
        this,
        submitPayoutBank,
        isViewLoader: false,
        isStartLoader: false,
        isViewErrorMessage: false,
        isToGet400Message: true,
      )?.timeout(const Duration(seconds: 61));
      final result = (response?.data as GaddBankPayoutData?)?.addPayout;
      if (result?.status == 200) {
        clearPayoutBankForm();
        payoutBankNavigator?.navigateScreen(PayoutPreferenceScreen.payoutPreference);
        getPayouts();
      } else {
        final message = result?.errorMessage;
        payoutBankServerError = (message ?? '').trim().isNotEmpty ? message : payoutBankText(payout_bank_failed);
      }
    } catch (_) {
      payoutBankServerError = payoutBankText(payout_bank_failed);
    } finally {
      isPayoutBankSubmitting.value = false;
      update();
    }
  }
}
