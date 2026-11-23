import 'package:get/get.dart';
import 'package:gozy/screens/binding/profile_binding.dart';
import 'package:gozy/screens/views/kyc/kyc_page.dart';
import 'package:gozy/screens/views/kyc/vehicle_documents_page.dart';

/// How the user left the KYC screen opened from a booking.
class KycExit {
  const KycExit({this.state, this.backToBooking = false});

  /// Last renter KYC state read from the server (`validated`, `pending`, `rejected`, `incomplete`,
  /// `expired`), null when it was never loaded. Information only: the booking screen reads `getMyKyc` again.
  final String? state;

  /// The user tapped "Back to my booking" (false: system back or app bar back).
  final bool backToBooking;

  bool get isValidated => state == 'validated';
}

/// Opens "Identity verification (KYC)" from the profile. [audience] `renter` or `owner` picks the first
/// tab (default: owner for an owner, renter otherwise).
Future<dynamic>? openKycPage({String? audience}) =>
    Get.to(() => KycPage(initialAudience: audience), binding: ProfileBinding(), routeName: '/Kyc');

/// Entry point of the booking (H5): opens the RENTER KYC only (no owner tab), with the banner
/// "Once your documents are sent, go back to your booking in progress." and the button
/// "Back to my booking". Resolves when the user leaves the screen, whatever the way (button, back
/// gesture, app bar), with the last renter state read; the caller stays on its own route and should
/// call `getMyKyc("renter")` again (the server stays the judge, `kycRequired` the last barrier).
///
/// ```dart
/// final exit = await openKycForBooking();
/// await reloadKycStep(); // exit.state is only a hint
/// ```
Future<KycExit> openKycForBooking() async {
  var exit = const KycExit();
  final result = await Get.to(
    () => KycPage(initialAudience: 'renter', forBooking: true, onLeave: (value) => exit = value),
    binding: ProfileBinding(),
    routeName: '/KycBooking',
    preventDuplicates: false,
  );
  return result is KycExit ? result : exit;
}

/// Opens the documents of one vehicle (add or replace). Resolves when the user comes back.
Future<void> openVehicleDocuments(int listId) async {
  await Get.to(() => VehicleDocumentsPage(listId: listId), routeName: '/VehicleDocuments');
}
