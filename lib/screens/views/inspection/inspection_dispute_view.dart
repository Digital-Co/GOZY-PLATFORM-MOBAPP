import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/inspection/inspection_views.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_format.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';

/// Values of the "Demander l'intervention de GOZY" window.
class InterventionRequest {
  const InterventionRequest({required this.comment, this.claimAmount});
  final String comment;

  /// Owner only (R4); always null on the renter's screen.
  final double? claimAmount;
}

/// "Litige" of a reservation for the owner and the renter (RF21 to RF37):
/// chronology Ouvert / En cours d'examen / Clôturé, details (motive, date,
/// deposit or "Absence de caution", claimed amount), departure vs damage
/// photos, statements, amicable agreement, GOZY's intervention and the
/// decision. A closed file is read only, without any "read only" mention.
/// Every button follows a flag of the server.
class DisputeView extends StatelessWidget {
  const DisputeView({
    super.key,
    required this.dispute,
    required this.viewerRole,
    this.hostName = '',
    this.guestName = '',
    this.departurePhotos = const [],
    this.returnPhotos = const [],
    this.returnText,
    this.returnAuthorRole,
    this.returnAt,
    this.busy = false,
    this.proposedLocally = false,
    this.statementForm,
    this.onPropose,
    this.onConfirm,
    this.onIntervention,
    this.onOpenPhotos,
  });

  final DisputeRecord dispute;
  final String? viewerRole;
  final String hostName;
  final String guestName;
  final List<InspectionPhotoItem> departurePhotos;
  final List<InspectionPhotoItem> returnPhotos;
  final String? returnText;
  final String? returnAuthorRole;
  final String? returnAt;
  final bool busy;
  final bool proposedLocally;

  /// New statement form (built by the screen with its attachments), shown
  /// only when `canAddStatement`.
  final Widget? statementForm;
  final Future<void> Function()? onPropose;
  final Future<void> Function()? onConfirm;
  final Future<void> Function(InterventionRequest request)? onIntervention;
  final void Function(List<int> ids, int index)? onOpenPhotos;

  String get _locale => Get.locale?.toString() ?? 'fr';
  String _money(num? value) => formatInspectionMoney(value, dispute.currency, _locale);

  String _nameOf(String? role) {
    if (role == roleHost) return dispute.amicableAgreement.hostName ?? hostName;
    if (role == roleGuest) return dispute.amicableAgreement.guestName ?? guestName;
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final status = disputeViewStatus(dispute.status);
    final closed = status == 'closed';
    final resolution = partyResolution(dispute, proposedLocally: proposedLocally);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _tracking(),
      _details(status),
      _photosAndStatements(),
      _deposit(closed),
      if (closed) _decision() else ...[
        if (resolution != null && viewerRole != roleAdmin) _resolution(context, resolution),
        InspCard(
          title: inspText('edl_disp_decision_title'),
          child: Text(inspText('edl_disp_party_waiting_gozy'), style: inspStyle(13, AppFont.regular)),
        ),
      ],
    ]);
  }

  Widget _tracking() {
    final pill = disputeStatusPill(dispute.status);
    final steps = disputeTimelineSteps(dispute);
    return InspCard(
      key: const ValueKey('edl-disp-tracking'),
      title: inspText('edl_disp_track_title', {'id': '${dispute.reservationId}'}),
      trailing: InspBadge(text: inspText(pill.textKey), tone: pill.tone),
      child: Column(children: [
        for (var i = 0; i < steps.length; i++)
          Semantics(
            key: ValueKey('edl-disp-step-${steps[i].status}'),
            selected: steps[i].state == DisputeStepState.current,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: switch (steps[i].state) {
                    DisputeStepState.done => toneColor(BadgeTone.success),
                    DisputeStepState.current =>
                      steps[i].status == 'in_review' ? toneColor(BadgeTone.warning) : toneColor(BadgeTone.danger),
                    _ => appColors.customBorderColor,
                  },
                  child: steps[i].state == DisputeStepState.done
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : Text('${i + 1}', style: inspStyle(11, AppFont.semiBold, color: Colors.white)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(inspText(steps[i].labelKey), style: inspStyle(13, AppFont.medium))),
                Flexible(
                  child: Text(
                    steps[i].at != null
                        ? inspStamp(steps[i].at)
                        : inspText(steps[i].state == DisputeStepState.skipped ? 'edl_disp_step_skipped' : steps[i].hintKey),
                    textAlign: TextAlign.end,
                    style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor),
                  ),
                ),
              ]),
            ),
          ),
      ]),
    );
  }

  Widget _details(String status) {
    final pill = disputeStatusPill(dispute.status);
    final openedName = (dispute.openedByName ?? '').trim().isNotEmpty ? dispute.openedByName!.trim() : _nameOf(dispute.openedByRole);
    final reason = inspText(reasonLabelKey(dispute.reasonCode));
    final opened = inspText(dispute.openedByRole == roleHost ? 'edl_disp_opened_by_host' : 'edl_disp_opened_by_guest',
        {'date': inspStamp(dispute.createdAt).isEmpty ? '-' : inspStamp(dispute.createdAt)});
    return InspCard(
      title: inspText('edl_disp_details_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InspBanner(
          tone: pill.tone,
          title: inspText(status == 'open' ? 'edl_disp_opened_title' : pill.textKey),
          text: status == 'open' && viewerRole != roleAdmin ? '$opened\n${inspText('edl_disp_damage_alert')}' : opened,
        ),
        const SizedBox(height: 8),
        InspValueRow(label: inspText('edl_disp_motive'), value: (dispute.motive ?? '').trim().isEmpty ? reason : dispute.motive!.trim()),
        InspValueRow(label: inspText('edl_disp_category'), value: reason),
        InspValueRow(
            label: inspText('edl_disp_declared_by'),
            value: '${inspText(roleLabelKey(dispute.openedByRole))}${openedName.isEmpty ? '' : ' - $openedName'}'),
        InspValueRow(
            label: inspText('edl_disp_opened_at'),
            value: inspStamp(dispute.createdAt).isEmpty ? '-' : inspStamp(dispute.createdAt)),
        if (dispute.claimAmount != null)
          InspValueRow(
              key: const ValueKey('edl-disp-claim'), label: inspText('edl_disp_claim_amount'), value: _money(dispute.claimAmount)),
        InspValueRow(
          key: const ValueKey('edl-disp-deposit-row'),
          label: inspText('edl_disp_deposit'),
          value: dispute.hasDeposit ? _money(dispute.depositAmount) : inspText('edl_disp_no_deposit_title'),
        ),
        if (dispute.interventionRequestedAt != null)
          InspValueRow(
            label: inspText('edl_disp_intervention'),
            value: inspText(
                dispute.interventionRequestedByRole == roleHost ? 'edl_disp_intervention_by_host' : 'edl_disp_intervention_by_guest',
                {'date': inspStamp(dispute.interventionRequestedAt)}),
          ),
        if (status == 'closed')
          InspValueRow(label: inspText('edl_disp_outcome'), value: inspText(outcomeLabelKey(dispute.outcome))),
        const SizedBox(height: 8),
        Text(inspText('edl_disp_intermediary'), style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
      ]),
    );
  }

  Widget _photosAndStatements() {
    final declarations = disputeDeclarations(
      statements: dispute.statements,
      returnText: returnText,
      returnAuthorRole: returnAuthorRole,
      motive: dispute.motive,
    );
    return InspCard(
      title: inspText('edl_disp_photos_title'),
      subtitle: inspText('edl_disp_photos_hint'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(inspText('edl_disp_photos_departure', {'count': '${departurePhotos.length}'}), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspectionPhotoGallery(key: const ValueKey('edl-disp-departure-photos'), photos: departurePhotos, onOpen: onOpenPhotos),
        const SizedBox(height: 12),
        Text(inspText('edl_disp_photos_return', {'count': '${returnPhotos.length}'}), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspectionPhotoGallery(key: const ValueKey('edl-disp-return-photos'), photos: returnPhotos, onOpen: onOpenPhotos),
        const SizedBox(height: 14),
        Text(inspText('edl_disp_statements_title'), style: inspStyle(14, AppFont.semiBold)),
        const SizedBox(height: 6),
        if (declarations.returnText != null)
          _Declaration(
              role: returnAuthorRole ?? roleHost,
              name: _nameOf(returnAuthorRole ?? roleHost),
              at: returnAt,
              text: declarations.returnText,
              onOpenAttachment: onOpenPhotos),
        for (final item in declarations.items)
          _Declaration(
              key: ValueKey('edl-disp-statement-${item.id}'),
              role: item.role,
              name: _nameOf(item.role),
              at: item.createdAt,
              text: item.content,
              attachments: item.attachments,
              onOpenAttachment: onOpenPhotos),
        if (declarations.returnText == null && declarations.items.isEmpty)
          Text(inspText('edl_disp_no_statements'), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor)),
        if (dispute.canAddStatement && viewerRole != roleAdmin && statementForm != null) ...[
          const SizedBox(height: 10),
          statementForm!,
        ],
      ]),
    );
  }

  Widget _deposit(bool closed) {
    if (!dispute.hasDeposit) {
      return InspCard(
        key: const ValueKey('edl-disp-no-deposit'),
        title: inspText('edl_disp_no_deposit_title'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InspBanner(text: inspText('edl_disp_no_deposit_text'), tone: BadgeTone.success),
          const SizedBox(height: 6),
          Text(inspText('edl_disp_no_deposit_hint'), style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        ]),
      );
    }
    return InspCard(
      key: const ValueKey('edl-disp-deposit'),
      title: inspText('edl_disp_deposit_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(_money(dispute.depositAmount), style: inspStyle(20, AppFont.semiBold)),
        const SizedBox(height: 4),
        Text(inspText(closed ? 'edl_disp_deposit_decided' : 'edl_disp_deposit_held'),
            style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
      ]),
    );
  }

  Widget _decision() {
    final decision = dispute.decisions.isEmpty ? null : dispute.decisions.last;
    final agreement = dispute.amicableAgreement;
    final amicable = dispute.outcome == 'amicable' && dispute.closedByRole != roleAdmin;
    return InspCard(
      key: const ValueKey('edl-disp-decision'),
      title: inspText('edl_disp_decision_recorded'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InspBanner(
            tone: BadgeTone.success, title: inspText(outcomeLabelKey(dispute.outcome ?? decision?.outcome ?? decision?.type))),
        const SizedBox(height: 8),
        if (amicable) ...[
          InspValueRow(
              label: '${inspText('edl_role_host')}${(agreement.hostName ?? '').isEmpty ? '' : ' - ${agreement.hostName}'}',
              value: inspText('edl_disp_confirmed_on', {'date': inspStamp(agreement.hostConfirmedAt).isEmpty ? '-' : inspStamp(agreement.hostConfirmedAt)})),
          InspValueRow(
              label: '${inspText('edl_role_guest')}${(agreement.guestName ?? '').isEmpty ? '' : ' - ${agreement.guestName}'}',
              value: inspText('edl_disp_confirmed_on', {'date': inspStamp(agreement.guestConfirmedAt).isEmpty ? '-' : inspStamp(agreement.guestConfirmedAt)})),
        ],
        if (dispute.hasDeposit && dispute.depositRetainedAmount != null) ...[
          InspValueRow(label: inspText('edl_disp_deposit_retained'), value: _money(dispute.depositRetainedAmount)),
          InspValueRow(label: inspText('edl_disp_deposit_refund'), value: _money(dispute.depositRefundAmount)),
        ],
        if ((decision?.requestedAmount ?? 0) > 0)
          InspValueRow(label: inspText('edl_disp_requested_amount'), value: _money(decision!.requestedAmount)),
        if (dispute.closedAt != null) InspValueRow(label: inspText('edl_disp_closed_at'), value: inspStamp(dispute.closedAt)),
        if ((decision?.motive ?? '').trim().isNotEmpty)
          _Declaration(
              role: roleAdmin,
              name: '',
              at: decision!.createdAt,
              text: decision.motive,
              attachments: decision.attachments,
              onOpenAttachment: onOpenPhotos),
      ]),
    );
  }

  Widget _resolution(BuildContext context, PartyResolution view) {
    return InspCard(
      key: const ValueKey('edl-disp-resolve'),
      title: inspText('edl_disp_resolve_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (view.interventionAt != null)
          Text(
              inspText(view.interventionByRole == roleHost ? 'edl_disp_intervention_by_host' : 'edl_disp_intervention_by_guest',
                  {'date': inspStamp(view.interventionAt)}),
              style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        if (view.canPropose || view.canConfirm || view.amicableWaiting) ...[
          Text(inspText('edl_disp_resolve_intro'), style: inspStyle(13, AppFont.regular)),
          const SizedBox(height: 8),
        ],
        if (view.amicableWaiting)
          InspBanner(
            key: const ValueKey('edl-disp-amicable-waiting'),
            tone: BadgeTone.info,
            title: inspText('edl_disp_amicable_waiting'),
            text: view.amicableDeclaredAt == null
                ? ''
                : inspText('edl_disp_amicable_declared_at', {'date': inspStamp(view.amicableDeclaredAt)}),
          ),
        if (view.canConfirm) ...[
          InspBanner(key: const ValueKey('edl-disp-confirm-mention'), tone: BadgeTone.warning, text: inspText('edl_disp_confirm_mention')),
          const SizedBox(height: 8),
        ],
        if (view.canPropose)
          InspButton(
            key: const ValueKey('edl-disp-propose'),
            label: inspText('edl_disp_amicable_found'),
            loading: busy,
            onTap: busy || onPropose == null ? null : () => _amicableDialog(context, onPropose!),
          ),
        if (view.canConfirm)
          InspButton(
            key: const ValueKey('edl-disp-confirm'),
            label: inspText('edl_disp_confirm_amicable'),
            loading: busy,
            onTap: busy || onConfirm == null ? null : () => _amicableDialog(context, onConfirm!),
          ),
        if (view.canRequestIntervention) ...[
          const SizedBox(height: 8),
          InspButton(
            key: const ValueKey('edl-disp-intervention'),
            label: inspText('edl_disp_request_intervention'),
            primary: false,
            onTap: busy || onIntervention == null ? null : () => _interventionDialog(context, view),
          ),
        ],
        const SizedBox(height: 10),
        Text(inspText('edl_disp_resolve_footer'), style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        const SizedBox(height: 10),
        InspBanner(tone: BadgeTone.info, title: inspText('edl_disp_priority_title'), text: inspText('edl_disp_priority_text')),
      ]),
    );
  }

  Future<void> _amicableDialog(BuildContext context, Future<void> Function() action) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const ValueKey('edl-disp-amicable-dialog'),
        backgroundColor: appColors.white,
        title: Text(inspText('edl_disp_amicable_dialog_title'), style: inspStyle(16, AppFont.semiBold)),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(inspText('edl_disp_amicable_dialog_line1'), style: inspStyle(13, AppFont.regular)),
          const SizedBox(height: 8),
          Text(inspText('edl_disp_amicable_dialog_line2'), style: inspStyle(13, AppFont.regular)),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(inspText('edl_cancel'))),
          TextButton(
            key: const ValueKey('edl-disp-amicable-dialog-confirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(inspText('edl_disp_amicable_dialog_confirm')),
          ),
        ],
      ),
    );
    if (ok == true) await action();
  }

  Future<void> _interventionDialog(BuildContext context, PartyResolution view) async {
    final request = await showDialog<InterventionRequest>(
      context: context,
      builder: (_) => _InterventionDialog(
        canClaim: viewerRole == roleHost,
        amicableWaiting: view.amicableWaiting,
        currentClaim: dispute.claimAmount == null ? null : _money(dispute.claimAmount),
        currency: dispute.currency ?? '',
      ),
    );
    if (request != null) await onIntervention!(request);
  }
}

class _InterventionDialog extends StatefulWidget {
  const _InterventionDialog({required this.canClaim, required this.amicableWaiting, this.currentClaim, this.currency = ''});
  final bool canClaim;
  final bool amicableWaiting;
  final String? currentClaim;
  final String currency;

  @override
  State<_InterventionDialog> createState() => _InterventionDialogState();
}

class _InterventionDialogState extends State<_InterventionDialog> {
  final TextEditingController _comment = TextEditingController();
  final TextEditingController _claim = TextEditingController();
  String? _claimError;

  @override
  void dispose() {
    _comment.dispose();
    _claim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      key: const ValueKey('edl-disp-intervention-dialog'),
      backgroundColor: appColors.white,
      title: Text(inspText('edl_disp_request_intervention'), style: inspStyle(16, AppFont.semiBold)),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(inspText('edl_disp_intervention_dialog_text'), style: inspStyle(13, AppFont.regular)),
          if (widget.amicableWaiting) ...[
            const SizedBox(height: 6),
            Text(inspText('edl_disp_intervention_cancels_amicable'),
                style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
          ],
          const SizedBox(height: 10),
          Text(inspText('edl_disp_intervention_comment'), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 6),
          InspTextField(
            key: const ValueKey('edl-disp-intervention-comment'),
            controller: _comment,
            hint: '',
            maxLength: inspectionStatementMax,
          ),
          // R4: only the owner may enter a claimed amount.
          if (widget.canClaim) ...[
            const SizedBox(height: 10),
            Text(inspText('edl_claim_amount_label'), style: inspStyle(13, AppFont.semiBold)),
            const SizedBox(height: 6),
            InspTextField(
              key: const ValueKey('edl-disp-intervention-claim'),
              controller: _claim,
              hint: '0',
              maxLines: 1,
              counter: false,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              errorText: _claimError,
            ),
            const SizedBox(height: 4),
            Text(
              widget.currentClaim != null
                  ? inspText('edl_disp_claim_current', {'amount': widget.currentClaim!})
                  : inspText('edl_claim_amount_hint', {'currency': widget.currency}),
              style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor),
            ),
          ],
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(inspText('edl_cancel'))),
        TextButton(
          key: const ValueKey('edl-disp-intervention-send'),
          onPressed: () {
            final claim = widget.canClaim ? parseClaimAmount(_claim.text) : const ClaimAmount.empty();
            if (claim.invalid) {
              setState(() => _claimError = inspText('edl_err_claim_amount'));
              return;
            }
            Navigator.of(context).pop(InterventionRequest(comment: _comment.text.trim(), claimAmount: claim.value));
          },
          child: Text(inspText('edl_disp_request_intervention')),
        ),
      ],
    );
  }
}

class _Declaration extends StatelessWidget {
  const _Declaration({super.key, required this.role, required this.name, this.at, this.text, this.attachments = const [], this.onOpenAttachment});
  final String? role;
  final String name;
  final String? at;
  final String? text;
  final List<int> attachments;
  final void Function(List<int> ids, int index)? onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: appColors.customBorderColor.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text('${inspText(roleLabelKey(role))}${name.isEmpty ? '' : ' - $name'}', style: inspStyle(13, AppFont.semiBold)),
          ),
          if (at != null) Text(inspStamp(at), style: inspStyle(11, AppFont.regular, color: appColors.textfieldHintColor)),
        ]),
        if ((text ?? '').trim().isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(text!.trim(), style: inspStyle(13, AppFont.regular)),
        ],
        if (attachments.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (var i = 0; i < attachments.length; i++)
              ActionChip(
                avatar: Icon(Icons.attach_file, size: 16, color: appColors.primaryColor),
                label: Text(inspText('edl_attachment_n', {'index': '${i + 1}'}), style: inspStyle(12, AppFont.medium)),
                onPressed: onOpenAttachment == null ? null : () => onOpenAttachment!(attachments, i),
              ),
          ]),
        ],
      ]),
    );
  }
}
