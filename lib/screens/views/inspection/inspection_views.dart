import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';

// Pure views of the departure / return inspections (no controller, no
// network): the screens feed them with the server data and callbacks, the
// tests pump them directly. Texts follow the validated Web
// (GOZY-WEB/mobile_languages/web/{fr,en}.json); "check-in / check-out" is
// never shown.

/// Reusable status pill of a step (lists, detail): departure or return.
class InspectionStatusPill extends StatelessWidget {
  const InspectionStatusPill({super.key, required this.status, required this.type, this.hasDamage = false});
  final String? status;
  final String type;
  final bool hasDamage;

  @override
  Widget build(BuildContext context) {
    final badge = stepStatusBadge(status, type: type, hasDamage: hasDamage);
    return InspBadge(text: inspText(badge.textKey), tone: badge.tone);
  }
}

/// "Signature (validation de l'état des lieux …)": renter then owner, each
/// with "Validé le" followed by the date and time or "Validation en attente".
class InspectionSignatures extends StatelessWidget {
  const InspectionSignatures({super.key, required this.type, required this.rows});
  final String type;
  final List<ValidationRow> rows;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(inspText(type == inspectionTypeCheckin ? 'edl_signatures_departure' : 'edl_signatures_return'),
          style: inspStyle(13, AppFont.semiBold)),
      const SizedBox(height: 6),
      for (final row in rows)
        Padding(
          key: ValueKey('edl-sign-${row.role}'),
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(row.done ? Icons.check_circle : Icons.schedule,
                size: 18, color: row.done ? toneColor(BadgeTone.success) : appColors.textfieldHintColor),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                    inspText(row.role == roleGuest ? 'edl_sign_renter' : 'edl_sign_owner',
                        {'name': row.name.isEmpty ? '-' : row.name}),
                    style: inspStyle(13, AppFont.medium)),
                Text(
                    row.done
                        ? inspText('edl_validated_on', {'date': inspStamp(row.validatedAt)})
                        : inspText('edl_validation_pending'),
                    style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
              ]),
            ),
          ]),
        ),
    ]);
  }
}

/// Read-only gallery: tap opens the full screen viewer.
class InspectionPhotoGallery extends StatelessWidget {
  const InspectionPhotoGallery({super.key, required this.photos, this.onOpen});
  final List<InspectionPhotoItem> photos;
  final void Function(List<int> ids, int index)? onOpen;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return Text(inspText('edl_no_photos'), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor));
    }
    final ids = photos.map((p) => p.id).toList();
    return InspPhotoGrid(
      stored: photos,
      queued: const [],
      maxCount: photos.length,
      editable: false,
      onOpen: onOpen == null ? null : (index) => onOpen!(ids, index),
    );
  }
}

String _authorText(String role, String guestName, String hostName) => role == roleHost
    ? inspText('edl_author_owner', {'name': hostName.isEmpty ? '-' : hostName})
    : inspText('edl_author_renter', {'name': guestName.isEmpty ? '-' : guestName});

/// One block of the "États des lieux" screen: status, date, author, statement,
/// photos, evidence and the two validations. [action] = the viewer's button.
class InspectionBlockCard extends StatelessWidget {
  const InspectionBlockCard({
    super.key,
    required this.type,
    required this.record,
    this.guestName = '',
    this.hostName = '',
    this.place = '',
    this.action,
    this.onOpenPhotos,
  });
  final String type;
  final InspectionRecord? record;
  final String guestName;
  final String hostName;
  final String place;
  final Widget? action;
  final void Function(List<int> ids, int index)? onOpenPhotos;

  @override
  Widget build(BuildContext context) {
    final isCheckin = type == inspectionTypeCheckin;
    final r = record;
    final badge = blockBadge(r, type);
    final shownAt = r == null ? null : (isCheckin ? r.guestValidatedAt : r.hostValidatedAt) ?? r.updatedAt ?? r.createdAt;
    return InspCard(
      key: ValueKey('edl-block-$type'),
      title: inspText(isCheckin ? 'edl_block_departure_title' : 'edl_block_return_title'),
      trailing: InspBadge(text: inspText(badge.textKey), tone: badge.tone),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (r == null || r.isDraft)
          Text(inspText(isCheckin ? 'edl_block_departure_empty' : 'edl_block_return_empty'),
              style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor))
        else ...[
          InspValueRow(label: inspText('edl_row_date'), value: inspStamp(shownAt).isEmpty ? '-' : inspStamp(shownAt)),
          if (place.isNotEmpty) InspValueRow(label: inspText('edl_row_place'), value: place),
          InspValueRow(label: inspText('edl_row_author'), value: _authorText(r.declaredBy, guestName, hostName)),
          if (!isCheckin)
            InspValueRow(
              label: inspText('edl_row_damage'),
              value: inspText(r.hasDamage == true ? 'edl_damage_declared' : 'edl_damage_none_declared'),
              tone: r.hasDamage == true ? BadgeTone.danger : null,
            ),
          InspValueRow(label: inspText('edl_row_statement'), value: r.statement ?? inspText('edl_no_comment')),
          if (r.isChangesRequested && r.changeRequest != null)
            InspValueRow(
                label: inspText('edl_row_change_request'),
                value: (r.changeRequest!.comment ?? '').trim().isEmpty ? inspText('edl_no_comment') : r.changeRequest!.comment!),
          if (r.contest != null && (r.contest!.comment ?? '').trim().isNotEmpty)
            InspValueRow(
                label: inspText(r.declaredBy == roleHost ? 'edl_row_contest_renter' : 'edl_row_contest_owner'),
                value: r.contest!.comment!),
          // A return without damage shows no photo (only the "no damage" line).
          if (isCheckin || r.hasDamage == true || r.declarationPhotos.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(inspText('edl_photos_count', {'count': '${r.declarationPhotos.length}'}),
                style: inspStyle(13, AppFont.semiBold)),
            const SizedBox(height: 6),
            InspectionPhotoGallery(photos: r.declarationPhotos, onOpen: onOpenPhotos),
          ],
          if (r.evidencePhotos.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
                inspText(r.declaredBy == roleHost ? 'edl_evidence_count_renter' : 'edl_evidence_count_owner',
                    {'count': '${r.evidencePhotos.length}'}),
                style: inspStyle(13, AppFont.semiBold)),
            const SizedBox(height: 6),
            InspectionPhotoGallery(photos: r.evidencePhotos, onOpen: onOpenPhotos),
          ],
        ],
        const SizedBox(height: 12),
        InspectionSignatures(type: type, rows: validationRows(r, guestName: guestName, hostName: hostName)),
        if (action != null) ...[const SizedBox(height: 10), action!],
      ]),
    );
  }
}

/// "Suivi des états des lieux": departure, rental in progress, return.
class InspectionTrackingCard extends StatelessWidget {
  const InspectionTrackingCard({super.key, this.checkin, this.checkout, this.reservationCompleted = false});
  final InspectionRecord? checkin;
  final InspectionRecord? checkout;
  final bool reservationCompleted;

  @override
  Widget build(BuildContext context) {
    final steps = trackingSteps(checkin, checkout, reservationCompleted: reservationCompleted);
    return InspCard(
      title: inspText('edl_track_title'),
      child: Column(children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: steps[i].state == TrackState.done
                    ? toneColor(BadgeTone.success)
                    : (steps[i].state == TrackState.current ? appColors.primaryColor : appColors.customBorderColor),
                child: steps[i].state == TrackState.done
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : Text('${i + 1}', style: inspStyle(11, AppFont.semiBold, color: Colors.white)),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(inspText(steps[i].labelKey), style: inspStyle(13, AppFont.medium))),
              if (steps[i].key != 'rental')
                Text(
                    steps[i].at != null
                        ? inspStamp(steps[i].at)
                        : inspText(steps[i].state == TrackState.done ? 'edl_track_done' : 'edl_track_pending'),
                    style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
            ]),
          ),
      ]),
    );
  }
}

/// Small helper: the text of an error key, or null.
String? _err(FormErrors errors, String field) => errors[field] == null ? null : inspText(errors[field]!);

// ------------------------------------------------------------- departure

/// Departure declared by the renter: up to 8 photos and an optional comment.
/// [photos] is the photo grid (with the upload queue) built by the screen.
class CheckinDeclareForm extends StatefulWidget {
  const CheckinDeclareForm({
    super.key,
    required this.photos,
    required this.photoCount,
    required this.onSubmit,
    this.record,
    this.photoMin = 0,
    this.photoMax = 8,
    this.busy = false,
    this.editingSubmitted = false,
    this.onCancel,
  });
  final InspectionRecord? record;
  final Widget photos;
  final int photoCount;
  final int photoMin;
  final int photoMax;
  final bool busy;

  /// Correction of a version already sent (before the owner's answer).
  final bool editingSubmitted;
  final void Function(String comment) onSubmit;
  final VoidCallback? onCancel;

  @override
  State<CheckinDeclareForm> createState() => _CheckinDeclareFormState();
}

class _CheckinDeclareFormState extends State<CheckinDeclareForm> {
  late final TextEditingController _comment = TextEditingController(text: widget.record?.comment ?? '');
  FormErrors _errors = {};

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _submit() {
    final errors = validateCheckin(
        comment: _comment.text, photoCount: widget.photoCount, photoMin: widget.photoMin, photoMax: widget.photoMax);
    setState(() => _errors = errors);
    if (errors.isEmpty) widget.onSubmit(_comment.text);
  }

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (record != null && record.isChangesRequested)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InspBanner(
            key: const ValueKey('edl-changes-requested'),
            tone: BadgeTone.warning,
            title: inspText('edl_changes_requested_title'),
            text: (record.changeRequest?.comment ?? '').trim().isNotEmpty
                ? record.changeRequest!.comment!
                : inspText('edl_changes_requested_no_comment'),
          ),
        ),
      InspCard(
        title: inspText('edl_checkin_statement_title'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(inspText('edl_checkin_photos_title', {'max': '${widget.photoMax}'}), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 8),
          widget.photos,
          InspErrorText(_err(_errors, 'photos')),
          const SizedBox(height: 14),
          Text(inspText('edl_comment_optional'), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 6),
          InspTextField(
            key: const ValueKey('edl-checkin-comment'),
            controller: _comment,
            hint: inspText('edl_checkin_comment_placeholder'),
            maxLength: inspectionCommentMax,
            errorText: _err(_errors, 'comment'),
          ),
          const SizedBox(height: 12),
          InspButton(
            key: const ValueKey('edl-checkin-submit'),
            label: inspText(widget.editingSubmitted ? 'edl_save_modifications' : 'edl_validate_departure'),
            loading: widget.busy,
            onTap: widget.busy ? null : _submit,
          ),
          if (widget.onCancel != null) ...[
            const SizedBox(height: 8),
            InspButton(label: inspText('edl_cancel'), primary: false, onTap: widget.busy ? null : widget.onCancel),
          ],
          const SizedBox(height: 10),
          Text(inspText('edl_checkin_owner_must_validate'),
              style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        ]),
      ),
    ]);
  }
}

/// Departure seen by the owner: renter's photos and comment, then
/// "Oui, je valide" / "Demander une modification" (each only with its flag).
class CheckinReviewCard extends StatelessWidget {
  const CheckinReviewCard({
    super.key,
    required this.record,
    this.busy = false,
    this.onValidate,
    this.onRequestChanges,
    this.onOpenPhotos,
  });
  final InspectionRecord record;
  final bool busy;
  final VoidCallback? onValidate;
  final VoidCallback? onRequestChanges;
  final void Function(List<int> ids, int index)? onOpenPhotos;

  @override
  Widget build(BuildContext context) {
    return InspCard(
      title: inspText('edl_checkin_declaration'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InspectionPhotoGallery(photos: record.declarationPhotos, onOpen: onOpenPhotos),
        const SizedBox(height: 12),
        Text(inspText('edl_comment_title'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 4),
        Text(record.statement ?? inspText('edl_no_comment'), style: inspStyle(14, AppFont.regular)),
        const SizedBox(height: 12),
        InspBanner(text: inspText('edl_checkin_agree_question'), tone: BadgeTone.info),
        const SizedBox(height: 12),
        if (record.canValidate)
          InspButton(
              key: const ValueKey('edl-validate'),
              label: inspText('edl_yes_i_validate'),
              loading: busy,
              onTap: busy ? null : onValidate),
        if (record.canValidate && record.canRequestChanges) const SizedBox(height: 8),
        if (record.canRequestChanges)
          InspButton(
              key: const ValueKey('edl-request-changes'),
              label: inspText('edl_request_changes'),
              primary: false,
              onTap: busy ? null : onRequestChanges),
      ]),
    );
  }
}

// ---------------------------------------------------------------- return

enum CheckoutStep { question, noDamage, damage }

/// "Y a-t-il des dommages à déclarer sur le véhicule ?" (owner).
class CheckoutQuestionCard extends StatefulWidget {
  const CheckoutQuestionCard({super.key, required this.onContinue, this.initial, this.onCancel});
  final bool? initial;
  final ValueChanged<bool> onContinue;
  final VoidCallback? onCancel;

  @override
  State<CheckoutQuestionCard> createState() => _CheckoutQuestionCardState();
}

class _CheckoutQuestionCardState extends State<CheckoutQuestionCard> {
  late bool? _answer = widget.initial;
  String? _error;

  Widget _option(bool value) {
    final selected = _answer == value;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        selected: selected,
        button: true,
        child: InkWell(
          key: ValueKey(value ? 'edl-damage-yes' : 'edl-damage-no'),
          borderRadius: BorderRadius.circular(10),
          onTap: () => setState(() {
            _answer = value;
            _error = null;
          }),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: selected ? appColors.primaryColor : appColors.customBorderColor, width: selected ? 2 : 1),
            ),
            child: Row(children: [
              Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                  color: selected ? appColors.primaryColor : appColors.textfieldHintColor),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(inspText(value ? 'edl_damage_yes_option' : 'edl_damage_no_option'), style: inspStyle(14, AppFont.semiBold)),
                  Text(inspText(value ? 'edl_damage_yes_hint' : 'edl_damage_no_hint'),
                      style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InspCard(
      title: inspText('edl_return_card_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(inspText('edl_damage_question'), style: inspStyle(14, AppFont.semiBold)),
        const SizedBox(height: 10),
        _option(false),
        _option(true),
        InspErrorText(_error),
        const SizedBox(height: 6),
        Text(inspText('edl_checkout_owner_must_confirm'),
            style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        const SizedBox(height: 12),
        InspButton(
          key: const ValueKey('edl-continue'),
          label: inspText('edl_continue'),
          onTap: () {
            final answer = _answer;
            if (answer == null) {
              setState(() => _error = inspText(validateCheckout(hasDamage: null)['hasDamage']!));
              return;
            }
            widget.onContinue(answer);
          },
        ),
        if (widget.onCancel != null) ...[
          const SizedBox(height: 8),
          InspButton(label: inspText('edl_cancel'), primary: false, onTap: widget.onCancel),
        ],
      ]),
    );
  }
}

/// Return without damage (owner): no photo at all, optional comment.
class CheckoutNoDamageForm extends StatefulWidget {
  const CheckoutNoDamageForm({
    super.key,
    required this.onSubmit,
    required this.onChangeAnswer,
    this.initialComment = '',
    this.storedDamagePhotos = 0,
    this.busy = false,
  });
  final String initialComment;

  /// Damage photos of a previous answer: they will be removed first.
  final int storedDamagePhotos;
  final bool busy;
  final ValueChanged<String> onSubmit;
  final VoidCallback onChangeAnswer;

  @override
  State<CheckoutNoDamageForm> createState() => _CheckoutNoDamageFormState();
}

class _CheckoutNoDamageFormState extends State<CheckoutNoDamageForm> {
  late final TextEditingController _comment = TextEditingController(text: widget.initialComment);
  FormErrors _errors = {};

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InspCard(
      title: inspText('edl_no_damage_card_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(inspText('edl_no_damage_hint'), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor)),
        if (widget.storedDamagePhotos > 0) ...[
          const SizedBox(height: 10),
          InspBanner(text: inspText('edl_damage_photos_will_be_removed'), tone: BadgeTone.warning),
        ],
        const SizedBox(height: 12),
        Text(inspText('edl_comment_optional'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspTextField(
          key: const ValueKey('edl-no-damage-comment'),
          controller: _comment,
          hint: inspText('edl_no_damage_placeholder'),
          maxLength: inspectionCommentMax,
          errorText: _err(_errors, 'comment'),
        ),
        const SizedBox(height: 12),
        InspButton(
          key: const ValueKey('edl-submit-no-damage'),
          label: inspText('edl_validate_no_damage'),
          loading: widget.busy,
          onTap: widget.busy
              ? null
              : () {
                  final errors = validateCheckout(hasDamage: false, comment: _comment.text);
                  setState(() => _errors = errors);
                  if (errors.isEmpty) widget.onSubmit(_comment.text);
                },
        ),
        const SizedBox(height: 8),
        InspButton(label: inspText('edl_change_answer'), primary: false, onTap: widget.busy ? null : widget.onChangeAnswer),
      ]),
    );
  }
}

/// Values of the damage declaration.
class DamageDeclaration {
  const DamageDeclaration({required this.description, required this.claim});
  final String description;
  final String claim;
}

/// Return with damage (owner): mandatory description, damage photos, optional
/// claimed amount (the owner only, R4).
class CheckoutDamageForm extends StatefulWidget {
  const CheckoutDamageForm({
    super.key,
    required this.photos,
    required this.photoCount,
    required this.onSubmit,
    required this.onChangeAnswer,
    this.initialDescription = '',
    this.initialClaim = '',
    this.currency = '',
    this.damagePhotoMin = 0,
    this.photoMax = 8,
    this.busy = false,
  });
  final Widget photos;
  final int photoCount;
  final String initialDescription;
  final String initialClaim;
  final String currency;
  final int damagePhotoMin;
  final int photoMax;
  final bool busy;
  final ValueChanged<DamageDeclaration> onSubmit;
  final VoidCallback onChangeAnswer;

  @override
  State<CheckoutDamageForm> createState() => _CheckoutDamageFormState();
}

class _CheckoutDamageFormState extends State<CheckoutDamageForm> {
  late final TextEditingController _description = TextEditingController(text: widget.initialDescription);
  late final TextEditingController _claim = TextEditingController(text: widget.initialClaim);
  FormErrors _errors = {};

  @override
  void dispose() {
    _description.dispose();
    _claim.dispose();
    super.dispose();
  }

  void _submit() {
    final errors = validateCheckout(
      hasDamage: true,
      description: _description.text,
      photoCount: widget.photoCount,
      damagePhotoMin: widget.damagePhotoMin,
      photoMax: widget.photoMax,
      claim: _claim.text,
    );
    setState(() => _errors = errors);
    if (errors.isEmpty) widget.onSubmit(DamageDeclaration(description: _description.text, claim: _claim.text));
  }

  @override
  Widget build(BuildContext context) {
    return InspCard(
      title: inspText('edl_damage_describe_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(inspText('edl_description_required'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspTextField(
          key: const ValueKey('edl-damage-description'),
          controller: _description,
          hint: inspText('edl_damage_description_placeholder'),
          maxLength: inspectionDescriptionMax,
          errorText: _err(_errors, 'description'),
        ),
        const SizedBox(height: 12),
        Text(inspText('edl_damage_photos_title'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 8),
        widget.photos,
        InspErrorText(_err(_errors, 'photos')),
        const SizedBox(height: 12),
        Text(inspText('edl_claim_amount_label'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspTextField(
          key: const ValueKey('edl-claim'),
          controller: _claim,
          hint: '0',
          maxLines: 1,
          counter: false,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          errorText: _err(_errors, 'claim'),
        ),
        const SizedBox(height: 4),
        Text(inspText('edl_claim_amount_hint', {'currency': widget.currency}),
            style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        const SizedBox(height: 12),
        InspButton(
          key: const ValueKey('edl-declare-damage'),
          label: inspText('edl_declare_damage'),
          loading: widget.busy,
          onTap: widget.busy ? null : _submit,
        ),
        const SizedBox(height: 8),
        InspButton(label: inspText('edl_change_answer'), primary: false, onTap: widget.busy ? null : widget.onChangeAnswer),
        const SizedBox(height: 10),
        InspBanner(text: inspText('edl_damage_opens_dispute'), tone: BadgeTone.info),
      ]),
    );
  }
}

/// Return seen by the party that did not declare it (the renter since R4):
/// the declaration, then "Oui, je valide" / contest (each with its flag).
class CheckoutReviewCard extends StatelessWidget {
  const CheckoutReviewCard({
    super.key,
    required this.record,
    this.disputeActive = false,
    this.busy = false,
    this.onValidate,
    this.onContest,
    this.onOpenPhotos,
  });
  final InspectionRecord record;
  final bool disputeActive;
  final bool busy;
  final VoidCallback? onValidate;
  final VoidCallback? onContest;
  final void Function(List<int> ids, int index)? onOpenPhotos;

  @override
  Widget build(BuildContext context) {
    final byOwner = record.declaredBy == roleHost;
    final damage = record.hasDamage == true;
    return InspCard(
      title: inspText(byOwner ? 'edl_return_declared_by_owner' : 'edl_return_declared_by_renter'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InspBanner(
          key: ValueKey(damage ? 'edl-review-damage' : 'edl-review-no-damage'),
          tone: damage ? BadgeTone.danger : BadgeTone.success,
          title: inspText(damage
              ? (byOwner ? 'edl_owner_declares_damage' : 'edl_renter_declares_damage')
              : 'edl_banner_no_damage_title'),
        ),
        const SizedBox(height: 12),
        Text(inspText(damage ? 'edl_damage_description_title' : 'edl_comment_title'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 4),
        Text(record.statement ?? inspText('edl_no_comment'), style: inspStyle(14, AppFont.regular)),
        if (damage) ...[
          const SizedBox(height: 12),
          Text(inspText('edl_damage_photos_title'), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 6),
          InspectionPhotoGallery(photos: record.declarationPhotos, onOpen: onOpenPhotos),
        ],
        if (damage && disputeActive) ...[
          const SizedBox(height: 12),
          InspBanner(text: inspText('edl_review_damage_dispute_open'), tone: BadgeTone.warning),
        ],
        const SizedBox(height: 12),
        InspBanner(text: inspText('edl_checkout_agree_question'), tone: BadgeTone.info),
        const SizedBox(height: 12),
        if (record.canValidate)
          InspButton(
              key: const ValueKey('edl-validate'),
              label: inspText('edl_yes_i_validate'),
              loading: busy,
              onTap: busy ? null : onValidate),
        if (record.canValidate && record.canContest) const SizedBox(height: 8),
        if (record.canContest)
          InspButton(
              key: const ValueKey('edl-contest'),
              label: inspText('edl_contest_return'),
              primary: false,
              danger: true,
              onTap: busy ? null : onContest),
        if (record.canContest) ...[
          const SizedBox(height: 8),
          Text(inspText('edl_contest_info'), style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        ],
      ]),
    );
  }
}

/// Contest of the return: mandatory motive, optional evidence photos, never
/// an amount.
class ContestForm extends StatefulWidget {
  const ContestForm({
    super.key,
    required this.record,
    required this.onSubmit,
    required this.onBack,
    this.photos,
    this.disputeActive = false,
    this.busy = false,
  });
  final InspectionRecord record;

  /// Evidence photo grid (null when the server does not allow evidence).
  final Widget? photos;
  final bool disputeActive;
  final bool busy;
  final ValueChanged<String> onSubmit;
  final VoidCallback onBack;

  @override
  State<ContestForm> createState() => _ContestFormState();
}

class _ContestFormState extends State<ContestForm> {
  final TextEditingController _motive = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _motive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final byOwner = widget.record.declaredBy == roleHost;
    return InspCard(
      title: inspText('edl_contest_card_title'),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InspBanner(
          tone: BadgeTone.warning,
          text: inspText(widget.record.hasDamage == true
              ? (byOwner ? 'edl_contest_damage_declared' : 'edl_contest_damage_declared_renter')
              : (byOwner ? 'edl_contest_undeclared_damage' : 'edl_contest_undeclared_damage_renter')),
        ),
        if (widget.photos != null) ...[
          const SizedBox(height: 12),
          Text(inspText(byOwner ? 'edl_evidence_title_renter' : 'edl_evidence_title_owner'), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 8),
          widget.photos!,
          const SizedBox(height: 4),
          Text(inspText('edl_evidence_optional'), style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        ],
        const SizedBox(height: 12),
        Text(inspText('edl_description_required'), style: inspStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        InspTextField(
          key: const ValueKey('edl-contest-motive'),
          controller: _motive,
          hint: inspText('edl_contest_placeholder'),
          maxLength: inspectionCommentMax,
          errorText: _error,
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
        const SizedBox(height: 8),
        Text(inspText(widget.disputeActive ? 'edl_contest_joins_dispute' : 'edl_contest_will_open'),
            style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor)),
        const SizedBox(height: 12),
        InspButton(
          key: const ValueKey('edl-send-contest'),
          label: inspText('edl_contest_return'),
          danger: true,
          loading: widget.busy,
          onTap: widget.busy
              ? null
              : () {
                  final error = validateContest(_motive.text);
                  setState(() => _error = error == null ? null : inspText(error));
                  if (error == null) widget.onSubmit(_motive.text.trim());
                },
        ),
        const SizedBox(height: 8),
        InspButton(label: inspText('edl_back'), primary: false, onTap: widget.busy ? null : widget.onBack),
      ]),
    );
  }
}

// --------------------------------------------------------------- history

/// "Historique": who did what and when (getInspectionHistory).
class InspectionHistoryList extends StatelessWidget {
  const InspectionHistoryList({super.key, required this.entries});
  final List<InspectionHistoryEntry> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Text(inspText('edl_history_empty'), style: inspStyle(13, AppFont.regular, color: appColors.textfieldHintColor));
    }
    // Most recent first.
    final rows = entries.reversed.toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final entry in rows)
        Padding(
          key: ValueKey('edl-history-${entry.id}'),
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.history, size: 16, color: appColors.textfieldHintColor),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  [
                    inspText(historyActionKey(entry.action, inspectionType: entry.inspectionType)),
                    if (historyScopeKey(entry) != null) inspText(historyScopeKey(entry)!),
                  ].join(' · '),
                  style: inspStyle(13, AppFont.medium),
                ),
                Text(
                  [
                    '${inspText(roleLabelKey(entry.actorRole))}${(entry.actorName ?? '').trim().isEmpty ? '' : ' - ${entry.actorName!.trim()}'}',
                    inspStamp(entry.createdAt),
                  ].where((part) => part.isNotEmpty).join(' · '),
                  style: inspStyle(12, AppFont.regular, color: appColors.textfieldHintColor),
                ),
                if ((entry.comment ?? '').trim().isNotEmpty)
                  Text(entry.comment!.trim(), style: inspStyle(12, AppFont.regular)),
              ]),
            ),
          ]),
        ),
    ]);
  }
}
