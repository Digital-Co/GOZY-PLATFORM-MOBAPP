import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gozy/screens/views/base_controller.dart' show appColors;
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_logic.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_service.dart';
import 'package:gozy/screens/views/booking/kyc_step/booking_kyc_step_view.dart';

/// State of the KYC step: the model read from the server, the booking kept on this phone and the
/// single notice to GOZY when both documents wait for validation. No rule here: the server decides.
class BookingKycStepState extends ChangeNotifier {
  BookingKycStepState({
    required this.gateway,
    required this.keeper,
    required this.booking,
    required BookingKycModel initial,
    KycPendingNotifier? notifier,
  })  : model = initial,
        notifier = notifier ?? sessionKycPendingNotifier(gateway);

  final BookingKycGateway gateway;
  final PendingBookingKeeper keeper;
  final PendingBooking? booking;
  final KycPendingNotifier notifier;
  BookingKycModel model;
  bool loading = false;

  /// Called when the screen shows: keeps the booking (14 days) and tells GOZY once.
  Future<void> shown() async {
    final kept = booking;
    if (kept != null && !model.validated) keeper.keep(kept);
    await notifier.maybeNotify(model, kept);
  }

  /// Back from the identity verification: reads getMyKyc("renter") again (the exit state is a hint).
  Future<void> reload() async {
    loading = true;
    notifyListeners();
    final fresh = await gateway.loadRenterKyc();
    loading = false;
    if (fresh != null) model = fresh;
    notifyListeners();
    await shown();
  }
}

/// Route of the KYC step. [onContinue] opens the booking information (only once the KYC is validated),
/// [openVerification] the renter identity verification with the "Back to my booking" button.
class BookingKycStepPage extends StatefulWidget {
  const BookingKycStepPage({
    super.key,
    required this.state,
    required this.onContinue,
    required this.openVerification,
    required this.onBackToCars,
  });

  final BookingKycStepState state;
  final VoidCallback onContinue;
  final Future<void> Function() openVerification;
  final VoidCallback onBackToCars;

  @override
  State<BookingKycStepPage> createState() => _BookingKycStepPageState();
}

class _BookingKycStepPageState extends State<BookingKycStepPage> {
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    unawaited(widget.state.shown());
  }

  Future<void> _add(String typeCode) async {
    if (_opening) return;
    _opening = true;
    try {
      await widget.openVerification();
      await widget.state.reload();
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Page colours of the app theme (dark mode included), not the Material defaults.
    return Scaffold(
      backgroundColor: appColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: appColors.customTextColor,
        leading: BackButton(
            color: appColors.customTextColor,
            onPressed: () => Navigator.of(context).maybePop()),
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) => Stack(children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: BookingKycStepView(
                model: widget.state.model,
                onAdd: _add,
                onContinue: widget.onContinue,
                onBack: widget.onBackToCars,
              ),
            ),
            if (widget.state.loading) const LinearProgressIndicator(minHeight: 2),
          ]),
        ),
      ),
    );
  }
}
