import 'package:flutter/material.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/kyc/kyc_controller.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';
import 'package:gozy/widgets/kyc/vehicle_documents_body.dart';

/// Documents of one vehicle opened from "My vehicles" (add or replace later,
/// RF-VEH-06). Optional documents: nothing here unpublishes a listing.
class VehicleDocumentsPage extends CustomStatefulWidget {
  const VehicleDocumentsPage({super.key, required this.listId});

  final int listId;

  @override
  VehicleDocumentsPageState createState() => VehicleDocumentsPageState();
}

class VehicleDocumentsPageState extends CustomStatefulWidgetState<VehicleDocumentsPage> {
  // The scaffold only needs a host for its loader state; the documents have their own controller.
  final BaseController _host = KycController.shared();

  @override
  void initState() {
    isShowLoader = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      // The keyboard must not cover the fields (licence number, dates, label): resize and scroll.
      resizeToAvoidBottomInset: true,
      controller: _host,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType),
      title: kycText('kyc_vehicle_title_short'),
      isDisableLoader: true,
      body: VehicleDocumentsBody(listId: widget.listId),
    );
  }
}
