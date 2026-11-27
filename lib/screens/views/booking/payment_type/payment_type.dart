import 'package:gozy/graphql/__generated__/schema.schema.gql.dart';
import 'package:gozy/widgets/booking/booking_option_price_lines.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_view.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/generated/assets.dart';
import 'package:gozy/graphql/Payout/__generated__/payout.data.gql.dart';
import 'package:gozy/graphql/booking/getBillingCalculation/__generated__/get_billing_calculation.data.gql.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/resources/app_lang.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/booking/booking_navigator.dart';
import 'package:gozy/screens/views/booking/payment_type/payment_type_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/utils/mobile_payment_gateway.dart';
import 'package:gozy/widgets/bottom_sheet/bottom_sheet_refresh_controller.dart';
import 'package:gozy/widgets/cancellation_policy_view.dart';
import 'package:gozy/widgets/common/custom_bottomsheet/custom_bottomsheet.dart';
import 'package:gozy/widgets/common/custom_bottomsheet/custom_getx_bottomsheet.dart';
import 'package:gozy/widgets/common/custom_button/bottom_shadow_button.dart';
import 'package:gozy/widgets/common/custom_container/custom_border_container.dart';
import 'package:gozy/widgets/common/custom_painter/custom_tooltip_painter.dart';
import 'package:gozy/widgets/common/custom_text/custom_price_breakdown_text.dart';
import 'package:gozy/widgets/common/custom_text/custom_title_text.dart';
import 'package:gozy/widgets/common_extension_functions.dart';
import 'package:gozy/widgets/common/custom_button/custom_button.dart';
import 'package:gozy/widgets/common/custom_container/custom_container.dart';

import 'package:gozy/widgets/custom_stateful_widget.dart';
import 'package:gozy/widgets/custom_text.dart';
import 'package:gozy/widgets/custom_tool_tip.dart';
import 'package:gozy/widgets/payment_method_card.dart';
import 'package:gozy/widgets/owner/step_item_model.dart';
import 'package:gozy/widgets/rect_getter.dart';

import '../../../../resources/app_dimen.dart';
import '../../../../widgets/common/custom_bottomsheet/custom_draggable_bottomsheet.dart';

class PaymentTypePage extends CustomStatefulWidget {
  const PaymentTypePage({super.key});

  @override
  PaymentTypePageState createState() => PaymentTypePageState();
}

class PaymentTypePageState extends CustomStatefulWidgetState<PaymentTypePage>
    with TickerProviderStateMixin {
  PaymentTypeController controller = Get.find();

  bool? showBillingBorder;
  bool? showBillingColor;
  bool? isPaddedContent;
  double? billingBorderRadius;
  bool isBorderNeeded = true;
  bool isFromBooking = false;
  Color? paymentsContainerColor;
  Color? currencyContainerColor;
  bool? currencyContainerBorderNeeded;
  bool isButtonClicked = false;

  @override
  void initState() {
    if (Get.currentRoute == '/PaymentTypePage') {
      _intiThemeData();
      controller.selectedpaymentCurrency = null;
      controller.rxSelectedPaymentType.value = 0;
      if (Get.arguments != null) {
        if (Get.arguments.containsKey("")) {}
        if (Get.arguments.containsKey("isFrom") &&
            Get.arguments["isFrom"] == "servicePlan") {
          isPaymentFrom = Get.arguments["isFrom"];
          servicePlanList = Get.arguments["itemInfo"];
          controller.userType = Get.arguments["userType"];
          isFromBooking = false;
        } else {
          isFromBooking = true;
          isPaymentFrom = "";
          controller.itemInfo = Get.arguments['itemInfo'];
          controller.billingCalcuationData.value =
              Get.arguments['billingCalcuationData'];
          controller.message = Get.arguments['message'];
          controller.bookingOptions =
              (Get.arguments['options'] as List<GReservationOptionInput>?) ??
                  const [];
          controller.startTime = Get.arguments['startTime'];
          controller.endTime = Get.arguments['endTime'];
          controller.couponCode = Get.arguments['couponCode'] ?? "";
          controller.isPromoApplied = Get.arguments['isPromoApplied'] ?? false;
          controller.restorePendingPawaPay();
          controller.kycModel.value = null;
          controller.kycServerMessage.value = null;
          controller.loadKycBanner();
        }
      }
      controller.checkNetwork(controller.getpaymentTypes);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      appThemeChanged.value;
      _intiThemeData();
      return CustomScaffold(
        controller: controller,
        isShowAppBar: true,
        isShowBGOnLoader: false,
        loader: LottieLoaders.three_dots_loader,
        resizeToAvoidBottomInset: true,
        customAppBarFunction: controller.handleBack,
        backIconWidget: getBackIconWidget(
            themeType: overALLThemeType, onTap: controller.handleBack),
        body: ShowContentWidget(),
      );
    });
  }

  Widget ShowContentWidget() {
    return [
      // R5: permanent banner ("missing" / "being checked"), hidden once the KYC is validated.
      if (isFromBooking)
        Obx(() {
          final model = controller.kycModel.value;
          final message = controller.kycServerMessage.value;
          if (BookingKycBanner.kindOf(model,
                  serverRefused: (message ?? '').isNotEmpty) ==
              null) {
            return const SizedBox.shrink();
          }
          return BookingKycBanner(
            model: model,
            serverMessage: message,
            onGo: controller.openKycFromBanner,
          ).toPad(horizontal: AppDimen.startMargin, bottom: 8);
        }),
      GetBuilder(
          id: controller.rxSelectedPaymentType.id,
          init: controller,
          builder: (context) => _showTitleWidget()),
      18.toHeight(),
      GetBuilder(
          id: controller.rxSelectedPaymentType.id,
          init: controller,
          builder: (context) {
            final methods = _enabledMethods();
            if (controller.paymentlist == null) return const SizedBox.shrink();
            if (methods.isEmpty) {
              return CustomTitleText(text: paymentUnavailableMessage);
            }
            if (controller.paymentStep == 0) {
              return _paymentMethodsList(methods)
                  .toPad(horizontal: AppDimen.startMargin, bottom: 20)
                  .toScroll();
            }
            if (controller.hasPawaPayPending) {
              return _pawaPayPendingView()
                  .toPad(horizontal: AppDimen.startMargin, bottom: 20)
                  .toScroll();
            }
            return [
              _selectedMethodSection(methods)
                  .toPad(horizontal: AppDimen.startMargin),
              20.toHeight(),
              if (isPaymentFrom == "servicePlan") ...[
                filterDivider.toPad(
                    horizontal: !isBorderNeeded ? 0 : AppDimen.startMargin),
                [
                  CustomText(
                    text: label_doesnt_auto_renew_content.tr,
                    size: AppDimen.textSize_18,
                    fontWeight: AppFont.semiBold,
                  ),
                  5.toHeight(),
                  CustomText(
                    text: label_service_plan_description.tr,
                    size: AppDimen.textSize_14,
                    fontWeight: AppFont.regular,
                  ),
                ].toColumn().toPad(horizontal: AppDimen.startMargin, top: 10),
              ] else ...[
                !isBorderNeeded
                    ? filterDivider.toPad(
                        horizontal: !isBorderNeeded ? 0 : AppDimen.startMargin)
                    : 0.toHeight(),
                if (overALLThemeType == 1 ||
                    overALLThemeType == 2 ||
                    overALLThemeType == 3) ...[
                  filterDivider.toPad(horizontal: AppDimen.startMargin),
                ],
                18.toHeight(),
                _showReservationCharges()
                    .toPad(horizontal: AppDimen.startMargin),
                5.toHeight(),
                filterDivider.toPad(
                    horizontal: !isBorderNeeded ? 0 : AppDimen.startMargin),
                20.toHeight(),
                _buildCancellationPolicyInfo()
                    .toPad(horizontal: AppDimen.startMargin),
                20.toHeight(),
              ]
            ].toColumn().toScroll();
          }).toStretch(),
      GetBuilder<PaymentTypeController>(
        init: controller,
        builder: (_) => controller.paymentStep == 0 ||
                controller.paymentlist == null ||
                controller.hasPawaPayPending
            ? const SizedBox.shrink()
            : _showBottomAddPaymentWidget(),
      )
    ].toColumn(mainAxisSize: MainAxisSize.min);
  }

  Widget _showReservationCharges() {
    GgetBillingCalculationData_getBillingCalculation_result? billingdata =
        controller.billingCalcuationData.value?.getBillingCalculation?.result;
    double fontsize = (maxwidthamountWidget /
        ((billingdata?.priceForDays
                .toNumberFormat(symbol: controller.getCurrencySymbol()))
            .toString()
            .length) *
        1.7);
    fontsize =
        fontsize > AppDimen.textSize_16 ? AppDimen.textSize_16 : fontsize;
    return [
      CustomTitleText(
        text: label_reservation_charges.tr,
        size: AppDimen.textSize_16,
      ),
      10.toHeight(),
      _priceDetailWidget(receiptItem: billingdata),
    ].toColumn();
  }

  double get _fieldRadius =>
      (overALLAppLayoutModel?.borderRadius ?? 12).toDouble();

  List<GgetPaymentMethodsData_getPaymentMethods_results> _enabledMethods() {
    final methods = (controller.paymentlist ?? [])
        .where((item) =>
            item != null &&
            isVisibleMobilePaymentMethod(
                id: item.id,
                paymentType: item.paymentType,
                enabled: item.isEnable))
        .cast<GgetPaymentMethodsData_getPaymentMethods_results>()
        .toList();
    int rank(GgetPaymentMethodsData_getPaymentMethods_results method) =>
        switch (method.id) { 3 => 0, 1 => 1, 4 => 2, _ => 3 };
    methods.sort((a, b) => rank(a).compareTo(rank(b)));
    return methods;
  }

  Widget _methodCard(GgetPaymentMethodsData_getPaymentMethods_results method,
      {required bool isSelected, required VoidCallback onTap}) {
    return PaymentMethodCard(
      title: method.id == 4
          ? ebilling_card.tr
          : method.id == 3
              ? ebilling_mobile_money.tr
              : method.paymentType == 2
                  ? (method.paymentName ?? label_card_card_by_stripe.tr)
                  : (method.paymentName ?? method.name ?? ''),
      subtitle: method.paymentSubtitle,
      fallbackIcon: _paymentIcon(method.id, method.paymentType),
      imageUrl: method.imageUrl,
      borderRadius: _fieldRadius,
      isSelected: isSelected,
      onTap: onTap,
    );
  }

  /// Step 0: one payment method per row; tapping one opens its details step.
  Widget _paymentMethodsList(
      List<GgetPaymentMethodsData_getPaymentMethods_results> methods) {
    return [
      for (final method in methods) ...[
        _methodCard(method,
            isSelected: method.id == controller.rxSelectedPaymentType.value,
            onTap: () => controller.openPaymentDetails(method.id ?? 1)),
        12.toHeight(),
      ],
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.stretch);
  }

  /// Step 1: the chosen method (with a way back) and its form.
  Widget _selectedMethodSection(
      List<GgetPaymentMethodsData_getPaymentMethods_results> methods) {
    final selected = methods.firstWhereOrNull(
        (item) => item.id == controller.rxSelectedPaymentType.value);
    if (selected == null) return const SizedBox.shrink();
    final panel = _selectedMethodPanel(selected);
    return [
      _methodCard(selected,
          isSelected: true, onTap: controller.backToPaymentMethods),
      Align(
        alignment: AlignmentDirectional.centerEnd,
        child: TextButton(
          onPressed: controller.backToPaymentMethods,
          child: Text(label_change_payment_method.tr,
              style: TextStyle(
                  color: appColors.secondaryColor,
                  fontFamily: AppFont.font,
                  fontWeight: AppFont.semiBold)),
        ),
      ),
      if (panel != null) panel,
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.stretch);
  }

  Widget? _selectedMethodPanel(
      GgetPaymentMethodsData_getPaymentMethods_results method) {
    final content = switch (mobilePaymentGatewayForMethod(
        id: method.id, paymentType: method.paymentType)) {
      MobilePaymentGateway.paypal => _paypalCurrencyField(),
      MobilePaymentGateway.pawaPay => _pawaPayFields(),
      MobilePaymentGateway.ebillingCard => null,
      _ => null,
    };
    if (content == null) return null;
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: appColors.white,
        borderRadius: BorderRadius.circular(_fieldRadius),
        border: Border.all(color: appColors.customBorderColor),
      ),
      child: content,
    );
  }

  Widget _paypalCurrencyField() {
    return [
      CustomText(
        text: label_choose_currency.tr,
        size: AppDimen.textSize_14,
        fontWeight: AppFont.semiBold,
      ),
      10.toHeight(),
      if (controller.isCurrenciesLoading)
        SizedBox(
          height: 44,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                  strokeWidth: 2.5, color: appColors.secondaryColor),
            ),
          ),
        )
      else
        CancelButton(
            borderColor: overALLThemeType == 2 ? Colors.transparent : null,
            isExpand: false,
            buttonText: controller.selectedpaymentCurrency ??
                appPreference.preferredCurrency,
            borderRadius: overALLThemeType == 4 ? 19 : _fieldRadius,
            fillcolor: currencyContainerColor,
            horizontalPadding: 10,
            textColor: appColors.black,
            textSize: AppDimen.textSize_14,
            symbol: controller.selectedpaymentCurrency != null
                ? controller.selectedpaymentCurrency!.split(' ')[0]
                : appPreference.preferredCurrency!.split(' ')[0],
            height: 44,
            dotWidget: Assets.drawableFilterCalendarArrow
                .toSVG(quarterTurns: 3, colour: appColors.black, size: 12)
                .toPad(top: 0, start: 10),
            color: (currencyContainerBorderNeeded ?? true)
                ? appColors.myTripsDividerColor
                : null,
            onTap: () {
              if (controller.listOfCurrencies?.isEmpty ?? true) {
                controller.ensureCurrenciesLoaded();
                return;
              }
              GetXBottomSheet(
                bottomSheetWidget: getDraggableSheetWidget(
                    controller: controller,
                    listItems: (controller.listOfCurrencies ?? [])
                        .map((e) => StepItemModel(itemName: e, itemValue: e))
                        .toList(),
                    borderRadius: overALLAppLayoutModel?.borderRadius,
                    themeType: overALLThemeType,
                    selectedValue: controller.selectedpaymentCurrency ??
                        appPreference.preferredCurrency,
                    isShowCircleTick: true,
                    title: label_choose_currency.tr,
                    isMaterialLocalization: true,
                    fontFamily: 'Roboto',
                    onItemSelected: (value) {
                      controller.selectedpaymentCurrency = value.itemValue;
                      controller.change(
                          rxVariable: controller.rxSelectedPaymentType,
                          value: controller.rxSelectedPaymentType.value);
                    }),
              );
            }),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  String _paymentIcon(int? id, int? paymentType) {
    switch (mobilePaymentGatewayForMethod(id: id, paymentType: paymentType)) {
      case MobilePaymentGateway.paypal:
        return Assets.drawablePaypal;
      case MobilePaymentGateway.stripe:
        return Assets.drawableStripe;
      case MobilePaymentGateway.pawaPay:
        return 'res/drawable/pawapay.svg';
      case MobilePaymentGateway.ebillingCard:
        return Assets.payWithCardIconsCard;
      case MobilePaymentGateway.ebillingMoov:
        return 'res/drawable/pawapay.svg';
      case null:
        return '';
    }
  }

  /// Full-width step shown once PawaPay accepted the deposit: the guest must
  /// approve the USSD prompt on their phone while the status is polled.
  Widget _pawaPayPendingView() {
    final provider = controller.pawaPayProviderName;
    final phone = controller.pawaPayFullPhone;
    final polling = controller.isPawaPayPolling || controller.isEbillingPolling;
    final manualCheck = controller.canManuallyCheckEbilling ||
        controller.canManuallyCheckPawaPay;
    return [
      30.toHeight(),
      Icon(polling ? Icons.phonelink_ring_rounded : Icons.hourglass_top_rounded,
          size: 64, color: appColors.secondaryColor),
      20.toHeight(),
      CustomText(
        text: polling
            ? pawapay_ussd_confirmation_title.tr
            : pawapay_payment_pending_title.tr,
        size: AppDimen.textSize_18,
        fontWeight: AppFont.semiBold,
        textAlign: TextAlign.center,
      ),
      12.toHeight(),
      CustomText(
        text: controller.isPawaPayPolling
            ? pawapay_ussd_confirmation_message.tr
            : pawapay_payment_pending.tr,
        size: AppDimen.textSize_14,
        textAlign: TextAlign.center,
      ),
      if (phone.isNotEmpty) ...[
        12.toHeight(),
        CustomText(
          text: [if (provider.isNotEmpty) provider, '+$phone'].join(' · '),
          size: AppDimen.textSize_16,
          fontWeight: AppFont.semiBold,
          textAlign: TextAlign.center,
        ),
      ],
      if (polling) ...[
        24.toHeight(),
        SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(
              strokeWidth: 3, color: appColors.secondaryColor),
        ),
        12.toHeight(),
        CustomText(
          text: pawapay_checking_payment.tr,
          size: AppDimen.textSize_14,
          textAlign: TextAlign.center,
        ),
      ],
      if (manualCheck) ...[
        20.toHeight(),
        TextButton.icon(
          onPressed: controller.isPawaPayManualCheckLoading
              ? null
              : controller.ebillingPendingMessage != null
                  ? controller.resumeEbillingPayment
                  : controller.resumePawaPayPayment,
          icon: controller.isPawaPayManualCheckLoading
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: appColors.secondaryColor,
                  ),
                )
              : const Icon(Icons.refresh),
          label: Text(pawapay_check_status.tr),
        ),
      ],
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.center);
  }

  Widget _pawaPayFields() {
    final countries = controller.pawaPayCountries
        .whereType<GgetPawaPayOptionsData_getPawaPayOptions_countries>()
        .toList();
    final selectedCountry = countries
        .firstWhereOrNull((item) => item.country == controller.pawaPayCountry);
    final currencies = selectedCountry?.currencies
            ?.whereType<
                GgetPawaPayOptionsData_getPawaPayOptions_countries_currencies>()
            .toList() ??
        [];
    final selectedCurrency = currencies.firstWhereOrNull(
        (item) => item.currency == controller.pawaPayCurrency);
    final providers = selectedCurrency?.providers
            ?.whereType<
                GgetPawaPayOptionsData_getPawaPayOptions_countries_currencies_providers>()
            .where((item) => !isUnavailableGabonMoov(
                country: selectedCountry?.country,
                provider: item.provider,
                displayName: item.displayName))
            .toList() ??
        [];
    final fieldStyle = TextStyle(
        color: appColors.textColor,
        fontFamily: AppFont.font,
        fontSize: AppDimen.textSize_16);
    final isUpdating = controller.isPawaPayFieldsLoading;
    final loaderIcon = SizedBox(
      width: 18,
      height: 18,
      child: CircularProgressIndicator(
          strokeWidth: 2, color: appColors.secondaryColor),
    );
    Widget dropdown({
      required String label,
      required String? value,
      required List<DropdownMenuItem<String>> items,
      required ValueChanged<String?> onChanged,
      bool showLoader = false,
    }) =>
        DropdownButtonFormField<String>(
          key: ValueKey('$label-$value-${items.length}'),
          value: items.any((item) => item.value == value) ? value : null,
          isExpanded: true,
          style: fieldStyle,
          borderRadius: BorderRadius.circular(_fieldRadius),
          icon: showLoader
              ? loaderIcon
              : Icon(Icons.keyboard_arrow_down_rounded,
                  color: appColors.placeholderColor),
          decoration: _fieldDecoration(label),
          items: items,
          onChanged: isUpdating ? null : onChanged,
        );
    final prefix = controller.pawaPayPrefix;
    return [
      dropdown(
        label: pawapay_country.tr,
        value: controller.pawaPayCountry,
        items: countries
            .map((item) => DropdownMenuItem(
                value: item.country,
                child: Text(item.displayName ?? item.country ?? '')))
            .toList(),
        onChanged: controller.selectPawaPayCountry,
        showLoader: isUpdating,
      ),
      14.toHeight(),
      dropdown(
        label: pawapay_currency.tr,
        value: controller.pawaPayCurrency,
        items: currencies
            .map((item) => DropdownMenuItem(
                value: item.currency, child: Text(item.currency ?? '')))
            .toList(),
        onChanged: controller.selectPawaPayCurrency,
        showLoader: isUpdating,
      ),
      14.toHeight(),
      dropdown(
        label: pawapay_provider.tr,
        value: controller.pawaPayProvider,
        items: providers
            .map((item) => DropdownMenuItem(
                value: item.provider,
                child: Text(item.displayName ?? item.provider ?? '')))
            .toList(),
        onChanged: (value) {
          controller.pawaPayProvider = value;
          controller.update();
        },
        showLoader: isUpdating,
      ),
      14.toHeight(),
      TextField(
        controller: controller.pawaPayPhoneController,
        keyboardType: TextInputType.phone,
        enabled: !isUpdating,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: fieldStyle,
        cursorColor: appColors.secondaryColor,
        decoration: _fieldDecoration(pawapay_phone_number.tr).copyWith(
          prefixIconConstraints:
              const BoxConstraints(minWidth: 0, minHeight: 0),
          prefixIcon: prefix.isEmpty
              ? null
              : Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                  child: Text('+$prefix',
                      style: fieldStyle.copyWith(
                          fontWeight: AppFont.semiBold,
                          color: appColors.placeholderColor)),
                ),
        ),
      ),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.stretch);
  }

  InputDecoration _fieldDecoration(String label) {
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(_fieldRadius),
          borderSide: BorderSide(color: color, width: width),
        );
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
          color: appColors.placeholderColor,
          fontFamily: AppFont.font,
          fontSize: AppDimen.textSize_14),
      floatingLabelStyle: TextStyle(
          color: appColors.secondaryColor,
          fontFamily: AppFont.font,
          fontWeight: AppFont.semiBold),
      filled: true,
      fillColor: appColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border(appColors.customBorderColor, 1),
      enabledBorder: border(appColors.customBorderColor, 1),
      focusedBorder: border(appColors.secondaryColor, 1.5),
    );
  }

  Widget _priceDetailWidget(
      {GgetBillingCalculationData_getBillingCalculation_result? receiptItem}) {
    return [
      10.toHeight(),
      (showBillingBorder ?? false)
          ? CustomBorderContainer(
              padding: pad(a: ((showBillingColor ?? false)) ? 12 : 0),
              borderColor: overALLThemeType == 3
                  ? Colors.transparent
                  : appColors.myTripsDividerColor,
              color: (showBillingColor ?? false)
                  ? appColors.viewMessageReceiverBGColor
                  : null,
              borderRadius: billingBorderRadius,
              body: priceBreakDownWidget(receiptItem: receiptItem),
            )
          : CustomContainer(
              color: (showBillingColor ?? false)
                  ? appColors.viewMessageReceiverBGColor
                  : null,
              body: priceBreakDownWidget(receiptItem: receiptItem),
            ),
      if (overALLThemeType != 2) 20.toHeight(),
    ].toColumn();
  }

  Widget priceBreakDownWidget(
      {GgetBillingCalculationData_getBillingCalculation_result? receiptItem}) {
    final double days = (receiptItem?.days ?? 0).toDouble();
    final double basePrice = receiptItem?.basePrice ?? 0.0;
    final double priceForDays = receiptItem?.priceForDays ?? 0.0;
    final double totalForDays =
        priceForDays > 0 ? priceForDays : (basePrice * days);
    final double perDayPrice = days > 0 ? (totalForDays / days) : basePrice;

    double fontsize = (maxwidthamountWidget /
        ((double.parse(receiptItem!.total.toString())
                .toNumberFormat(symbol: controller.getCurrencySymbol()))
            .toString()
            .length) *
        1.7);
    fontsize = fontsize > AppDimen.textSize_16
        ? AppDimen.textSize_16
        : AppDimen.textSize_16;

    return [
      CustomPriceBreakdownText(
              label:
                  '${perDayPrice.currencyConverted(convertedCurrency: receiptItem.currency ?? defaultCurrency).toNumberFormat(symbol: controller.getCurrencySymbol())} X ${receiptItem.days} ${label_day.trPlural(dayPlural.tr, receiptItem.days)}',
              amount: totalForDays.currencyConverted(
                  convertedCurrency: receiptItem.currency ?? defaultCurrency),
              amountFontSize: fontsize,
              isToolTipFirst: true,
              tooltipWidget: (receiptItem.isSpecialPriceAssigned ?? false)
                  ? _getToolTipWidget(
                      content: label_spl_price_tooltip_content.tr,
                      colors: appColors.secondaryColor,
                      globalKey: RectGetter.createGlobalKey())
                  : const SizedBox.shrink())
          .toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0),
      ((receiptItem.discount ?? 0.0) > 0.0 &&
              (receiptItem.discountLabel ?? '').trim().isNotEmpty)
          ? CustomPriceBreakdownText(
              isDiscount: true,
              isSelectedSymbolNotNeeded: true,
              label: receiptItem.discountLabel!,
              amount:
                  '${receiptItem.discount?.currencyConverted(convertedCurrency: receiptItem.currency ?? defaultCurrency)}',
              amountFontSize: fontsize,
            ).toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0)
          : const SizedBox.shrink(),
      controller.isPromoApplied
          ? CustomPriceBreakdownText(
              isDiscount: true,
              isSelectedSymbolNotNeeded: true,
              label: controller.couponCode ?? "",
              tooltipWidget: _getToolTipWidget(
                  content: receiptItem.promoCodeDescription ?? "",
                  colors: appColors.secondaryColor,
                  globalKey: RectGetter.createGlobalKey()),
              isToolTipFirst: true,
              amount:
                  '${receiptItem.promoDiscount?.currencyConverted(convertedCurrency: receiptItem.currency ?? defaultCurrency)}',
              amountFontSize: fontsize,
            ).toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0)
          : const SizedBox.shrink(),
      ...buildBookingOptionPriceLines(receiptItem,
          fontSize: fontsize,
          horizontalPadding: (isPaddedContent ?? false) ? 10 : 0),
      CustomPriceBreakdownText(
              label: label_service_fee.tr,
              amount:
                  '${(receiptItem.guestServiceFee)?.currencyConverted(convertedCurrency: receiptItem.currency ?? defaultCurrency)}',
              amountFontSize: fontsize,
              isHostServiceFee: appPreference.isOwner!)
          .toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0),
      CustomPriceBreakdownText(
        label: label_security_deposit.tr,
        amount:
            '${receiptItem.securityDeposit?.currencyConverted(convertedCurrency: receiptItem.currency ?? defaultCurrency)}',
        amountFontSize: fontsize,
      ).toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0),
      filterDivider,
      CustomPriceBreakdownText(
        label: label_total.tr.toUpperLowerCase(),
        amount: (receiptItem.total ?? 0.0).currencyConverted(
            convertedCurrency: receiptItem.currency ?? defaultCurrency),
        isTotal: true,
        amountFontSize: fontsize,
      ).toPad(horizontal: (isPaddedContent ?? false) ? 10 : 0),
    ].toColumn();
  }

  Widget _buildCancellationPolicyInfo() {
    dynamic cancellation = controller.itemInfo?.listingData?.cancellation;
    return [
      CustomTitleText(
        text: label_cancellation_policy.tr,
        size: AppDimen.textSize_16,
      ),
      Spacer(),
      CustomText(
        text: cancellation.policyName,
        color: appColors.secondaryColor,
        size: AppDimen.textSize_16,
        fontWeight: FontWeight.w400,
        onTap: () {
          showCustomBottomSheet(
            backButtonWidget: getBackIconWidget(
              backIcon: overALLAppLayoutModel!.backIcon,
            ),
            contentWidget: GetBuilder<BottomSheetController>(
                builder: (newController) => CancellationPolicyView(
                    cancellation: cancellation, controller: controller)),
            title: label_cancellation_policy.tr,
          );
        },
      ),
      Assets.drawableRightArrow
          .toSVG(
              colour: appColors.secondaryColor,
              size: 10,
              onTap: () {
                showCustomBottomSheet(
                  backButtonWidget: getBackIconWidget(
                    backIcon: overALLAppLayoutModel!.backIcon,
                  ),
                  contentWidget: GetBuilder<BottomSheetController>(
                      builder: (newController) => CancellationPolicyView(
                          cancellation: cancellation, controller: controller)),
                  title: label_cancellation_policy.tr,
                );
              })
          .toPad(start: 5)
    ].toRow();
  }

  Widget _showBottomAddPaymentWidget() {
    return BottomShadowButton(
        buttonPadding: pad(a: 20),
        borderRadiusGeometry: BorderRadiusDirectional.only(
            topStart: Radius.circular(20), topEnd: Radius.circular(20)),
        buttonText: btn_label_proceed_to_pay.tr,
        onTap: () {
          debugPrint(
              "isButtonClicked: ${isButtonClicked} -- ${controller.isLoading.value}");
          if (controller.paymentlist?.isEmpty ?? true) {
            controller.showSnackBar(paymentUnavailableMessage);
            return;
          }
          if (isButtonClicked || controller.isLoading.value) return;
          isButtonClicked = true;
          Future.delayed(Duration(seconds: 2))
              .then((value) => isButtonClicked = false);

          for (GgetPaymentMethodsData_getPaymentMethods_results? payment
              in controller.paymentlist!) {
            final gateway = mobilePaymentGatewayForMethod(
                id: payment?.id, paymentType: payment?.paymentType);
            if (gateway == MobilePaymentGateway.paypal) {
              if (controller.rxSelectedPaymentType.value == payment?.id &&
                  (controller.selectedpaymentCurrency == null ||
                      !const ['EUR', 'USD']
                          .contains(controller.selectedPaymentCurrencyCode))) {
                controller.showSnackBar(
                  error_msg_currency_selection.tr,
                );
                break;
              } else if (controller.rxSelectedPaymentType.value ==
                  payment?.id) {
                if (isPaymentFrom == "servicePlan") {
                  controller.isLoading.value = true;
                  controller.checkNetwork(() {
                    controller.createPurchasePlan().then((value) {
                      isButtonClicked = false;
                      controller.isLoading.value = false;
                      if (value.createPurchaseServicePlan?.status == 200) {
                        controller.bookingnavigator.navigateScreen(
                            BookingScreen.PayFromWeb, Get.arguments);
                      } else {
                        controller.showSnackBar(
                            value.createPurchaseServicePlan?.errorMessage);
                      }
                    });
                  });
                } else {
                  controller.isLoading.value = true;
                  controller.checkNetwork(createReservation);
                }
                break;
              }
            } else if (gateway == MobilePaymentGateway.stripe) {
              if (controller.rxSelectedPaymentType.value == payment?.id) {
                if (!isFromBooking) {
                  servicePlanList = Get.arguments["itemInfo"];
                }
                controller.checkNetwork(controller.startCardPaymentSheet);
                break;
              }
            } else if (gateway == MobilePaymentGateway.pawaPay &&
                controller.rxSelectedPaymentType.value == payment?.id &&
                isFromBooking) {
              if (controller.pawaPayProvider == ebillingMoovProvider) {
                controller.payWithEbillingMoov();
              } else {
                controller.payWithPawaPay();
              }
              break;
            } else if (gateway == MobilePaymentGateway.ebillingCard &&
                controller.rxSelectedPaymentType.value == payment?.id &&
                isFromBooking) {
              controller.createEbillingCardPage();
              break;
            } else if (controller.rxSelectedPaymentType.value == payment?.id) {
              controller.showSnackBar(paymentUnavailableMessage);
              break;
            }
          }
        });
  }

  Widget _showTitleWidget() {
    final isChoosing = controller.paymentStep == 0;
    return [
      CustomTitleText(
        text: isPaymentFrom == "servicePlan"
            ? label_payment.tr
            : '4. ${label_payment.tr}',
        size: AppDimen.textSize_22,
        fontWeight: AppFont.semiBold,
      ),
      if (isChoosing) ...[
        12.toHeight(),
        CustomText(
          text: label_choose_your_preferable_payment_method.tr,
          size: AppDimen.textSize_16,
          fontWeight: AppFont.regular,
        ),
      ],
    ].toColumn().toPad(horizontal: AppDimen.startMargin);
  }

  void _intiThemeData() {
    currencyContainerBorderNeeded = false;
    switch (overALLThemeType) {
      case 1:
        showBillingBorder = true;
        showBillingColor = false;
        billingBorderRadius = 6;
        isPaddedContent = true;
        paymentsContainerColor = appColors.myTripsBGColor;
        currencyContainerBorderNeeded = true;
        break;
      case 2:
        showBillingBorder = false;
        showBillingColor = false;
        currencyContainerColor = appColors.myTripsBGColor;
        billingBorderRadius = 0;
        break;
      case 3:
        showBillingBorder = true;
        showBillingColor = true;
        billingBorderRadius = 18;
        paymentsContainerColor = appColors.viewMessageReceiverBGColor;
        break;
      default:
        showBillingBorder = true;
        showBillingColor = false;
        billingBorderRadius = 12;
        isPaddedContent = true;
        isBorderNeeded = false;
        currencyContainerBorderNeeded = true;
        break;
    }
  }

  void createReservation() {
    controller.isLoading.value = true;
    controller.createReservation().then((value) {
      isButtonClicked = false;
      controller.isLoading.value = false;
      if (value.createReservation?.status == 200) {
        controller.bookingnavigator
            .navigateScreen(BookingScreen.PayFromWeb, Get.arguments);
      } else {
        controller.showSnackBar(value.createReservation?.errorMessage);
      }
    });
  }

  dynamic _getToolTipWidget(
      {required String content, globalKey, required Color colors}) {
    debugPrint("_getToolTipWidget: $content");
    CustomTooltipPainter customShapePointer = CustomTooltipPainter(
        isItemSelected: true,
        borderRadius: 6,
        fontSize: AppDimen.textSize_14,
        isDisableStroke: true,
        contentBGColor: appColors.black,
        padding: overALLThemeType == 3
            ? EdgeInsets.only(left: 18, right: 18, bottom: 7, top: 5)
            : null,
        textColor: appColors.white,
        content: content);
    return getToolTipWidget(
      startMargin: 0,
      customShapePointer: customShapePointer,
      controller: controller,
      globalKey: globalKey,
      pagetype: 'profile',
      overlayWidget: Assets.drawableInfoToolTip
          .toSVG(size: 13, fit: BoxFit.scaleDown, colour: colors),
    ).toPad(end: 4);
  }
}
