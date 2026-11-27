import 'package:get/get.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';

/// "Identity verification (KYC)" of the profile: a renter list and, for an
/// owner, an owner list (each one a [KycScreenModel]). Phase 1: information
/// only, nothing here blocks a booking or a publication.
class KycController extends BaseController {
  /// `renter` or `owner`: the tab shown.
  final RxString audience = 'renter'.obs;

  late final KycApi api = KycApi(this);
  late final KycWorkflow workflow = KycWorkflow(
    service: api,
    files: HttpKycFiles(accessToken: () => appPreference.accessToken),
  );
  final Map<String, KycScreenModel> _models = {};

  /// Host of the GraphQL calls made outside a KYC screen (the vehicle badges).
  static KycController shared() =>
      Get.isRegistered<KycController>() ? Get.find<KycController>() : Get.put(KycController());

  KycScreenModel modelFor(String value) => _models.putIfAbsent(
        value,
        () => KycScreenModel(fetch: () => api.getMyKyc(value), workflow: workflow),
      );

  /// Opened from a booking: the renter list only.
  bool renterOnly = false;

  /// An owner has the two lists; anyone else only the renter one.
  bool get showTabs => !renterOnly && appPreference.isOwner == true;

  /// Called each time the screen opens: starts on [initial] (`renter` / `owner`) or the list of the current role.
  void open({String? initial, bool renterOnly = false}) {
    this.renterOnly = renterOnly;
    final asked = renterOnly ? 'renter' : initial;
    final first = (asked == 'renter' || (asked == 'owner' && showTabs)) ? asked! : (showTabs ? 'owner' : 'renter');
    audience.value = first;
    modelFor(first).load();
  }

  void select(String value) {
    if (audience.value == value) return;
    audience.value = value;
    final model = modelFor(value);
    if (model.overview == null && !model.isFetching) model.load();
  }

  void reloadCurrent() => modelFor(audience.value).load();

  @override
  void onClose() {
    for (final model in _models.values) {
      model.dispose();
    }
    _models.clear();
    super.onClose();
  }
}
