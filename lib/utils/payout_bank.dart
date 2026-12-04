// "Virement bancaire" payout method of the owners (Docs/cadrage-versements-manuels.md).
// Pure Dart (no Flutter / GetX import) so the validator is unit tested.
// It mirrors GOZY-API src/helpers/bankDetailsValidation.js, but the lengths come from the
// `rules` returned by `getPayoutBankCountries` (never hard-coded per country): the server
// stays the reference and its errorMessage is shown when it refuses the details.

/// `PaymentMethods.id` and `paymentType` of the bank transfer payout method.
const int bankTransferMethodId = 5;
const int bankTransferPaymentType = 5;

/// Icon of the bank transfer method (lists and choice of the payout method).
const String bankTransferIcon = 'res/drawable/bank_transfer.svg';

/// Value of `TransactionHistory.executionMode` for a payout done by hand by the admin.
const String manualExecutionMode = 'manual';

const int _textMax = 255;

enum PayoutBankField {
  countryCode,
  currency,
  accountHolderName,
  bankName,
  bankCode,
  branchCode,
  accountNumber,
  ribKey,
  iban,
  bicSwift,
  bankAddress,
}

/// Same codes as the API / Web validator.
enum PayoutBankError {
  required,
  tooLong,
  bankCodeFormat,
  branchCodeFormat,
  accountNumberFormat,
  ribKeyFormat,
  ibanFormat,
  bicFormat,
}

/// `PayoutBankRules` of the selected country.
class PayoutBankRulesInput {
  const PayoutBankRulesInput({
    this.bankCodeLength,
    this.branchCodeLength,
    this.accountNumberLength,
    this.ribKeyLength,
    this.ibanRequired = false,
    this.bicRequired = false,
  });

  final int? bankCodeLength;
  final int? branchCodeLength;
  final int? accountNumberLength;
  final int? ribKeyLength;
  final bool ibanRequired;
  final bool bicRequired;

  /// Rules unknown (country not returned by the API): the strictest fallback, IBAN + BIC.
  static const PayoutBankRulesInput unknown = PayoutBankRulesInput(ibanRequired: true, bicRequired: true);
}

String _text(String? value) => (value ?? '').trim();

String _compact(String? value) => _text(value).replaceAll(RegExp(r'[\s-]'), '').toUpperCase();

/// Normalized values sent to `addPayout` (codes upper-cased, spaces and dashes removed).
Map<PayoutBankField, String> normalizePayoutBankValues(Map<PayoutBankField, String?> input) {
  const compacted = {
    PayoutBankField.countryCode,
    PayoutBankField.currency,
    PayoutBankField.bankCode,
    PayoutBankField.branchCode,
    PayoutBankField.accountNumber,
    PayoutBankField.ribKey,
    PayoutBankField.iban,
    PayoutBankField.bicSwift,
  };
  return {
    for (final field in PayoutBankField.values)
      field: compacted.contains(field) ? _compact(input[field]) : _text(input[field]),
  };
}

/// ISO 13616: country + check digits + BBAN, mod 97 = 1.
bool isValidIban(String? value) {
  final iban = _compact(value);
  if (!RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{10,30}$').hasMatch(iban)) return false;
  final rearranged = iban.substring(4) + iban.substring(0, 4);
  var remainder = 0;
  for (final unit in rearranged.codeUnits) {
    final digits = unit >= 65 && unit <= 90 ? '${unit - 55}' : String.fromCharCode(unit);
    for (final digit in digits.codeUnits) {
      remainder = (remainder * 10 + (digit - 48)) % 97;
    }
  }
  return remainder == 1;
}

bool isValidBic(String? value) => RegExp(r'^[A-Z]{6}[A-Z0-9]{2}([A-Z0-9]{3})?$').hasMatch(_compact(value));

PayoutBankError? _code(String value, int? exactLength, int maxLength, PayoutBankError format, {bool digitsOnly = false}) {
  final chars = digitsOnly ? '0-9' : 'A-Z0-9';
  final pattern = exactLength != null && exactLength > 0 ? '^[$chars]{$exactLength}\$' : '^[$chars]{1,$maxLength}\$';
  if (value.isEmpty) return exactLength != null && exactLength > 0 ? PayoutBankError.required : null;
  return RegExp(pattern).hasMatch(value) ? null : format;
}

/// Errors of the bank form (empty map = valid). A length given by [rules] makes the field
/// required with exactly that many characters; without a length the field is optional.
Map<PayoutBankField, PayoutBankError> validatePayoutBankForm(
  Map<PayoutBankField, String?> input,
  PayoutBankRulesInput rules,
) {
  final values = normalizePayoutBankValues(input);
  final errors = <PayoutBankField, PayoutBankError>{};
  void put(PayoutBankField field, PayoutBankError? error) {
    if (error != null) errors[field] = error;
  }

  if (!RegExp(r'^[A-Z]{2}$').hasMatch(values[PayoutBankField.countryCode]!)) {
    errors[PayoutBankField.countryCode] = PayoutBankError.required;
  }
  if (!RegExp(r'^[A-Z]{3}$').hasMatch(values[PayoutBankField.currency]!)) {
    errors[PayoutBankField.currency] = PayoutBankError.required;
  }
  for (final field in [PayoutBankField.accountHolderName, PayoutBankField.bankName]) {
    final value = values[field]!;
    if (value.isEmpty) {
      errors[field] = PayoutBankError.required;
    } else if (value.length > _textMax) {
      errors[field] = PayoutBankError.tooLong;
    }
  }
  if (values[PayoutBankField.bankAddress]!.length > _textMax) {
    errors[PayoutBankField.bankAddress] = PayoutBankError.tooLong;
  }

  put(PayoutBankField.bankCode,
      _code(values[PayoutBankField.bankCode]!, rules.bankCodeLength, 10, PayoutBankError.bankCodeFormat));
  put(PayoutBankField.branchCode,
      _code(values[PayoutBankField.branchCode]!, rules.branchCodeLength, 10, PayoutBankError.branchCodeFormat));
  put(PayoutBankField.accountNumber,
      _code(values[PayoutBankField.accountNumber]!, rules.accountNumberLength, 34, PayoutBankError.accountNumberFormat));
  // RIB key: digits only; exactly 2 when optional (no length rule) but given.
  put(PayoutBankField.ribKey,
      _code(values[PayoutBankField.ribKey]!, rules.ribKeyLength, 2, PayoutBankError.ribKeyFormat, digitsOnly: true));
  final ribKey = values[PayoutBankField.ribKey]!;
  if ((rules.ribKeyLength ?? 0) <= 0 && ribKey.isNotEmpty && ribKey.length != 2) {
    errors[PayoutBankField.ribKey] = PayoutBankError.ribKeyFormat;
  }

  final iban = values[PayoutBankField.iban]!;
  if (iban.isNotEmpty) {
    if (!isValidIban(iban)) errors[PayoutBankField.iban] = PayoutBankError.ibanFormat;
  } else if (rules.ibanRequired) {
    errors[PayoutBankField.iban] = PayoutBankError.required;
  }
  final bic = values[PayoutBankField.bicSwift]!;
  if (bic.isNotEmpty) {
    if (!isValidBic(bic)) errors[PayoutBankField.bicSwift] = PayoutBankError.bicFormat;
  } else if (rules.bicRequired) {
    errors[PayoutBankField.bicSwift] = PayoutBankError.required;
  }
  return errors;
}

/// "Banque – •••• 1234" (the word "Banque" is translated by the caller).
String payoutBankAccountLabel(String bankWord, String? last4) {
  final digits = _text(last4);
  return digits.isEmpty ? bankWord : '$bankWord – •••• $digits';
}

/// Last 4 digits of a payout account: the bank details when present, else `last4Digits`
/// (kept by the API for the lists of the old versions), left-padded to 4 characters.
String? payoutLast4(String? bankLast4, int? last4Digits) {
  final fromBank = _text(bankLast4);
  if (fromBank.isNotEmpty) return fromBank;
  return last4Digits?.toString().padLeft(4, '0');
}

/// Payout method shown in the owner's transaction history: [manualLabel] when the admin paid
/// by hand, else the method name returned by the API (null when unknown).
String? transactionPayoutMethodLabel({
  String? executionMode,
  String? paymentMethodName,
  required String manualLabel,
}) {
  if (_text(executionMode).toLowerCase() == manualExecutionMode) return manualLabel;
  final name = _text(paymentMethodName);
  return name.isEmpty ? null : name;
}
