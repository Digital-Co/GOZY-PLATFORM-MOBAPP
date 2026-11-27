import 'package:get/get.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/graphql/UserProfile/__generated__/user_profile.data.gql.dart';
import 'package:gozy/graphql/UserProfile/__generated__/user_profile.req.gql.dart';
import 'package:gozy/graphql/ownerCatalog/__generated__/owner_catalog.data.gql.dart';
import 'package:gozy/graphql/ownerCatalog/__generated__/owner_catalog.req.gql.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gozy/utils/owner_catalog_texts.dart';

/// Link shared by an owner: opens the web catalog, or this screen when the app is installed.
String ownerCatalogUrl(int profileId) => '$catalogShareUrl$profileId';

/// Owner catalog: owner card and published listings (deep link /catalogue/:profileId,
/// or "My catalog" in the owner profile menu).
class OwnerCatalogController extends BaseController {
  final RxnInt profileId = RxnInt();
  final RxnString ownerName = RxnString();
  final RxnString ownerPicture = RxnString();
  final RxList<dynamic> listings = <dynamic>[].obs;
  final RxBool isFetching = true.obs;
  final RxBool notFound = false.obs;

  /// True when the logged-in owner opens his own catalog (share button shown).
  bool isOwnCatalog = false;

  void open({int? id, bool own = false}) {
    isOwnCatalog = own;
    profileId.value = id;
    listings.clear();
    ownerName.value = null;
    ownerPicture.value = null;
    notFound.value = false;
    isFetching.value = true;
    if (id == null && own) {
      checkNetwork(_loadOwnProfileId);
    } else {
      checkNetwork(load);
    }
  }

  /// Own catalog opened before the profile id is known: read it from the account.
  void _loadOwnProfileId() {
    FerryLoggerClient.makeRequest(GuserAccountReq((b) => b..vars.build()), this, _loadOwnProfileId,
            isViewLoader: false, isViewErrorMessage: false)
        ?.then((res) {
      final id = (res.data as GuserAccountData?)?.userAccount?.result?.profileId;
      if (id == null) {
        notFound.value = true;
        isFetching.value = false;
        return;
      }
      appPreference.profileId = id;
      profileId.value = id;
      load();
    });
  }

  void load() {
    final id = profileId.value;
    if (id == null) return;
    isFetching.value = true;
    final req = GgetOwnerCatalogReq((b) => b..vars.profileId = id);
    FerryLoggerClient.makeRequest(req, this, load, isViewLoader: false, isViewErrorMessage: false)
        ?.then((res) {
      final data = res.data as GgetOwnerCatalogData?;
      final owner = data?.showUserProfile?.results;
      final catalog = data?.getOwnerCatalog;
      notFound.value = owner == null || catalog?.status != 200;
      ownerName.value = owner?.firstName;
      ownerPicture.value = owner?.picture;
      listings.assignAll(catalog?.results?.whereType<Object>().toList() ?? const []);
    }).whenComplete(() => isFetching.value = false);
  }

  Future<void> share() async {
    final id = profileId.value;
    if (id == null) return;
    await SharePlus.instance.share(ShareParams(
      text: '${catalogText('catalog_share_text')} ${ownerCatalogUrl(id)}',
      subject: catalogText('catalog_share_text'),
    ));
  }
}
