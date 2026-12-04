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
    expect(payoutLast4(null, 42), '0042');
    expect(payoutLast4('9876', 42), '9876');
    expect(transactionPayoutMethodLabel(executionMode: 'manual', paymentMethodName: 'PawaPay', manualLabel: 'Virement manuel'),
        'Virement manuel');
    expect(transactionPayoutMethodLabel(executionMode: 'auto', paymentMethodName: 'PawaPay', manualLabel: 'x'), 'PawaPay');
    expect(transactionPayoutMethodLabel(executionMode: null, paymentMethodName: '', manualLabel: 'x'), isNull);
  });
}
