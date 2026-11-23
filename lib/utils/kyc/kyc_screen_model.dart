import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';

/// State of one KYC list (an audience of `getMyKyc`, or the documents of one
/// vehicle): what was loaded, whether something is running, and the actions
/// that reload it. No widget and no GetX here, so it is tested with fakes.
///
/// It keeps what the server sent. It never computes a status, a state or a
/// block: after every successful action it simply asks the server again.
class KycScreenModel extends ChangeNotifier {
  KycScreenModel({required this.fetch, required this.workflow});

  /// `getMyKyc(audience)` or `getListingDocuments(listId)`.
  final Future<KycCall<KycOverview>> Function() fetch;
  final KycWorkflow workflow;

  KycOverview? overview;
  bool isFetching = false;

  /// Why the last load failed (the previous [overview] is kept on screen).
  KycFailure? loadFailure;

  /// A deposit, a replacement or a submission is running: the cards are disabled.
  bool busy = false;

  /// The user has to log in again (401, `notLoggedIn`).
  bool sessionExpired = false;

  int _requestId = 0;
  bool _disposed = false;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  /// Loads (or reloads) the overview. A late answer of an older call is dropped.
  Future<void> load() async {
    final id = ++_requestId;
    isFetching = true;
    _notify();
    final call = await fetch();
    if (id != _requestId || _disposed) return;
    isFetching = false;
    if (call.isOk) {
      overview = call.data;
      loadFailure = null;
    } else {
      final failure = KycFailure.fromCall(call);
      loadFailure = failure;
      if (failure.sessionExpired) sessionExpired = true;
    }
    _notify();
  }

  Future<KycActionResult> _run(Future<KycActionResult> Function() action) async {
    if (busy) return const KycActionResult.failed(KycFailure('kyc_error_upload'));
    busy = true;
    _notify();
    KycActionResult result;
    try {
      result = await action();
    } catch (e) {
      debugPrint('KYC action failed: $e');
      result = const KycActionResult.failed(KycFailure('kyc_error_upload'));
    }
    if (result.failure?.sessionExpired ?? false) sessionExpired = true;
    busy = false;
    _notify();
    if (result.ok) {
      // The server is the judge: read the new statuses instead of guessing them. The screen is
      // given back at once; the reload runs in the background (shown as "Refreshing...").
      unawaited(load());
    }
    return result;
  }

  Future<KycActionResult> saveDocument(
    KycRequirementInfo item,
    KycPickedFile? file,
    String? expiresAt,
    String? customLabel, {
    String? documentNumber,
    String? birthDate,
  }) =>
      _run(() => workflow.saveDocument(
            item: item,
            file: file,
            expiresAt: expiresAt,
            customLabel: customLabel,
            documentNumber: documentNumber,
            birthDate: birthDate,
          ));

  Future<KycActionResult> saveBirthDate(String? birthDate) => _run(() => workflow.saveBirthDate(birthDate));

  Future<KycActionResult> saveLicenseNumber(String? documentNumber) => _run(() => workflow.saveLicenseNumber(documentNumber));

  Future<KycActionResult> saveProfile(KycProfileDraft draft) => _run(() => workflow.saveProfile(draft));

  Future<KycActionResult> submitOwner(KycProfileDraft draft, bool certified) =>
      _run(() => workflow.submitOwner(draft, certified: certified));

  @override
  void dispose() {
    _disposed = true;
    _requestId++;
    super.dispose();
  }
}
