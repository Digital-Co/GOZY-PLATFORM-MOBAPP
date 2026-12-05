import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/resources/app_colors.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/widgets/common/custom_bottomsheet/custom_getx_bottomsheet.dart';
import 'package:gozy/widgets/common/custom_text/custom_title_text.dart';
import 'package:gozy/widgets/common/custom_textfield/custom_prefix_textfield.dart';
import 'package:gozy/widgets/custom_text.dart';
import 'package:gozy/widgets/owner/step_item_model.dart';

import '../../../../../constant.dart';
import '../../../../../generated/assets.dart';
import '../../../../../resources/app_lang.dart';
import '../../../../../resources/app_layout.dart';
import '../../../../../utils/payout_bank.dart';
import '../../../../../utils/payout_bank_texts.dart';
import '../../../../../widgets/common/custom_bottomsheet/custom_draggable_bottomsheet.dart';
import '../../../../../widgets/common/custom_button/primary_button.dart';
import '../../../../../widgets/common/custom_container/custom_bottom_item_shadow_container.dart';
import '../../../../../widgets/common_extension_functions.dart';
import '../../../../../widgets/custom_stateful_widget.dart';
import '../../../base_controller.dart';
import '../../../custom_scaffold.dart';
import '../payout_preference_controller.dart';

/// Form of the "Virement bancaire" payout method (methodId 5). The required fields and
/// their lengths follow the `rules` of the selected country returned by the API.
class PayoutBankDetails extends CustomStatefulWidget {
  const PayoutBankDetails({super.key});

  @override
  PayoutBankDetailsState createState() => PayoutBankDetailsState();
}

class PayoutBankDetailsState extends CustomStatefulWidgetState<PayoutBankDetails> with TickerProviderStateMixin {
  PayoutPreferenceController controller = Get.find();
  static AppLayoutModel? profileLayout = appLayoutMap[AppLayout.profile];
  double? nextButtonBorderRadius;

  static const Map<PayoutBankField, String> _labels = {
    PayoutBankField.accountHolderName: payout_bank_holder,
    PayoutBankField.bankName: payout_bank_name,
    PayoutBankField.bankCode: payout_bank_code,
    PayoutBankField.branchCode: payout_bank_branch_code,
    PayoutBankField.accountNumber: payout_bank_account_number,
    PayoutBankField.ribKey: payout_bank_rib_key,
    PayoutBankField.iban: payout_bank_iban,
    PayoutBankField.bicSwift: payout_bank_bic,
    PayoutBankField.bankAddress: payout_bank_address,
  };

  @override
  void initState() {
    controller.clearPayoutBankForm();
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.checkNetwork(controller.loadPayoutBankCountries));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    nextButtonBorderRadius = profileLayout!.themeType == 3 ? 30 : profileLayout!.borderRadius;
    return CustomScaffold(
      loader: LottieLoaders.three_dots_loader,
      loaderSize: 120,
      controller: controller,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType),
      resizeToAvoidBottomInset: true,
      body: GetBuilder<PayoutPreferenceController>(builder: (_) => _showBodyContent()),
    );
  }

  Widget _showBodyContent() {
    final isEmpty = !controller.isPayoutBankCountriesLoading.value && controller.payoutBankCountries.isEmpty;
    return [
      CustomTitleText(
        text: payoutBankText(payout_bank_form_title),
        size: AppDimen.textSize_22,
        fontWeight: AppFont.semiBold,
      ).toPad(horizontal: AppDimen.startMargin, bottom: 12),
      if (controller.isPayoutBankCountriesLoading.value)
        const Center(child: CircularProgressIndicator()).toPad(top: 40)
      else if (isEmpty)
        CustomText(text: payoutBankText(payout_bank_no_country), size: AppDimen.textSize_14)
            .toPad(horizontal: AppDimen.startMargin)
      else ...[
        _showFields().toScroll(padding: pad(w: AppDimen.startMargin)).toStretch(),
        _showSubmitButton(),
      ],
    ].toColumn();
  }

  bool _isRequired(PayoutBankField field, PayoutBankRulesInput rules) {
    if (field == PayoutBankField.iban && controller.isPayoutBankCemac) return true;
    switch (field) {
      case PayoutBankField.accountHolderName:
      case PayoutBankField.bankName:
        return true;
      case PayoutBankField.bankCode:
        return (rules.bankCodeLength ?? 0) > 0;
      case PayoutBankField.branchCode:
        return (rules.branchCodeLength ?? 0) > 0;
      case PayoutBankField.accountNumber:
        return (rules.accountNumberLength ?? 0) > 0;
      case PayoutBankField.ribKey:
        return (rules.ribKeyLength ?? 0) > 0;
      case PayoutBankField.iban:
        return rules.ibanRequired;
      case PayoutBankField.bicSwift:
        return rules.bicRequired;
      default:
        return false;
    }
  }

  int? _maxLength(PayoutBankField field, PayoutBankRulesInput rules) {
    int? exact(int? length) => (length ?? 0) > 0 ? length : null;
    return switch (field) {
      PayoutBankField.bankCode => exact(rules.bankCodeLength) ?? 10,
      PayoutBankField.branchCode => exact(rules.branchCodeLength) ?? 10,
      PayoutBankField.accountNumber => exact(rules.accountNumberLength) ?? 34,
      PayoutBankField.ribKey => exact(rules.ribKeyLength) ?? 2,
      PayoutBankField.iban => 42,
      PayoutBankField.bicSwift => 11,
      _ => 255,
    };
  }

  List<Widget> _showFields() {
    final rules = controller.payoutBankRules;
    final country = controller.selectedPayoutBankCountry;
    final children = <Widget>[
      _pickerField(
        title: payoutBankText(payout_bank_country),
        value: country?.countryName ?? country?.countryCode ?? '',
        error: controller.payoutBankErrorText(PayoutBankField.countryCode),
        onTap: controller.payoutBankCountries.length > 1 ? _showCountrySheet : null,
      ),
      // The currency is the one the API gives for the country (not editable).
      _pickerField(
        title: payoutBankText(payout_bank_currency),
        value: controller.payoutBankCurrency ?? '',
        error: controller.payoutBankErrorText(PayoutBankField.currency),
      ),
      if (controller.isPayoutBankCemac) _entryModeToggle(),
    ];
    for (final field in controller.payoutBankVisibleFields) {
      final required = _isRequired(field, rules);
      final label = payoutBankText(_labels[field]!);
      final isText = field == PayoutBankField.accountHolderName ||
          field == PayoutBankField.bankName ||
          field == PayoutBankField.bankAddress;
      children.add(_textField(
        controller: controller.payoutBankControllers[field]!,
        title: required ? label : '$label (${payoutBankText(payout_bank_optional)})',
        maxLength: _maxLength(field, rules),
        keyboardType: field == PayoutBankField.ribKey ? TextInputType.number : TextInputType.text,
        capitalization: isText ? TextCapitalization.words : TextCapitalization.characters,
        error: controller.payoutBankErrorText(field),
      ));
    }
    final serverError = controller.payoutBankServerError;
    if (serverError != null && serverError.isNotEmpty) {
      children.add(CustomText(text: serverError, size: AppDimen.textSize_14, color: appColors.errorRed).toPad(bottom: 16));
    }
    return children;
  }

  /// CEMAC: "I have my IBAN" / "I have my bank details (RIB)".
  Widget _entryModeToggle() {
    Widget option(PayoutBankEntryMode mode, String label) {
      final selected = controller.payoutBankEntryMode == mode;
      return Expanded(child: toOnTap(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
          controller.selectPayoutBankEntryMode(mode);
        },
        child: Container(
          alignment: Alignment.center,
          padding: pad(w: 8, h: 12),
          decoration: BoxDecoration(
            color: selected ? appColors.secondaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(nextButtonBorderRadius ?? AppDimen.appBorderRadius),
          ),
          child: CustomText(
            text: label,
            size: AppDimen.textSize_14,
            fontWeight: selected ? AppFont.semiBold : AppFont.regular,
            color: selected ? AppColors.staticwhite : appColors.customTextColor,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ),
      ));
    }

    return Container(
      padding: pad(a: 4),
      decoration: BoxDecoration(
        border: Border.all(color: appColors.customBorderColor, width: 0.6),
        borderRadius: BorderRadius.circular(nextButtonBorderRadius ?? AppDimen.appBorderRadius),
      ),
      child: [
        option(PayoutBankEntryMode.iban, payoutBankText(payout_bank_mode_iban)),
        4.toWidth(),
        option(PayoutBankEntryMode.rib, payoutBankText(payout_bank_mode_rib)),
      ].toRow(),
    ).toPad(bottom: 16);
  }

  Widget _errorText(String? error) => error == null
      ? const SizedBox.shrink()
      : CustomText(text: error, size: AppDimen.textSize_12, color: appColors.errorRed).toPad(top: 4);

  Widget _textField({
    required TextEditingController controller,
    required String title,
    required int? maxLength,
    required TextInputType keyboardType,
    required TextCapitalization capitalization,
    String? error,
  }) {
    return [
      CustomPrefixTextField(
        title: title,
        controller: controller,
        focusNode: CustomFocusNode(),
        textSize: AppDimen.textSize_14,
        keyboardType: keyboardType,
        hintText: title,
        maxLines: 1,
        characterlength: maxLength,
        textCapitalization: capitalization,
        textInputAction: TextInputAction.next,
      ),
      _errorText(error),
    ].toColumn(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start).toPad(bottom: 16);
  }

  Widget _pickerField({required String title, required String value, String? error, GestureTapCallback? onTap}) {
    return [
      CustomPrefixTextField(
        title: title,
        controller: TextEditingController(text: value),
        onTap: onTap,
        enabled: false,
        suffixIcon: onTap == null ? null : Assets.drawableFilterCalendarArrow,
        suffixIconQuarterTurns: onTap == null ? null : 3,
        textSize: AppDimen.textSize_14,
        hintText: title,
        maxLines: 1,
      ),
      _errorText(error),
    ].toColumn(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start).toPad(bottom: 16);
  }

  void _showCountrySheet() {
    FocusManager.instance.primaryFocus?.unfocus();
    GetXBottomSheet(
      bottomSheetWidget: getDraggableSheetWidget(
        controller: controller,
        listItems: controller.payoutBankCountries
            .map((item) => StepItemModel(
                  itemName: item.countryName ?? item.countryCode ?? '',
                  itemValue: item.countryCode ?? '',
                ))
            .toList(growable: false),
        borderRadius: profileLayout?.borderRadius,
        themeType: profileLayout?.themeType,
        selectedValue: controller.payoutBankCountryCode ?? '',
        isShowCircleTick: true,
        title: payoutBankText(payout_bank_country),
        onItemSelected: (value) {
          if (value is StepItemModel) controller.selectPayoutBankCountry(value.itemValue);
        },
      ),
    );
  }

  Widget _showSubmitButton() {
    return CustomBottomItemShadowContainer(
      borderRadiusGeometry: BorderRadius.vertical(top: Radius.circular(nextButtonBorderRadius!)),
      padding: pad(top: 20, w: AppDimen.startMargin, bottom: 20),
      body: Obx(() => controller.isPayoutBankSubmitting.value
          ? const SizedBox(height: 48, child: Center(child: CircularProgressIndicator()))
          : PrimaryButton(
              buttonText: btn_label_finish.tr,
              onTap: () => controller.checkNetwork(controller.submitPayoutBank),
            )),
    );
  }
}
