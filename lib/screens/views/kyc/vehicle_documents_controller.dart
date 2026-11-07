import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_http.dart';
import 'package:gozy/utils/kyc/kyc_screen_model.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';

/// Documents of one vehicle (creation step "Photos and documents" and the
/// "My vehicles" sheet). All optional: nothing here blocks the listing.
class VehicleDocumentsController extends BaseController {
  VehicleDocumentsController(this.listId);

  final int listId;

  late final KycApi api = KycApi(this);
  late final KycScreenModel model = KycScreenModel(
    fetch: () => api.getListingDocuments(listId),
    workflow: KycWorkflow(
      service: api,
      files: HttpKycFiles(accessToken: () => appPreference.accessToken),
      listId: listId,
    ),
  );

  void open() => model.load();

  @override
  void onClose() {
    model.dispose();
    super.onClose();
  }
}
