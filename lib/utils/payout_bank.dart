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
  /// IBAN of another country than the selected one.
  ibanCountry,
  /// CEMAC IBAN that has not exactly [cemacIbanLength] characters.
  ibanLength,
  /// RIB key that does not match the bank code, branch code and account number.
  ribKeyMismatch,
}

/// CEMAC countries: RIB of 23 characters (bank code 5, branch code 5, account number 11,
/// RIB key 2), IBAN = country + 2 check digits + RIB. Same list as the API.
const Set<String> cemacCountryCodes = {'GA', 'CM', 'CG', 'TD', 'CF', 'GQ'};
const int cemacRibLength = 23;
const int cemacIbanLength = 27;

bool isCemacCountry(String? countryCode) => cemacCountryCodes.contains(_compact(countryCode));

/// How a CEMAC owner gives the account: the IBAN alone, or the 4 fields of the RIB.
enum PayoutBankEntryMode { iban, rib }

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

/// Remainder modulo 97 of [value] with the letters converted ISO 13616 style (A = 10 … Z = 35).
int _ibanMod97(String value) {
  var remainder = 0;
  for (final unit in value.codeUnits) {
    final digits = unit >= 65 && unit <= 90 ? '${unit - 55}' : String.fromCharCode(unit);
    for (final digit in digits.codeUnits) {
      remainder = (remainder * 10 + (digit - 48)) % 97;
    }
  }
  return remainder;
}

/// ISO 13616: country + check digits + BBAN, mod 97 = 1.
bool isValidIban(String? value) {
  final iban = _compact(value);
  if (!RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{10,30}$').hasMatch(iban)) return false;
  return _ibanMod97(iban.substring(4) + iban.substring(0, 4)) == 1;
}

/// IBAN built from [countryCode] and [bban] (ISO 13616 check digits = 98 - mod97(BBAN + country + "00")).
String buildIban(String countryCode, String bban) {
  final country = _compact(countryCode);
  final account = _compact(bban);
  final check = 98 - _ibanMod97('$account${country}00');
  return '$country${check.toString().padLeft(2, '0')}$account';
}

/// RIB key (CEMAC / France): letters → digits (A,J = 1 … I,R,Z = 9), then
/// key = 97 - ((89 × bank + 15 × branch + 3 × account) mod 97). Null when a part is not alphanumeric.
String? computeRibKey(String bankCode, String branchCode, String accountNumber) {
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  int? mod97(String value) {
    var remainder = 0;
    for (final char in _compact(value).split('')) {
      final digit = int.tryParse(char) ?? _ribLetterDigit(letters.indexOf(char));
      if (digit == null) return null;
      remainder = (remainder * 10 + digit) % 97;
    }
    return remainder;
  }

  final bank = mod97(bankCode);
  final branch = mod97(branchCode);
  final account = mod97(accountNumber);
  if (bank == null || branch == null || account == null) return null;
  final key = 97 - ((89 * bank + 15 * branch + 3 * account) % 97);
  return key.toString().padLeft(2, '0');
}

int? _ribLetterDigit(int index) {
  if (index < 0) return null;
  if (index < 9) return index + 1; // A..I
  if (index < 18) return index - 8; // J..R
  return index - 16; // S..Z
}

/// Parts of a CEMAC RIB (23 characters).
class CemacRib {
  const CemacRib({required this.bankCode, required this.branchCode, required this.accountNumber, required this.ribKey});

  factory CemacRib.fromRib(String rib) => CemacRib(
        bankCode: rib.substring(0, 5),
        branchCode: rib.substring(5, 10),
        accountNumber: rib.substring(10, 21),
        ribKey: rib.substring(21, 23),
      );

  final String bankCode;
  final String branchCode;
  final String accountNumber;
  final String ribKey;

  String get rib => '$bankCode$branchCode$accountNumber$ribKey';
}

/// Checks a CEMAC IBAN of [countryCode]: same country prefix, [cemacIbanLength] characters,
/// RIB key of 2 digits and ISO 13616 check digits. Null when valid.
PayoutBankError? cemacIbanError(String? value, String? countryCode) {
  final iban = _compact(value);
  final country = _compact(countryCode);
  if (iban.isEmpty) return PayoutBankError.required;
  if (iban.length < 2 || iban.substring(0, 2) != country) return PayoutBankError.ibanCountry;
  if (iban.length != cemacIbanLength) return PayoutBankError.ibanLength;
  if (!RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{21}[0-9]{2}$').hasMatch(iban) || !isValidIban(iban)) {
    return PayoutBankError.ibanFormat;
  }
  return null;
}

/// RIB parts of a valid CEMAC IBAN (see [cemacIbanError]), else null.
CemacRib? parseCemacIban(String? value, String? countryCode) {
  if (cemacIbanError(value, countryCode) != null) return null;
  return CemacRib.fromRib(_compact(value).substring(4));
}

/// Result of [preparePayoutBankEntry]: the errors of the form, and the values to send to `addPayout`.
class PayoutBankEntry {
  const PayoutBankEntry(this.errors, this.values);

  final Map<PayoutBankField, PayoutBankError> errors;
  final Map<PayoutBankField, String> values;

  bool get isValid => errors.isEmpty;
}

const List<PayoutBankField> _ribFields = [
  PayoutBankField.bankCode,
  PayoutBankField.branchCode,
  PayoutBankField.accountNumber,
  PayoutBankField.ribKey,
];

/// Validates the bank form and completes the values sent to the API.
/// - CEMAC country, [PayoutBankEntryMode.iban]: only the IBAN is typed; the 4 RIB fields
///   are taken from it.
/// - CEMAC country, [PayoutBankEntryMode.rib]: the 4 RIB fields are typed, the RIB key is
///   checked and the IBAN is built from them.
/// - Other countries: [validatePayoutBankForm] as is (IBAN + BIC).
PayoutBankEntry preparePayoutBankEntry(
  Map<PayoutBankField, String?> input,
  PayoutBankRulesInput rules,
  PayoutBankEntryMode mode,
) {
  final values = normalizePayoutBankValues(input);
  final country = values[PayoutBankField.countryCode]!;
  if (!isCemacCountry(country)) return PayoutBankEntry(validatePayoutBankForm(values, rules), values);

  if (mode == PayoutBankEntryMode.iban) {
    final ibanError = cemacIbanError(values[PayoutBankField.iban], country);
    final rib = ibanError == null ? parseCemacIban(values[PayoutBankField.iban], country) : null;
    for (final field in _ribFields) {
      values[field] = '';
    }
    if (rib != null) {
      values[PayoutBankField.bankCode] = rib.bankCode;
      values[PayoutBankField.branchCode] = rib.branchCode;
      values[PayoutBankField.accountNumber] = rib.accountNumber;
      values[PayoutBankField.ribKey] = rib.ribKey;
    }
    final errors = validatePayoutBankForm(values, rules);
    // The RIB fields are not shown in this mode: their errors are the IBAN's.
    var ribInvalid = false;
    for (final field in _ribFields) {
      if (errors.remove(field) != null) ribInvalid = true;
    }
    errors.remove(PayoutBankField.iban);
    if (ibanError != null) {
      errors[PayoutBankField.iban] = ibanError;
    } else if (ribInvalid) {
      errors[PayoutBankField.iban] = PayoutBankError.ibanFormat;
    } else if (rib != null && computeRibKey(rib.bankCode, rib.branchCode, rib.accountNumber) != rib.ribKey) {
      errors[PayoutBankField.iban] = PayoutBankError.ribKeyMismatch;
    }
    return PayoutBankEntry(errors, values);
  }

  values[PayoutBankField.iban] = '';
  final errors = validatePayoutBankForm(values, rules);
  if (!_ribFields.any(errors.containsKey)) {
    final rib = CemacRib(
      bankCode: values[PayoutBankField.bankCode]!,
      branchCode: values[PayoutBankField.branchCode]!,
      accountNumber: values[PayoutBankField.accountNumber]!,
      ribKey: values[PayoutBankField.ribKey]!,
    );
    if (computeRibKey(rib.bankCode, rib.branchCode, rib.accountNumber) != rib.ribKey) {
      errors[PayoutBankField.ribKey] = PayoutBankError.ribKeyMismatch;
    } else if (rib.rib.length == cemacRibLength) {
      values[PayoutBankField.iban] = buildIban(country, rib.rib);
    }
  }
  return PayoutBankEntry(errors, values);
}

/// Country preselected in the bank form: the one of the payout address when the API lists
/// it, else the current choice when still listed, else the first of the list.
String? pickPayoutBankCountry(List<String> listed, {String? addressCountry, String? current}) {
  final address = _compact(addressCountry);
  if (address.isNotEmpty && listed.contains(address)) return address;
  if (current != null && listed.contains(current)) return current;
  return listed.isEmpty ? null : listed.first;
}

/// Currency code shown on the payout cards ("XAF"), from "XAF" or "Franc CFA XAF" values.
String payoutCurrencyLabel(String? currency) {
  final text = _text(currency);
  if (text.isEmpty) return '';
  return text.split(RegExp(r'\s+')).last;
}

/// Date shown for a payout in the transaction history: the payment date when given, else
/// the creation date (both are milliseconds strings).
String? payoutHistoryDate({String? paidAt, String? createdAt}) {
  final paid = _text(paidAt);
  if (paid.isNotEmpty && int.tryParse(paid) != null) return paid;
  return createdAt;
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

/// "BGFIBank – •••• 1234": the bank name of the account, else [bankWord] ("Banque",
/// translated by the caller).
String payoutBankAccountLabel(String bankWord, String? last4, {String? bankName}) {
  final name = _text(bankName).isEmpty ? bankWord : _text(bankName);
  final digits = _text(last4);
  return digits.isEmpty ? name : '$name – •••• $digits';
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
