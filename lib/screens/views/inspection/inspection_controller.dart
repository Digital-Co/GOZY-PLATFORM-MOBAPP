import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/inspection/inspection_api.dart';
import 'package:gozy/screens/views/inspection/inspection_services.dart';
import 'package:gozy/screens/views/inspection/inspection_views.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_live.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_photo_service.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';
import 'package:gozy/utils/inspection/inspection_upload_queue.dart';

/// Banner shown at the top of a screen after an action.
class InspectionNotice {
  const InspectionNotice(this.text, this.tone);
  final String text;
  final BadgeTone tone;
}

/// State and actions of the departure or return screen of one reservation.
/// The server stays the judge of every rule (window, version, roles, limits):
/// after a refusal the controller reloads and shows what the server has, and
/// every button follows a `can*` flag.
class InspectionController extends BaseController {
  InspectionController({required this.reservationId, required this.type, InspectionGateway? gateway})
      : _gateway = gateway;

  final int reservationId;

  /// inspectionTypeCheckin (departure) or inspectionTypeCheckout (return).
  final String type;
  final InspectionGateway? _gateway;
  late final InspectionGateway api = _gateway ?? InspectionApi(this);
  final InspectionServices services = InspectionServices.instance;

  bool get isCheckin => type == inspectionTypeCheckin;

  InspectionOutcome? outcome;
  int? _photoMax;
  int? _photoMin;
  int? _damagePhotoMin;
  DisputeRecord? dispute;
  String? loadError;
  bool loaded = false;

  final RxBool working = false.obs;
  final RxBool processingPhotos = false.obs;

  /// The author pressed "Modifier" on a version already submitted.
  bool editing = false;

  /// Return: question / no damage / damage (author); contest form (other party).
  CheckoutStep step = CheckoutStep.question;
  bool? answer;
  bool contesting = false;
  InspectionNotice? notice;

  /// Text key shown by the previous screen once this one closes after a
  /// successful action.
  String? doneNoticeKey;

  StreamSubscription<UploadItem>? _photoSub;
  StreamSubscription<int?>? _liveSub;

  InspectionRecord? get record => outcome?.inspection;
  String? get viewerRole => outcome?.viewerRole ?? record?.viewerRole;
  bool get windowOpen => outcome?.windowOpen ?? false;

  InspectionMode get mode => inspectionModeFor(
        type: type,
        viewerRole: viewerRole,
        record: record,
        windowOpen: windowOpen,
        editing: editing,
      );

  int get photoMax => effectivePhotoMax(_photoMax);
  int get photoMin => effectivePhotoMin(_photoMin);
  int get damagePhotoMin => effectivePhotoMin(_damagePhotoMin ?? _photoMin);

  /// Photos of the viewer on this record: his declaration when he is the
  /// author, his contest evidence otherwise.
  List<InspectionPhotoItem> get myPhotos {
    final r = record;
    if (r == null) return const [];
    return mode == InspectionMode.review ? r.evidencePhotos : r.declarationPhotos;
  }

  List<UploadItem> get queuedPhotos => !services.isReady
      ? const []
      : services.queue.itemsFor(reservationId, type).where((item) => item.status != UploadStatus.done).toList();

  int get photoCount => myPhotos.length + queuedPhotos.length;
  int get remainingSlots => remainingPhotoSlots(stored: myPhotos.length, queued: queuedPhotos.length, max: photoMax);
  bool get hasPendingUploads => services.isReady && services.queue.hasActive(reservationId, type);
  bool get hasFailedUploads => queuedPhotos.any((item) => item.status == UploadStatus.failed);

  @override
  void onInit() {
    super.onInit();
    services.ensureStarted().then((_) {
      services.queue.addListener(_onQueue);
      _photoSub = services.onPhotoStored.listen((item) {
        if (item.reservationId == reservationId && item.type == type) {
          load(silent: true).then((_) => services.queue.clearDone(reservationId, type));
        }
      });
      load();
    });
    // Live refresh when the other party acts, except while this user fills
    // in the record, contests or waits for an upload or an action.
    _liveSub = InspectionLive.listen(
      reservationId: reservationId,
      reload: () => load(silent: true),
      paused: () => working.value || contesting || editing || mode == InspectionMode.declare || hasPendingUploads,
    );
  }

  @override
  void onClose() {
    _photoSub?.cancel();
    _liveSub?.cancel();
    if (services.isReady) services.queue.removeListener(_onQueue);
    super.onClose();
  }

  void _onQueue() => update();

  void _apply(InspectionOutcome value) {
    outcome = value;
    if (value.photoMax != null) _photoMax = value.photoMax;
    if (value.photoMin != null) _photoMin = value.photoMin;
    if (value.damagePhotoMin != null) _damagePhotoMin = value.damagePhotoMin;
    if (value.dispute != null) dispute = value.dispute;
    final r = value.inspection;
    if (r != null && !isCheckin && r.hasDamage != null && answer == null) answer = r.hasDamage;
  }

  /// Loads the record (and its dispute, sent with the result).
  Future<void> load({bool silent = false}) async {
    if (!silent) {
      isLoading.value = true;
      update();
    }
    final result = await api.getInspection(reservationId, type);
    if (result.networkFailure || !result.isOk) {
      loadError = result.networkFailure ? inspText('edl_err_network') : (result.errorMessage ?? inspText('edl_err_generic'));
    } else {
      loadError = null;
      _apply(result);
      if (result.dispute == null && !isCheckin) {
        final d = await api.getDispute(reservationId);
        if (d.isOk) dispute = d.dispute;
      }
    }
    loaded = true;
    isLoading.value = false;
    update();
  }

  // ---------------------------------------------------------------- photos

  /// The photo routes need an existing record: the first photo of a new
  /// declaration creates the draft (return: with the answer "damage").
  Future<bool> _ensureRecord() async {
    if (record != null) return true;
    final result = await api.saveDraft(reservationId, type, isCheckin ? <String, dynamic>{} : {'hasDamage': true});
    if (result.isOk && result.inspection != null) {
      _apply(result);
      update();
      return true;
    }
    _fail(result.networkFailure ? inspText('edl_err_network') : result.errorMessage);
    return false;
  }

  /// Compresses the chosen pictures and puts them in the upload queue.
  Future<void> addPhotos(List<String> sources) async {
    if (sources.isEmpty) return;
    final slots = remainingSlots;
    if (slots <= 0) {
      showSnackBar(inspText('edl_err_photo_limit'), isltralign: true);
      return;
    }
    if (!await _ensureRecord()) return;
    if (sources.length > slots) showSnackBar(inspText('edl_err_photo_limit'), isltralign: true);
    processingPhotos.value = true;
    final prepared = await prepareInspectionPhotos(sources.take(slots).toList());
    processingPhotos.value = false;
    for (final photo in prepared.photos) {
      await services.queue.enqueue(reservationId: reservationId, type: type, filePath: photo.path);
    }
    if (prepared.errors.isNotEmpty) showSnackBar(inspText(prepared.errors.first), isltralign: true);
    update();
  }

  Future<void> cancelUpload(String localId) async {
    await services.queue.cancel(localId);
    update();
  }

  Future<void> retryUpload(String localId) => services.queue.retry(localId);

  Future<bool> removePhoto(int photoId, {bool reload = true}) async {
    final result = await services.uploader.remove(photoId);
    if (result.kind == UploadOutcomeKind.success) {
      if (reload) await load(silent: true);
      return true;
    }
    _fail(result.message ??
        inspText(result.kind == UploadOutcomeKind.retryable ? 'edl_err_network' : photoHttpErrorKey(result.httpStatus)));
    return false;
  }

  bool _blockedByUploads() {
    if (hasPendingUploads) {
      showSnackBar(inspText('edl_wait_uploads'), isltralign: true);
      return true;
    }
    if (hasFailedUploads) {
      showSnackBar(inspText('edl_failed_uploads'), isltralign: true);
      return true;
    }
    return false;
  }

  List<int> get _myPhotoIds => myPhotos.map((p) => p.id).toList();

  // --------------------------------------------------------------- actions

  Future<bool> _run(Future<InspectionOutcome> Function() action, {required String successKey, int? displayed}) async {
    if (working.value) return false;
    working.value = true;
    notice = null;
    update();
    final result = await action();
    working.value = false;
    if (result.isOk) {
      _apply(result);
      editing = false;
      contesting = false;
      doneNoticeKey = successKey;
      update();
      return true;
    }
    await _afterFailure(result, displayed);
    return false;
  }

  /// Departure (renter): saves the photos order and the comment, then submits
  /// that version to the owner. A version already submitted only needs the
  /// save (the server keeps it "to validate" with the next version).
  Future<bool> submitCheckin(String comment) async {
    if (_blockedByUploads()) return false;
    if (!await _ensureRecord()) return false;
    final displayed = record?.version;
    return _run(() async {
      final saved = await api.saveDraft(reservationId, type, buildCheckinInput(comment: comment, photoIds: _myPhotoIds),
          expectedVersion: displayed);
      final r = saved.inspection;
      if (!saved.isOk || r == null || r.isToValidate) return saved;
      return api.validate(reservationId, type, r.version);
    }, successKey: 'edl_notice_checkin_submitted', displayed: displayed);
  }

  /// "Oui, je valide" on the displayed version.
  Future<bool> validate() async {
    final r = record;
    if (r == null) return false;
    final key = isCheckin
        ? 'edl_notice_checkin_validated'
        : (r.hasDamage == true ? 'edl_notice_damage_acknowledged' : 'edl_notice_checkout_closed');
    return _run(() => api.validate(reservationId, type, r.version), successKey: key, displayed: r.version);
  }

  /// Owner: sends the displayed departure back to the renter.
  Future<bool> requestChanges(String comment) async {
    final r = record;
    if (r == null) return false;
    return _run(() => api.requestChanges(reservationId, type, r.version, comment),
        successKey: 'edl_notice_changes_requested', displayed: r.version);
  }

  /// Return without damage: the damage photos of a previous answer are
  /// removed first (the server refuses them), then one call.
  Future<bool> submitNoDamage(String comment) async {
    if (_blockedByUploads()) return false;
    for (final photo in List<InspectionPhotoItem>.from(myPhotos)) {
      if (!await removePhoto(photo.id, reload: false)) return false;
    }
    if (record != null) await load(silent: true);
    final displayed = record?.version;
    return _run(
      () => api.submitCheckout(reservationId, false,
          buildCheckoutInput(hasDamage: false, comment: comment, expectedVersion: displayed)),
      successKey: 'edl_notice_checkout_submitted',
      displayed: displayed,
    );
  }

  /// Return with damage: description, damage photos and the optional amount.
  Future<bool> submitDamage(DamageDeclaration declaration) async {
    if (_blockedByUploads()) return false;
    final displayed = record?.version;
    return _run(
      () => api.submitCheckout(
          reservationId,
          true,
          buildCheckoutInput(
            hasDamage: true,
            description: declaration.description,
            photoIds: _myPhotoIds,
            expectedVersion: displayed,
            claim: declaration.claim,
          )),
      successKey: 'edl_notice_damage_declared',
      displayed: displayed,
    );
  }

  /// Contest of the return with the motive and the evidence photos (never an
  /// amount).
  Future<bool> sendContest(String motive) async {
    if (_blockedByUploads()) return false;
    final displayed = record?.version;
    return _run(() => api.contest(reservationId, type, motive, _myPhotoIds),
        successKey: 'edl_notice_contest_sent', displayed: displayed);
  }

  void startEditing() {
    editing = true;
    step = CheckoutStep.question;
    notice = null;
    update();
  }

  void cancelEditing() {
    editing = false;
    step = CheckoutStep.question;
    update();
    load(silent: true);
  }

  void answerQuestion(bool hasDamage) {
    answer = hasDamage;
    step = hasDamage ? CheckoutStep.damage : CheckoutStep.noDamage;
    update();
  }

  void backToQuestion() {
    step = CheckoutStep.question;
    update();
  }

  void setContesting(bool value) {
    contesting = value;
    notice = null;
    update();
  }

  // ---------------------------------------------------------------- errors

  /// After a refusal: reload; when the record moved to another version say so
  /// (the server wins), otherwise show the server message (already
  /// translated, e.g. damageDisputeOpen / invalidClaimAmount).
  Future<void> _afterFailure(InspectionOutcome result, int? displayed) async {
    if (result.networkFailure) {
      notice = InspectionNotice(inspText('edl_err_network'), BadgeTone.danger);
      update();
      return;
    }
    await load(silent: true);
    final now = record?.version;
    if (displayed != null && now != null && now != displayed) {
      editing = false;
      contesting = false;
      step = CheckoutStep.question;
      notice = InspectionNotice(inspText('edl_version_conflict'), BadgeTone.warning);
    } else {
      notice = InspectionNotice(
          (result.errorMessage ?? '').isEmpty ? inspText('edl_err_generic') : result.errorMessage!, BadgeTone.danger);
    }
    update();
  }

  void _fail(String? message) {
    showSnackBar((message == null || message.isEmpty) ? inspText('edl_err_generic') : message, isltralign: true);
  }

  @visibleForTesting
  void debugApply(InspectionOutcome value) => _apply(value);
}
