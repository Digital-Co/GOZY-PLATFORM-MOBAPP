import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/home_item_detail/home_item_detail.dart';
import 'package:gozy/screens/views/home_item_detail/home_item_detail_controller.dart';
import 'package:gozy/screens/views/owner/owner_catalog/owner_catalog_controller.dart';
import 'package:gozy/utils/owner_catalog_texts.dart';
import 'package:gozy/widgets/common/custom_button/primary_button.dart';
import 'package:gozy/widgets/common/custom_network_image/custom_profile_network_image.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';
import 'package:gozy/widgets/custom_text.dart';
import 'package:gozy/widgets/explore_listing_item_widgets.dart';

/// Opens the catalog of [profileId] (deep link), or the logged-in owner's own catalog ([own]).
Future<dynamic>? openOwnerCatalog({int? profileId, bool own = false}) {
  if (!Get.isRegistered<OwnerCatalogController>()) {
    Get.lazyPut<OwnerCatalogController>(() => OwnerCatalogController(), fenix: true);
  }
  Get.find<OwnerCatalogController>().open(id: profileId, own: own);
  return Get.to(() => const OwnerCatalogPage(), routeName: '/OwnerCatalog', preventDuplicates: false);
}

class OwnerCatalogPage extends CustomStatefulWidget {
  const OwnerCatalogPage({super.key});

  @override
  OwnerCatalogPageState createState() => OwnerCatalogPageState();
}

class OwnerCatalogPageState extends CustomStatefulWidgetState<OwnerCatalogPage> {
  final OwnerCatalogController controller = Get.find();

  @override
  void initState() {
    isShowLoader = false;
    super.initState();
  }

  void _openListing(dynamic listing) {
    if (!Get.isRegistered<HomeItemDetailController>()) {
      Get.lazyPut<HomeItemDetailController>(() => HomeItemDetailController(), fenix: true);
    }
    Get.to(() => HomeItemDetailView(), arguments: [listing, 'catalog']);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      controller: controller,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType),
      title: catalogText('catalog_title'),
      isDisableLoader: true,
      body: Obx(() {
        if (controller.isFetching.value && controller.listings.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.notFound.value) {
          return _message(catalogText('catalog_not_found'), withRetry: true);
        }
        return RefreshIndicator(
          onRefresh: () async => controller.load(),
          child: ListView(
            padding: EdgeInsets.fromLTRB(
                AppDimen.startMargin, 16, AppDimen.startMargin, 32 + MediaQuery.of(context).padding.bottom),
            children: [
              _header(),
              if (controller.isOwnCatalog) ...[
                const SizedBox(height: 16),
                PrimaryButton(
                  buttonText: catalogText('catalog_share'),
                  onTap: controller.share,
                ),
              ],
              const SizedBox(height: 24),
              if (controller.listings.isEmpty)
                _message(catalogText('catalog_empty'))
              else
                ...controller.listings.map((item) => getRecommandedItem(
                      listing_data: item,
                      itemWidth: deviceWidth - 2 * AppDimen.startMargin,
                      instantBookIcon: overALLAppLayoutModel?.instantBookIcon,
                      themeType: overALLThemeType,
                      borderRadius: overALLThemeType == 3 ? 30 : AppDimen.appBorderRadius,
                      itemHeight: 165,
                      type: 'catalog',
                      currencySymbol: controller.getCurrencySymbol(),
                      isshimmerview: false,
                      controller: controller,
                      onListDetailTap: _openListing,
                      listpriceHeight: AppDimen.textSize_22,
                    ).paddingOnly(bottom: AppDimen.startMargin)),
            ],
          ),
        );
      }),
    );
  }

  Widget _header() {
    final name = controller.ownerName.value ?? '';
    return Row(
      children: [
        CustomProfileNetworkImage(
          isRoundIcon: true,
          profileImageType: overALLAppLayoutModel?.profileIconType ?? '',
          imageUrl: controller.ownerPicture.value ?? '',
          all: 60,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: catalogText('catalog_owner_title', {'name': name}),
                size: AppDimen.textSize_18,
                fontWeight: AppFont.bold,
              ),
              const SizedBox(height: 4),
              CustomText(
                text: catalogText('catalog_vehicles_count', {'count': '${controller.listings.length}'}),
                size: AppDimen.textSize_14,
                fontWeight: AppFont.regular,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _message(String text, {bool withRetry = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: AppDimen.startMargin),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(text: text, size: AppDimen.textSize_16, fontWeight: AppFont.regular, textAlign: TextAlign.center),
          if (withRetry) ...[
            const SizedBox(height: 16),
            PrimaryButton(
                buttonText: catalogText('catalog_retry'),
                onTap: () => controller.open(id: controller.profileId.value, own: controller.isOwnCatalog)),
          ],
        ],
      ),
    );
  }
}
