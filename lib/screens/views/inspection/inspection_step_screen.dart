import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/constant.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/custom_scaffold.dart';
import 'package:gozy/screens/views/inspection/inspection_camera_screen.dart';
import 'package:gozy/screens/views/inspection/inspection_context.dart';
import 'package:gozy/screens/views/inspection/inspection_controller.dart';
import 'package:gozy/screens/views/inspection/inspection_dialogs.dart';
import 'package:gozy/screens/views/inspection/inspection_views.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_photo_service.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';
import 'package:gozy/widgets/custom_stateful_widget.dart';

/// "État des lieux aller" or "État des lieux retour" of one reservation, for
/// the author (declaration) and for the other party (validation, request for
/// a correction, contest). Closes with the text key of the confirmation
/// message as result after a successful action.
class InspectionStepScreen extends CustomStatefulWidget {
  const InspectionStepScreen({super.key, required this.reservationId, required this.type, this.ctx});
  final int reservationId;

  /// inspectionTypeCheckin (aller) or inspectionTypeCheckout (retour).
  final String type;

  /// Names, place, currency of the reservation when the caller has them.
  final InspectionContext? ctx;

  @override
  CustomStatefulWidgetState<InspectionStepScreen> createState() => _InspectionStepScreenState();
}

class _InspectionStepScreenState extends CustomStatefulWidgetState<InspectionStepScreen> {
  late final String _tag = 'edl_${widget.reservationId}_${widget.type}';
  late final InspectionController c;

  bool get _isCheckin => widget.type == inspectionTypeCheckin;

  @override
  void initState() {
    c = Get.put(InspectionController(reservationId: widget.reservationId, type: widget.type), tag: _tag);
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<InspectionController>(tag: _tag);
    super.dispose();
  }

  String get _guestName {
    final fromCtx = widget.ctx?.guestName ?? '';
    if (fromCtx.isNotEmpty) return fromCtx;
    return validationRows(c.record).first.name;
  }

  String get _hostName {
    final fromCtx = widget.ctx?.hostName ?? '';
    if (fromCtx.isNotEmpty) return fromCtx;
    return validationRows(c.record).last.name;
  }

  void _openPhotos(List<int> ids, int index) => Get.to(() => InspPhotoViewer(photoIds: ids, initial: index));

  Future<void> _done(bool ok) async {
    if (ok && mounted) Get.back(result: c.doneNoticeKey);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      controller: c,
      isShowAppBar: true,
      backIconWidget: getBackIconWidget(themeType: overALLThemeType, onTap: () => Get.back()),
      title: inspText(_isCheckin ? 'edl_departure_title' : 'edl_return_title'),
      isShowBGOnLoader: false,
      loader: LottieLoaders.three_dots_loader,
      resizeToAvoidBottomInset: true,
      body: inspScale(
        context,
        Obx(() {
          c.working.value;
          c.isLoading.value;
          c.processingPhotos.value;
          return GetBuilder<InspectionController>(tag: _tag, builder: (_) => _content(context));
        }),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (!c.loaded) return const SizedBox.shrink();
    if (c.loadError != null && c.outcome == null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          InspBanner(text: c.loadError!, tone: BadgeTone.danger),
          const SizedBox(height: 14),
          InspButton(label: inspText('edl_retry'), onTap: c.load),
        ]),
      );
    }
    final mode = c.mode;
    return RefreshIndicator(
      onRefresh: () => c.load(silent: true),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(AppDimen.startMargin - 8, 8, AppDimen.startMargin - 8, 32),
        children: [
          Text(inspText(_subtitleKey(mode)), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor)),
          const SizedBox(height: 10),
          if (widget.ctx != null) InspSummaryCard(ctx: widget.ctx!),
          if (c.notice != null) ...[
            InspBanner(key: const ValueKey('edl-notice'), text: c.notice!.text, tone: c.notice!.tone),
            const SizedBox(height: 12),
          ],
          if (!_isCheckin && c.dispute != null) ...[
            InspBanner(
              tone: c.dispute!.isActive ? BadgeTone.danger : BadgeTone.success,
              title: inspText(c.dispute!.isActive ? 'edl_dispute_ongoing_title' : 'edl_dispute_resolved_title'),
            ),
            const SizedBox(height: 12),
          ],
          ..._body(context, mode),
        ],
      ),
    );
  }

  String _subtitleKey(InspectionMode mode) {
    if (_isCheckin) return mode == InspectionMode.review ? 'edl_checkin_review_subtitle' : 'edl_checkin_page_subtitle';
    if (mode == InspectionMode.review) return c.contesting ? 'edl_contest_subtitle' : 'edl_checkout_review_subtitle';
    if (mode == InspectionMode.declare && c.step == CheckoutStep.damage) return 'edl_damage_form_subtitle';
    if (mode == InspectionMode.declare && c.step == CheckoutStep.noDamage) return 'edl_no_damage_subtitle';
    return 'edl_checkout_subtitle';
  }

  List<Widget> _body(BuildContext context, InspectionMode mode) {
    final record = c.record;
    switch (mode) {
      case InspectionMode.empty:
        return [_emptyBanner()];
      case InspectionMode.declare:
        return _isCheckin ? [_checkinForm(context)] : [_checkoutDeclare(context)];
      case InspectionMode.review:
        if (_isCheckin) {
          return [
            CheckinReviewCard(
              record: record!,
              busy: c.working.value,
              onOpenPhotos: _openPhotos,
              onValidate: () async => _done(await c.validate()),
              onRequestChanges: () async {
                final comment = await askChangeRequest(context);
                if (comment != null) _done(await c.requestChanges(comment));
              },
            ),
          ];
        }
        if (c.contesting) {
          return [
            ContestForm(
              record: record!,
              busy: c.working.value,
              disputeActive: c.dispute?.isActive ?? false,
              photos: record.canAddEvidence ? _photoGrid(context, editable: true) : null,
              onBack: () => c.setContesting(false),
              onSubmit: (motive) async => _done(await c.sendContest(motive)),
            ),
          ];
        }
        return [
          CheckoutReviewCard(
            record: record!,
            busy: c.working.value,
            disputeActive: c.dispute?.isActive ?? false,
            onOpenPhotos: _openPhotos,
            onValidate: () async => _done(await c.validate()),
            onContest: () => c.setContesting(true),
          ),
        ];
      case InspectionMode.readonly:
        return _readonly();
    }
  }

  Widget _emptyBanner() {
    final outcome = c.outcome;
    if (outcome == null) return const SizedBox.shrink();
    if (outcome.isDisabled || (!outcome.windowOpen && outcome.windowReason != null)) {
      return InspBanner(text: inspText(windowReasonKey(outcome.windowReason)), tone: BadgeTone.neutral);
    }
    final author = defaultAuthorRole(widget.type);
    final viewerIsAuthor = c.viewerRole == author;
    final key = _isCheckin
        ? (viewerIsAuthor ? 'edl_checkin_not_open' : 'edl_checkin_waiting_renter')
        : (viewerIsAuthor ? 'edl_checkout_not_open' : 'edl_checkout_waiting_owner');
    return InspBanner(key: const ValueKey('edl-empty'), text: inspText(key), tone: BadgeTone.info);
  }

  Widget _photoGrid(BuildContext context, {required bool editable}) {
    return InspPhotoGrid(
      stored: c.myPhotos,
      queued: c.queuedPhotos,
      maxCount: c.photoMax,
      editable: editable,
      processing: c.processingPhotos.value,
      onAdd: () => _addPhotos(context),
      onRemove: (id) => c.removePhoto(id),
      onCancel: c.cancelUpload,
      onRetry: c.retryUpload,
      onOpen: (index) => _openPhotos(c.myPhotos.map((p) => p.id).toList(), index),
    );
  }

  Future<void> _addPhotos(BuildContext context) async {
    final source = await showPhotoSourceSheet(context);
    if (source == null) return;
    if (source == 'camera') {
      await Get.to(() => InspectionCameraScreen(remaining: c.remainingSlots, onCaptured: (path) => c.addPhotos([path])));
    } else {
      await c.addPhotos(await pickGalleryPhotos(limit: c.remainingSlots));
    }
  }

  Widget _checkinForm(BuildContext context) {
    final record = c.record;
    return CheckinDeclareForm(
      key: ValueKey('edl-checkin-form-${record?.version ?? 0}'),
      record: record,
      photos: _photoGrid(context, editable: true),
      photoCount: c.photoCount,
      photoMin: c.photoMin,
      photoMax: c.photoMax,
      busy: c.working.value,
      editingSubmitted: c.editing,
      onCancel: c.editing ? c.cancelEditing : null,
      onSubmit: (comment) async => _done(await c.submitCheckin(comment)),
    );
  }

  Widget _checkoutDeclare(BuildContext context) {
    final record = c.record;
    switch (c.step) {
      case CheckoutStep.question:
        return CheckoutQuestionCard(
          key: ValueKey('edl-question-${record?.version ?? 0}'),
          initial: c.answer,
          onContinue: c.answerQuestion,
          onCancel: c.editing ? c.cancelEditing : null,
        );
      case CheckoutStep.noDamage:
        return CheckoutNoDamageForm(
          initialComment: record?.hasDamage == false ? (record?.comment ?? '') : '',
          storedDamagePhotos: c.myPhotos.length,
          busy: c.working.value,
          onChangeAnswer: c.backToQuestion,
          onSubmit: (comment) async => _done(await c.submitNoDamage(comment)),
        );
      case CheckoutStep.damage:
        return CheckoutDamageForm(
          photos: _photoGrid(context, editable: true),
          photoCount: c.photoCount,
          initialDescription: record?.damageDescription ?? '',
          initialClaim: c.dispute?.claimAmount == null ? '' : _plain(c.dispute!.claimAmount!),
          currency: c.dispute?.currency ?? widget.ctx?.currency ?? '',
          damagePhotoMin: c.damagePhotoMin,
          photoMax: c.photoMax,
          busy: c.working.value,
          onChangeAnswer: c.backToQuestion,
          onSubmit: (declaration) async => _done(await c.submitDamage(declaration)),
        );
    }
  }

  String _plain(double value) => value % 1 == 0 ? value.toInt().toString() : value.toStringAsFixed(2);

  List<Widget> _readonly() {
    final record = c.record;
    if (record == null) return [_emptyBanner()];
    final role = c.viewerRole;
    final author = record.declaredBy;
    final widgets = <Widget>[];
    if (record.isToValidate) {
      final waitingKey = role == author
          ? (author == roleGuest ? 'edl_waiting_owner_validation' : 'edl_waiting_renter_validation')
          : 'edl_waiting_other_party';
      widgets.add(InspBanner(text: inspText(waitingKey), tone: BadgeTone.info));
    } else if (record.isChangesRequested && role != author) {
      widgets.add(InspBanner(text: inspText('edl_changes_requested_waiting'), tone: BadgeTone.warning));
    } else if (record.isValidated) {
      widgets.add(InspBanner(title: inspText('edl_locked_banner'), text: inspText('edl_locked_hint'), tone: BadgeTone.success));
    }
    final checkout = !_isCheckin ? record : null;
    final banner = checkout == null ? null : damageBanner(checkout, hasDispute: c.dispute != null);
    widgets
      ..add(const SizedBox(height: 12))
      ..add(InspectionBlockCard(
        type: widget.type,
        record: record,
        guestName: _guestName,
        hostName: _hostName,
        place: widget.ctx?.place ?? '',
        onOpenPhotos: _openPhotos,
        action: role == author && record.isToValidate && record.canEdit
            ? InspButton(
                key: const ValueKey('edl-edit'),
                label: inspText(_isCheckin ? 'edl_edit_departure' : 'edl_edit_return'),
                primary: false,
                onTap: c.startEditing,
              )
            : null,
      ));
    if (banner != null) {
      widgets.add(InspBanner(tone: banner.tone, title: inspText(banner.titleKey), text: inspText(banner.textKey)));
    }
    return widgets;
  }
}
