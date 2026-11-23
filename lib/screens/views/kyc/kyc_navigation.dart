import 'package:get/get.dart';
import 'package:gozy/screens/binding/profile_binding.dart';
import 'package:gozy/screens/views/kyc/kyc_page.dart';
import 'package:gozy/screens/views/kyc/vehicle_documents_page.dart';

/// Opens "Identity verification (KYC)". Phase 1 entry point: the profile.
Future<dynamic>? openKycPage() => Get.to(() => const KycPage(), binding: ProfileBinding(), routeName: '/Kyc');

/// Opens the documents of one vehicle (add or replace). Resolves when the user comes back.
Future<void> openVehicleDocuments(int listId) async {
  await Get.to(() => VehicleDocumentsPage(listId: listId), routeName: '/VehicleDocuments');
}
