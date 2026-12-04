import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/inspection/inspection_api.dart';
import 'package:gozy/screens/views/inspection/inspection_context.dart';
import 'package:gozy/screens/views/inspection/inspection_dispute_view.dart';
import 'package:gozy/screens/views/inspection/inspection_services.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_live.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_photo_processor.dart';
import 'package:gozy/utils/inspection/inspection_photo_service.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';
import 'package:gozy/utils/inspection/inspection_upload_queue.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';

/// At most 8 attachments can wait for a statement (server limit).
const int inspectionAttachmentLimit = 8;

/// State of the "Litige" screen: the dispute, plus the departure and return
/// records for the photos and the return declaration.
class InspectionDisputeController extends BaseController {
  InspectionDisputeController({required this.reservationId, InspectionGateway? gateway}) : _gateway = gateway;
  final int reservationId;
  final InspectionGateway? _gateway;
  late final InspectionGateway api = _gateway ?? InspectionApi(this);
  final InspectionServices services = InspectionServices.instance;

  DisputeRecord? dispute;
  InspectionRecord? checkin;
  InspectionRecord? checkout;
  String? viewerRole;
  String? loadError;
  String? actionError;
  bool loaded = false;
  bool proposedLocally = false;
  final RxBool sending = false.obs;
  final RxBool processing = false.obs;

  List<UploadItem> get attachments =>
      !services.isReady ? const [] : services.queue.itemsFor(reservationId, 'attachment');

  @override
  void onInit() {
    super.onInit();
    services.ensureStarted().then((_) {
      services.queue.addListener(update);
      load();
    });
    // Live refresh when the other party or GOZY acts, except during an action
    // or an attachment upload (client feedback of December 2026).
    _liveSub = InspectionLive.listen(
      reservationId: reservationId,
      reload: () => load(silent: true),
      paused: () => isLoading.value || sending.value || processing.value || attachments.any((a) => a.status == UploadStatus.pending || a.status == UploadStatus.uploading),
    );
  }

  StreamSubscription<int?>? _liveSub;

  @override
  void onClose() {
    _liveSub?.cancel();
    if (services.isReady) services.queue.removeListener(update);
    super.onClose();
  }

  /// [silent] (live refresh): no loader, and a failed request keeps what is shown.
  Future<void> load({bool silent = false}) async {
    if (!silent) isLoading.value = true;
    final result = await api.getDispute(reservationId);
    if (silent && loaded && (result.networkFailure || !result.isOk)) return;
    if (result.networkFailure) {
      loadError = inspText('edl_err_network');
    } else if (!result.isOk) {
      loadError = result.errorMessage ?? inspText('edl_err_generic');
    } else {
      loadError = null;
      dispute = result.dispute;
      final a = await api.getInspection(reservationId, inspectionTypeCheckin);
      final b = await api.getInspection(reservationId, inspectionTypeCheckout);
      checkin = a.inspection;
      checkout = b.inspection;
      viewerRole = b.viewerRole ?? a.viewerRole ?? checkout?.viewerRole ?? checkin?.viewerRole;
    }
    isLoading.value = false;
    loaded = true;
    update();
  }

  Future<void> _act(Future<DisputeOutcome> Function() call, String successKey) async {
    if (sending.value) return;
    sending.value = true;
    actionError = null;
    final result = await call();
    sending.value = false;
    if (result.isOk) {
      if (result.dispute != null) dispute = result.dispute;
      proposedLocally = successKey == 'edl_disp_toast_amicable_proposed';
      showSnackBar(inspText(successKey), isltralign: true);
      update();
      await load();
      return;
    }
    actionError = result.networkFailure
        ? inspText('edl_err_network')
        : ((result.errorMessage ?? '').isEmpty ? inspText('edl_err_generic') : result.errorMessage);
    // A refusal is often a stale screen: show the current file.
    await load();
  }

  Future<void> propose() async {
    final d = dispute;
    if (d != null) await _act(() => api.proposeAmicable(d.id, d.version), 'edl_disp_toast_amicable_proposed');
  }

  Future<void> confirm() async {
    final d = dispute;
    if (d != null) await _act(() => api.confirmAmicable(d.id, d.version), 'edl_disp_toast_amicable_confirmed');
  }

  /// The amount is only sent by the owner's screen (R4).
  Future<void> requestIntervention(InterventionRequest request) async {
    final d = dispute;
    if (d == null) return;
    await _act(
      () => api.requestIntervention(d.id, d.version,
          comment: request.comment, claimAmount: viewerRole == roleHost ? request.claimAmount : null),
      'edl_disp_toast_intervention',
    );
  }

  Future<void> addAttachments(List<String> paths) async {
    final slots = inspectionAttachmentLimit - attachments.length;
    if (paths.isEmpty || slots <= 0) return;
    processing.value = true;
    final errors = <String>[];
    for (final path in paths.take(slots)) {
      try {
        if (path.toLowerCase().endsWith('.pdf')) {
          final pdf = await preparePdfAttachment(path);
          await services.queue.enqueue(reservationId: reservationId, type: 'attachment', filePath: pdf.path);
        } else {
          final prepared = await prepareInspectionPhotos([path]);
          for (final photo in prepared.photos) {
            if (photo.bytes > inspectionAttachmentMaxBytes) {
              errors.add('insp_err_photo_too_large');
              continue;
            }
            await services.queue.enqueue(reservationId: reservationId, type: 'attachment', filePath: photo.path);
          }
          errors.addAll(prepared.errors);
        }
      } on PhotoProcessingException catch (e) {
        errors.add(photoErrorTextKey(e.error));
      }
    }
    processing.value = false;
    if (errors.isNotEmpty) showSnackBar(inspText(errors.first), isltralign: true);
    update();
  }

  Future<void> cancelAttachment(String id) => services.queue.cancel(id).then((_) => update());
  Future<void> retryAttachment(String id) => services.queue.retry(id);

  /// Sends a statement with the attachments already stored.
  Future<bool> sendStatement(String text) async {
    final current = dispute;
    if (current == null || sending.value) return false;
    if (services.queue.hasActive(reservationId, 'attachment')) {
      showSnackBar(inspText('edl_wait_uploads'), isltralign: true);
      return false;
    }
    final ids = attachments
        .where((item) => item.status == UploadStatus.done && item.photoId != null)
        .map((item) => item.photoId!)
        .toList();
    sending.value = true;
    final result = await api.addStatement(current.id, text, ids);
    sending.value = false;
    if (result.isOk) {
      dispute = result.dispute ?? dispute;
      await services.queue.clearDone(reservationId, 'attachment');
      showSnackBar(inspText('edl_disp_toast_statement'), isltralign: true);
      update();
      return true;
    }
    showSnackBar(
        result.networkFailure ? inspText('edl_err_network') : (result.errorMessage ?? inspText('edl_err_generic')),
        isltralign: true);
    return false;
  }
}

/// "Litige" screen of a reservation (see [DisputeView]).
class InspectionDisputeScreen extends CustomStatefulWidget {
  const InspectionDisputeScreen({super.key, required this.reservationId, this.ctx});
  final int reservationId;
  final InspectionContext? ctx;

  @override
  CustomStatefulWidgetState<InspectionDisputeScreen> createState() => _InspectionDisputeScreenState();
}

class _InspectionDisputeScreenState extends CustomStatefulWidgetState<InspectionDisputeScreen> {
  late final String _tag = 'edl_${widget.reservationId}_dispute';
  late final InspectionDisputeController c;
  final TextEditingController _text = TextEditingController();
  String? _statementError;

  @override
  void initState() {
    c = Get.put(InspectionDisputeController(reservationId: widget.reservationId), tag: _tag);
    super.initState();
  }

  @override
  void dispose() {
    _text.dispose();
    Get.delete<InspectionDisputeController>(tag: _tag);
    super.dispose();
  }

  void _openPhotos(List<int> ids, int index) => Get.to(() => InspPhotoViewer(photoIds: ids, initial: index));

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      controller: c,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType, onTap: () => Get.back()),
      title: inspText('edl_disp_title'),
      isShowBGOnLoader: false,
      loader: LottieLoaders.three_dots_loader,
      resizeToAvoidBottomInset: true,
      body: inspScale(
        context,
        Obx(() {
          c.sending.value;
          c.isLoading.value;
          c.processing.value;
          return GetBuilder<InspectionDisputeController>(tag: _tag, builder: (_) => _content(context));
        }),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (!c.loaded) return const SizedBox.shrink();
    if (c.loadError != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          InspBanner(text: c.loadError!, tone: BadgeTone.danger),
          const SizedBox(height: 14),
          InspButton(label: inspText('edl_retry'), onTap: c.load),
        ]),
      );
    }
    final dispute = c.dispute;
    if (dispute == null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: InspBanner(text: inspText('edl_disp_none'), tone: BadgeTone.info),
      );
    }
    final checkout = c.checkout;
    return RefreshIndicator(
      onRefresh: c.load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(AppDimen.startMargin - 8, 8, AppDimen.startMargin - 8, 32),
        children: [
          if (widget.ctx != null) InspSummaryCard(ctx: widget.ctx!),
          if (c.actionError != null) ...[
            InspBanner(text: c.actionError!, tone: BadgeTone.danger),
            const SizedBox(height: 12),
          ],
          DisputeView(
            dispute: dispute,
            viewerRole: c.viewerRole,
            hostName: widget.ctx?.hostName ?? '',
            guestName: widget.ctx?.guestName ?? '',
            departurePhotos: c.checkin?.declarationPhotos ?? const [],
            returnPhotos: checkout?.photos ?? const [],
            returnText: checkout?.statement,
            returnAuthorRole: checkout?.declaredBy,
            returnAt: checkout?.updatedAt,
            busy: c.sending.value,
            proposedLocally: c.proposedLocally,
            onPropose: c.propose,
            onConfirm: c.confirm,
            onIntervention: c.requestIntervention,
            onOpenPhotos: _openPhotos,
            statementForm: _statementForm(),
          ),
        ],
      ),
    );
  }

  Widget _statementForm() {
    final items = c.attachments;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(inspText('edl_disp_add_statement'), style: inspStyle(13, AppFont.semiBold)),
      const SizedBox(height: 6),
      InspTextField(
        key: const ValueKey('edl-disp-statement'),
        controller: _text,
        hint: '',
        maxLength: inspectionStatementMax,
        maxLines: 5,
        errorText: _statementError,
      ),
      const SizedBox(height: 8),
      if (items.isNotEmpty)
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final item in items)
            InputChip(
              avatar: Icon(
                item.status == UploadStatus.done
                    ? Icons.check_circle
                    : item.status == UploadStatus.failed
                        ? Icons.error_outline
                        : Icons.schedule,
                size: 16,
                color: item.status == UploadStatus.failed ? appColors.errorRed : null,
              ),
              label: Text(
                  item.status == UploadStatus.failed
                      ? (item.errorMessage?.isNotEmpty ?? false ? item.errorMessage! : inspText('insp_upload_failed'))
                      : item.filePath.toLowerCase().endsWith('.pdf')
                          ? 'PDF'
                          : inspText('insp_photo_label'),
                  style: const TextStyle(fontSize: 12)),
              onPressed: item.status == UploadStatus.failed ? () => c.retryAttachment(item.localId) : null,
              onDeleted: () => c.cancelAttachment(item.localId),
              deleteButtonTooltipMessage: inspText('insp_upload_cancel'),
            ),
        ]),
      const SizedBox(height: 8),
      InspButton(
        label: inspText('insp_attach_files'),
        primary: false,
        icon: Icons.attach_file,
        loading: c.processing.value,
        onTap: items.length >= inspectionAttachmentLimit
            ? null
            : () async => c.addAttachments(await pickAttachmentFiles(limit: inspectionAttachmentLimit - items.length)),
      ),
      const SizedBox(height: 4),
      Text(inspText('insp_attach_help'), style: inspStyle(11, AppFont.regular, color: appColors.textfieldHintColor)),
      const SizedBox(height: 10),
      InspButton(
        key: const ValueKey('edl-disp-send-statement'),
        label: inspText('edl_disp_send_statement'),
        loading: c.sending.value,
        onTap: c.sending.value
            ? null
            : () async {
                final error = validateStatement(_text.text);
                setState(() => _statementError = error == null ? null : inspText(error));
                if (error != null) return;
                FocusManager.instance.primaryFocus?.unfocus();
                if (await c.sendStatement(_text.text.trim())) _text.clear();
              },
      ),
    ]);
  }
}
