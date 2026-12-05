import 'package:flutter_test/flutter_test.dart';
import 'package:gozy/utils/payout_bank.dart';

/// Validator of the "Virement bancaire" payout form (Docs/cadrage-versements-manuels.md):
/// the lengths come from the `rules` returned by `getPayoutBankCountries`.
void main() {
  // Rules returned by the API for a CEMAC country (Gabon).
  const cemac = PayoutBankRulesInput(bankCodeLength: 5, branchCodeLength: 5, accountNumberLength: 11, ribKeyLength: 2);
  // Rules returned for a country outside the CEMAC.
  const other = PayoutBankRulesInput(ibanRequired: true, bicRequired: true);

  Map<PayoutBankField, String?> gabon([Map<PayoutBankField, String?> changes = const {}]) => {
        PayoutBankField.countryCode: 'GA',
        PayoutBankField.currency: 'XAF',
        PayoutBankField.accountHolderName: 'Jean Test',
        PayoutBankField.bankName: 'Banque Test',
        PayoutBankField.bankCode: '40001',
        PayoutBankField.branchCode: '09000',
        PayoutBankField.accountNumber: '1234567890A',
        PayoutBankField.ribKey: '12',
        ...changes,
      };

  group('CEMAC rules', () {
    test('valid RIB, IBAN and BIC optional', () {
      expect(validatePayoutBankForm(gabon(), cemac), isEmpty);
    });

    test('spaces and dashes are ignored, codes upper-cased', () {
      final input = gabon({PayoutBankField.bankCode: '400 01', PayoutBankField.accountNumber: '12345-67890a'});
      expect(validatePayoutBankForm(input, cemac), isEmpty);
      final values = normalizePayoutBankValues(input);
      expect(values[PayoutBankField.bankCode], '40001');
      expect(values[PayoutBankField.accountNumber], '1234567890A');
    });

    test('required fields', () {
      final errors = validatePayoutBankForm(
        gabon({
          PayoutBankField.accountHolderName: ' ',
          PayoutBankField.bankName: null,
          PayoutBankField.bankCode: '',
          PayoutBankField.branchCode: '',
          PayoutBankField.accountNumber: '',
          PayoutBankField.ribKey: '',
        }),
        cemac,
      );
      expect(errors, {
        PayoutBankField.accountHolderName: PayoutBankError.required,
        PayoutBankField.bankName: PayoutBankError.required,
        PayoutBankField.bankCode: PayoutBankError.required,
        PayoutBankField.branchCode: PayoutBankError.required,
        PayoutBankField.accountNumber: PayoutBankError.required,
        PayoutBankField.ribKey: PayoutBankError.required,
      });
    });

    test('lengths 5 / 5 / 11 / 2 and RIB key digits only', () {
      final errors = validatePayoutBankForm(
        gabon({
          PayoutBankField.bankCode: '4000',
          PayoutBankField.branchCode: '090001',
          PayoutBankField.accountNumber: '123456789',
          PayoutBankField.ribKey: '1A',
        }),
        cemac,
      );
      expect(errors, {
        PayoutBankField.bankCode: PayoutBankError.bankCodeFormat,
        PayoutBankField.branchCode: PayoutBankError.branchCodeFormat,
        PayoutBankField.accountNumber: PayoutBankError.accountNumberFormat,
        PayoutBankField.ribKey: PayoutBankError.ribKeyFormat,
      });
    });

    test('optional IBAN and BIC are still checked when given', () {
      final errors = validatePayoutBankForm(
        gabon({PayoutBankField.iban: 'FR7630006000011234567890188', PayoutBankField.bicSwift: 'BAD'}),
        cemac,
      );
      expect(errors, {
        PayoutBankField.iban: PayoutBankError.ibanFormat,
        PayoutBankField.bicSwift: PayoutBankError.bicFormat,
      });
    });

    test('country and currency come from the API list', () {
      final errors = validatePayoutBankForm(
        gabon({PayoutBankField.countryCode: null, PayoutBankField.currency: ''}),
        cemac,
      );
      expect(errors.keys, containsAll([PayoutBankField.countryCode, PayoutBankField.currency]));
    });

    test('holder and bank name limited to 255 characters', () {
      final errors = validatePayoutBankForm(gabon({PayoutBankField.bankName: 'a' * 256}), cemac);
      expect(errors, {PayoutBankField.bankName: PayoutBankError.tooLong});
    });
  });

  group('other countries: IBAN + BIC', () {
    Map<PayoutBankField, String?> france([Map<PayoutBankField, String?> changes = const {}]) => {
          PayoutBankField.countryCode: 'FR',
          PayoutBankField.currency: 'EUR',
          PayoutBankField.accountHolderName: 'Jean Test',
          PayoutBankField.bankName: 'Banque Test',
          PayoutBankField.iban: 'FR76 3000 6000 0112 3456 7890 189',
          PayoutBankField.bicSwift: 'agrifrpp',
          ...changes,
        };

    test('valid IBAN and BIC, RIB fields optional', () {
      expect(validatePayoutBankForm(france(), other), isEmpty);
    });

    test('IBAN and BIC required', () {
      final errors = validatePayoutBankForm(france({PayoutBankField.iban: '', PayoutBankField.bicSwift: ''}), other);
      expect(errors, {
        PayoutBankField.iban: PayoutBankError.required,
        PayoutBankField.bicSwift: PayoutBankError.required,
      });
    });

    test('wrong IBAN check digits', () {
      final errors = validatePayoutBankForm(france({PayoutBankField.iban: 'FR7630006000011234567890188'}), other);
      expect(errors, {PayoutBankField.iban: PayoutBankError.ibanFormat});
    });

    test('optional RIB key given: exactly 2 digits', () {
      expect(validatePayoutBankForm(france({PayoutBankField.ribKey: '1'}), other),
          {PayoutBankField.ribKey: PayoutBankError.ribKeyFormat});
      expect(validatePayoutBankForm(france({PayoutBankField.ribKey: '12'}), other), isEmpty);
    });

    test('unknown rules fall back to IBAN + BIC', () {
      final errors = validatePayoutBankForm(france({PayoutBankField.iban: null}), PayoutBankRulesInput.unknown);
      expect(errors, {PayoutBankField.iban: PayoutBankError.required});
    });
  });

  test('IBAN and BIC checks', () {
    expect(isValidIban('GB82 WEST 1234 5698 7654 32'), isTrue);
    expect(isValidIban('GB82 WEST 1234 5698 7654 33'), isFalse);
    expect(isValidBic('DEUTDEFF'), isTrue);
    expect(isValidBic('DEUTDEFF500'), isTrue);
    expect(isValidBic('DEUT1EFF'), isFalse);
  });

  test('labels', () {
    expect(payoutBankAccountLabel('Banque', '1234'), 'Banque – •••• 1234');
    expect(payoutBankAccountLabel('Bank', null), 'Bank');
    expect(payoutBankAccountLabel('Banque', '1234', bankName: ' BGFIBank '), 'BGFIBank – •••• 1234');
    expect(payoutBankAccountLabel('Banque', '1234', bankName: ''), 'Banque – •••• 1234');
    expect(payoutCurrencyLabel('XAF'), 'XAF');
    expect(payoutCurrencyLabel('Franc CFA XAF'), 'XAF');
    expect(payoutCurrencyLabel(null), '');
    expect(payoutHistoryDate(paidAt: '1733400000000', createdAt: '1733300000000'), '1733400000000');
    expect(payoutHistoryDate(paidAt: null, createdAt: '1733300000000'), '1733300000000');
    expect(payoutHistoryDate(paidAt: '2024-12-05', createdAt: '1733300000000'), '1733300000000');
    expect(payoutLast4(null, 42), '0042');
    expect(payoutLast4('9876', 42), '9876');
    expect(transactionPayoutMethodLabel(executionMode: 'manual', paymentMethodName: 'PawaPay', manualLabel: 'Virement manuel'),
        'Virement manuel');
    expect(transactionPayoutMethodLabel(executionMode: 'auto', paymentMethodName: 'PawaPay', manualLabel: 'x'), 'PawaPay');
    expect(transactionPayoutMethodLabel(executionMode: null, paymentMethodName: '', manualLabel: 'x'), isNull);
  });

  // Example IBANs of the SWIFT IBAN registry (valid check digits and RIB keys).
  const registry = {
    'GA': 'GA2140021010032001890020126',
    'CM': 'CM2110002000300277976315008',
    'CG': 'CG3930013020003710721836132',
    'TD': 'TD8960002000010271091600153',
    'CF': 'CF4220001000010120069700160',
    'GQ': 'GQ7050002001003715228190196',
  };

  group('CEMAC IBAN / RIB', () {
    test('countries', () {
      expect(cemacCountryCodes.every(isCemacCountry), isTrue);
      expect(isCemacCountry('ga'), isTrue);
      expect(isCemacCountry('FR'), isFalse);
      expect(isCemacCountry(null), isFalse);
    });

    test('RIB key: known vectors, letters mapped to digits', () {
      registry.forEach((_, iban) {
        final rib = CemacRib.fromRib(iban.substring(4));
        expect(computeRibKey(rib.bankCode, rib.branchCode, rib.accountNumber), rib.ribKey, reason: iban);
      });
      expect(computeRibKey('30006', '00001', '12345678901'), '89');
      // A = 1, J = 1, S = 2: same key as the digits.
      expect(computeRibKey('30006', '00001', 'A2345678901'), computeRibKey('30006', '00001', '12345678901'));
      expect(computeRibKey('30006', '00001', 'S2345678901'), computeRibKey('30006', '00001', '22345678901'));
      expect(computeRibKey('30006', '00001', '1234567890#'), isNull);
    });

    test('IBAN built from the RIB', () {
      registry.forEach((country, iban) => expect(buildIban(country, iban.substring(4)), iban));
      expect(buildIban('FR', '30006000011234567890189'), 'FR7630006000011234567890189');
      expect(buildIban('GB', 'WEST12345698765432'), 'GB82WEST12345698765432');
    });

    test('IBAN checks', () {
      expect(cemacIbanError('GA21 4002 1010 0320 0189 0020 126', 'GA'), isNull);
      expect(cemacIbanError('', 'GA'), PayoutBankError.required);
      expect(cemacIbanError(registry['CM'], 'GA'), PayoutBankError.ibanCountry);
      expect(cemacIbanError('GA214002101003200189002012', 'GA'), PayoutBankError.ibanLength);
      expect(cemacIbanError('GA2240021010032001890020126', 'GA'), PayoutBankError.ibanFormat);
      final rib = parseCemacIban(registry['GA'], 'GA')!;
      expect([rib.bankCode, rib.branchCode, rib.accountNumber, rib.ribKey], ['40021', '01003', '20018900201', '26']);
      expect(parseCemacIban('GA2240021010032001890020126', 'GA'), isNull);
    });

    const cemacRules =
        PayoutBankRulesInput(bankCodeLength: 5, branchCodeLength: 5, accountNumberLength: 11, ribKeyLength: 2);
    Map<PayoutBankField, String?> base(Map<PayoutBankField, String?> changes) => {
          PayoutBankField.countryCode: 'GA',
          PayoutBankField.currency: 'XAF',
          PayoutBankField.accountHolderName: 'Jean Test',
          PayoutBankField.bankName: 'BGFIBank',
          ...changes,
        };

    test('IBAN mode: RIB fields taken from the IBAN, typed RIB fields ignored', () {
      final entry = preparePayoutBankEntry(
        base({PayoutBankField.iban: 'ga21 4002 1010 0320 0189 0020 126', PayoutBankField.bankCode: '99999'}),
        cemacRules,
        PayoutBankEntryMode.iban,
      );
      expect(entry.errors, isEmpty);
      expect(entry.values[PayoutBankField.iban], registry['GA']);
      expect(entry.values[PayoutBankField.bankCode], '40021');
      expect(entry.values[PayoutBankField.branchCode], '01003');
      expect(entry.values[PayoutBankField.accountNumber], '20018900201');
      expect(entry.values[PayoutBankField.ribKey], '26');
    });

    test('IBAN mode: errors on the IBAN only', () {
      PayoutBankEntry run(String? iban) =>
          preparePayoutBankEntry(base({PayoutBankField.iban: iban}), cemacRules, PayoutBankEntryMode.iban);
      expect(run('').errors, {PayoutBankField.iban: PayoutBankError.required});
      expect(run(registry['CM']).errors, {PayoutBankField.iban: PayoutBankError.ibanCountry});
      expect(run('GA21400210100320018900201').errors, {PayoutBankField.iban: PayoutBankError.ibanLength});
      expect(run('GA2240021010032001890020126').errors, {PayoutBankField.iban: PayoutBankError.ibanFormat});
      // Valid check digits, wrong RIB key (12 instead of 71).
      expect(run('GA6240001010011234567123412').errors, {PayoutBankField.iban: PayoutBankError.ribKeyMismatch});
      expect(run('GA2140001010011234567123471').errors, isEmpty);
    });

    test('RIB mode: IBAN built, key checked, typed IBAN ignored', () {
      PayoutBankEntry run(String key) => preparePayoutBankEntry(
            base({
              PayoutBankField.bankCode: '40021',
              PayoutBankField.branchCode: '01003',
              PayoutBankField.accountNumber: '20018900201',
              PayoutBankField.ribKey: key,
              PayoutBankField.iban: 'FR7630006000011234567890189',
            }),
            cemacRules,
            PayoutBankEntryMode.rib,
          );
      final valid = run('26');
      expect(valid.errors, isEmpty);
      expect(valid.values[PayoutBankField.iban], registry['GA']);
      final wrongKey = run('27');
      expect(wrongKey.errors, {PayoutBankField.ribKey: PayoutBankError.ribKeyMismatch});
      expect(wrongKey.values[PayoutBankField.iban], isEmpty);
    });

    test('RIB mode: lengths still checked', () {
      final entry = preparePayoutBankEntry(
        base({PayoutBankField.bankCode: '4002', PayoutBankField.branchCode: '01003'}),
        cemacRules,
        PayoutBankEntryMode.rib,
      );
      expect(entry.errors, {
        PayoutBankField.bankCode: PayoutBankError.bankCodeFormat,
        PayoutBankField.accountNumber: PayoutBankError.required,
        PayoutBankField.ribKey: PayoutBankError.required,
      });
    });

    test('other countries keep IBAN + BIC', () {
      final entry = preparePayoutBankEntry(
        {
          PayoutBankField.countryCode: 'FR',
          PayoutBankField.currency: 'EUR',
          PayoutBankField.accountHolderName: 'Jean Test',
          PayoutBankField.bankName: 'Banque Test',
          PayoutBankField.iban: 'FR7630006000011234567890189',
        },
        PayoutBankRulesInput.unknown,
        PayoutBankEntryMode.rib,
      );
      expect(entry.errors, {PayoutBankField.bicSwift: PayoutBankError.required});
      expect(entry.values[PayoutBankField.iban], 'FR7630006000011234567890189');
    });
  });

  test('default country of the bank form', () {
    expect(pickPayoutBankCountry(['CM', 'GA'], addressCountry: 'ga'), 'GA');
    expect(pickPayoutBankCountry(['CM', 'GA'], addressCountry: 'FR', current: 'GA'), 'GA');
    expect(pickPayoutBankCountry(['CM', 'GA'], addressCountry: 'FR'), 'CM');
    expect(pickPayoutBankCountry([], addressCountry: 'GA'), isNull);
  });
}
