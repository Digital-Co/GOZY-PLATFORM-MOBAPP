import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/kyc/kyc_file_service.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

/// Sends one document: the screen runs the workflow and reloads the overview.
typedef KycSaveDocument = Future<KycActionResult> Function(
  KycRequirementInfo item,
  KycPickedFile? file,
  String? expiresAt,
  String? customLabel, {
  String? documentNumber,
  String? birthDate,
});

/// Sends only the date of birth (`saveBirthDate`) or only the licence number (`saveLicenseNumber`).
typedef KycSaveField = Future<KycActionResult> Function(String? value);

/// Opens the date of birth chooser (initial, first, last); returns the chosen day. Faked in tests.
typedef KycBirthDatePicker = Future<DateTime?> Function(BuildContext context, DateTime initial, DateTime first, DateTime last);

Future<DateTime?> defaultKycBirthDatePicker(BuildContext context, DateTime initial, DateTime first, DateTime last) {
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: first,
    lastDate: last,
    initialDatePickerMode: DatePickerMode.year,
  );
}

/// Opens a date chooser; returns the chosen calendar day. Faked in tests.
typedef KycDatePicker = Future<DateTime?> Function(BuildContext context, DateTime first, DateTime last);

/// Asks where the document comes from. Faked in tests.
typedef KycSourceChooser = Future<KycPickSource?> Function(BuildContext context);

Future<KycPickSource?> defaultKycSourceChooser(BuildContext context) {
  Widget option(BuildContext sheet, KycPickSource source, IconData icon, String key) => InkWell(
        key: ValueKey('kyc-source-${source.name}'),
        onTap: () => Navigator.of(sheet).pop(source),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kycMinTouch),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(children: [
              Icon(icon, color: OrpColors.accent),
              const SizedBox(width: 14),
              Expanded(child: Text(kycText(key), style: orpStyle(15, AppFont.semiBold))),
            ]),
          ),
        ),
      );
  return showModalBottomSheet<KycPickSource>(
    context: context,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(kycText('kyc_source_title'), style: orpStyle(16, AppFont.bold)),
          ),
        ),
        option(sheet, KycPickSource.photos, Icons.photo_library_outlined, 'kyc_source_photos'),
        option(sheet, KycPickSource.files, Icons.folder_open, 'kyc_source_files'),
      ]),
    ),
  );
}

Future<DateTime?> defaultKycDatePicker(BuildContext context, DateTime first, DateTime last) {
  return showDatePicker(context: context, initialDate: first, firstDate: first, lastDate: last);
}

/// One document slot of a requirement (renter, owner or vehicle): status, preview,
/// refusal reason, and the form to add or replace the file.
///
/// Nothing here computes a status: `item.displayStatus` and the document fields
/// are the server's. The old document stays valid while a replacement is waiting.
class KycDocumentCard extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  KycDocumentCard({
    super.key,
    required this.item,
    required this.onSave,
    required this.picker,
    required this.previewLoader,
    this.datePicker = defaultKycDatePicker,
    this.birthDatePicker = defaultKycBirthDatePicker,
    this.sourceChooser = defaultKycSourceChooser,
    this.onSaveBirthDate,
    this.onSaveNumber,
    this.disabled = false,
    this.compact = false,
    this.vehicle = false,
    DateTime Function()? clock,
  }) : clock = clock ?? DateTime.now;

  final KycRequirementInfo item;
  final KycSaveDocument onSave;
  final KycFilePicker picker;
  final KycPreviewLoader previewLoader;
  final KycDatePicker datePicker;
  final KycBirthDatePicker birthDatePicker;
  final KycSourceChooser sourceChooser;

  /// Identity document on file without a date of birth: sends the date alone.
  final KycSaveField? onSaveBirthDate;

  /// Licence on file without its number: sends the number alone.
  final KycSaveField? onSaveNumber;

  /// Another card (or the screen) is working: the card does not react.
  final bool disabled;
  final bool compact;

  /// Vehicle badges read "Valid" instead of "Approved".
  final bool vehicle;
  final DateTime Function() clock;

  @override
  State<KycDocumentCard> createState() => _KycDocumentCardState();
}

class _KycDocumentCardState extends State<KycDocumentCard> {
  bool _open = false;
  bool _busy = false;
  KycPickedFile? _file;
  String? _expiresAt;
  final TextEditingController _label = TextEditingController();
  late final TextEditingController _number = TextEditingController(text: widget.item.document?.documentNumber ?? '');
  String? _birthDate;
  KycFormErrors _errors = const KycFormErrors();
  String? _message;
  bool _justSaved = false;

  /// Text shown after a success: a document sent, or a date / number saved alone.
  String _savedKey = 'kyc_saved';

  @override
  void dispose() {
    // Identity pictures must not stay on the phone: remove the chosen file and the chooser's cache.
    final file = _file;
    final picker = widget.picker;
    if (file != null) unawaited(picker.discard(file));
    unawaited(picker.clearTemporary());
    _label.dispose();
    _number.dispose();
    super.dispose();
  }

  /// Forgets the chosen file and removes its temporary copies.
  void _dropFile() {
    final file = _file;
    _file = null;
    if (file != null) unawaited(widget.picker.discard(file));
  }

  KycRequirementInfo get item => widget.item;
  bool get _replacing => kycIsReplacement(item);
  bool get _showForm => !_replacing || _open;
  bool get _locked => _busy || widget.disabled;
  bool get _isLicence => item.typeCode == kycLicenceTypeCode;
  bool get _isIdentity => item.typeCode == kycIdentityTypeCode;

  /// Licence on file without its number: the number alone is asked, the document stays as it is.
  bool get _needsNumber => _isLicence && (item.document?.needsNumber ?? false) && widget.onSaveNumber != null;

  /// Identity document on file without a date of birth: the date alone is asked, the document stays as it is.
  bool get _needsBirthDate => _isIdentity && (item.document?.needsBirthDate ?? false) && widget.onSaveBirthDate != null;

  /// Date shown in the form: the one chosen, else the one on file (a replacement keeps the holder).
  String? get _birthValue => _birthDate ?? item.document?.birthDate;

  void _reset() {
    _dropFile();
    _expiresAt = null;
    _birthDate = null;
    _label.clear();
    _number.text = item.document?.documentNumber ?? '';
    _errors = const KycFormErrors();
    _message = null;
    _open = false;
  }

  Future<void> _pickFile() async {
    if (_locked) return;
    final source = await widget.sourceChooser(context);
    if (!mounted || source == null) return;
    try {
      final picked = await widget.picker.pick(source: source);
      if (!mounted || picked == null) return;
      setState(() {
        _dropFile(); // the file replaced by this choice
        _file = picked;
        _errors = _errors.copyWith(file: () => null);
        _message = null;
      });
    } on KycFileException catch (e) {
      if (!mounted) return;
      setState(() {
        _dropFile();
        _errors = _errors.copyWith(file: () => kycFileErrorKey(e.error));
      });
    }
  }

  Future<void> _pickDate() async {
    if (_locked) return;
    final today = widget.clock();
    final first = DateTime(today.year, today.month, today.day);
    final picked = await widget.datePicker(context, first, DateTime(first.year + 50, 12, 31));
    if (!mounted || picked == null) return;
    setState(() {
      _expiresAt = kycIsoDay(picked);
      _errors = _errors.copyWith(expiry: () => null);
    });
  }

  Future<void> _pickBirthDate() async {
    if (_locked) return;
    final now = widget.clock();
    final today = DateTime(now.year, now.month, now.day);
    final first = DateTime(1900, 1, 1);
    final current = parseKycDay(_birthValue);
    final initial = current ?? DateTime(today.year - 18, today.month, today.day.clamp(1, 28));
    final picked = await widget.birthDatePicker(context, initial.isAfter(today) ? today : initial, first, today);
    if (!mounted || picked == null) return;
    setState(() {
      _birthDate = kycIsoDay(picked);
      _errors = _errors.copyWith(birthDate: () => null);
      _message = null;
    });
  }

  /// Saves the date of birth or the licence number alone (document already on file).
  Future<void> _saveField(KycSaveField save, String? value) async {
    if (_locked) return;
    setState(() {
      _busy = true;
      _message = null;
      _justSaved = false;
    });
    KycActionResult result;
    try {
      result = await save(value);
    } catch (_) {
      result = const KycActionResult.failed(KycFailure('kyc_error_upload'));
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (result.ok) {
        _birthDate = null;
        _errors = const KycFormErrors();
        _justSaved = true;
        _savedKey = 'kyc_field_saved';
      } else if (result.formErrors != null) {
        _errors = result.formErrors!;
      } else if (result.failure != null) {
        _applyFailure(result.failure!);
      }
    });
  }

  void _applyFailure(KycFailure failure) {
    switch (failure.field) {
      case 'file':
        _errors = _errors.copyWith(file: () => failure.textKey);
      case 'number':
        _errors = _errors.copyWith(number: () => failure.textKey);
      case 'birthDate':
        _errors = _errors.copyWith(birthDate: () => failure.textKey);
      case 'expiry':
        _errors = _errors.copyWith(expiry: () => failure.textKey);
      case 'label':
        _errors = _errors.copyWith(label: () => failure.textKey);
      default:
        _message = kycFailureText(failure);
    }
  }

  Future<void> _submit() async {
    if (_locked) return;
    setState(() {
      _busy = true;
      _message = null;
      _justSaved = false;
    });
    KycActionResult result;
    try {
      result = await widget.onSave(
        item,
        _file,
        _expiresAt,
        _label.text,
        documentNumber: _isLicence ? _number.text : null,
        birthDate: _isIdentity ? _birthValue : null,
      );
    } catch (_) {
      result = const KycActionResult.failed(KycFailure('kyc_error_upload'));
    }
    // After a send (success or failure) the file has done its job: remove it and the chooser cache.
    // A form refused before any send keeps its file.
    final sent = result.ok || result.failure != null;
    if (sent) unawaited(widget.picker.clearTemporary());
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (sent) _dropFile();
      if (result.ok) {
        _reset();
        _justSaved = true;
        _savedKey = 'kyc_saved';
      } else if (result.formErrors != null) {
        _errors = result.formErrors!;
      } else if (result.failure != null) {
        _applyFailure(result.failure!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final document = item.document;
    final type = item.typeCode;
    final title = kycCustomTitle(item) ?? kycText(kycTypeKey(type));
    final badge = kycBadge(item.displayStatus, daysLeft: document?.daysLeft, vehicle: widget.vehicle);
    final notice = kycExpiryNotice(type, document);
    final locale = kycLocale();
    final noticeTone = notice?.kind == KycNoticeKind.expired ? KycTone.danger : KycTone.warning;

    return OrpCard(
      key: ValueKey('kyc-card-$type'),
      padding: EdgeInsets.all(widget.compact ? 12 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: title, style: orpStyle(15, AppFont.bold)),
              if (item.isRequired) TextSpan(text: ' *', style: orpStyle(15, AppFont.bold, color: OrpColors.bad)),
            ]),
            semanticsLabel: item.isRequired ? '$title, ${kycText('kyc_required')}' : title,
          ),
          if (!item.isRequired)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(kycText('kyc_optional'), style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
            ),
          const SizedBox(height: 4),
          Text(kycText(kycTypeHintKey(type)), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted, height: 1.3)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, children: [KycBadge(badge: badge)]),
          if (document != null) ...[
            const SizedBox(height: 10),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              KycDocumentPreview(document: document, loader: widget.previewLoader),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (_isLicence && (document.documentNumber ?? '').isNotEmpty)
                    Text(
                      '${kycText('kyc_licence_number')} : ${document.documentNumber}',
                      key: const ValueKey('kyc-number-meta'),
                      style: orpStyle(13, AppFont.regular),
                    ),
                  if (_isIdentity && (document.birthDate ?? '').isNotEmpty)
                    Text(
                      '${kycText('kyc_birth_date')} : ${kycDisplayDate(document.birthDate, locale)}',
                      key: const ValueKey('kyc-birth-meta'),
                      style: orpStyle(13, AppFont.regular),
                    ),
                  if (document.expiresAt != null)
                    Text(
                      '${kycText('kyc_expiry_date')} : ${kycDisplayDate(document.expiresAt, locale)}',
                      style: orpStyle(13, AppFont.regular),
                    ),
                  if (notice != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(kycToneIcon(noticeTone), size: 15, color: kycToneColor(noticeTone)),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            () {
                              final text = kycNoticeText(notice, locale);
                              return kycText(text.key, text.params);
                            }(),
                            key: const ValueKey('kyc-expiry-notice'),
                            style: orpStyle(12.5, AppFont.semiBold, color: kycToneColor(noticeTone)),
                          ),
                        ),
                      ]),
                    ),
                ]),
              ),
            ]),
          ],
          if (_needsBirthDate && !_showForm) ...[
            const SizedBox(height: 10),
            _fieldOnly(
              noteKey: 'kyc_birth_date_missing',
              field: _birthField(),
              buttonKey: 'kyc-save-birth',
              onTap: () => _saveField(widget.onSaveBirthDate!, _birthValue),
            ),
          ],
          if (_needsNumber && !_showForm) ...[
            const SizedBox(height: 10),
            _fieldOnly(
              noteKey: 'kyc_licence_number_missing',
              field: _numberField(),
              buttonKey: 'kyc-save-number',
              onTap: () => _saveField(widget.onSaveNumber!, _number.text),
            ),
          ],
          if (document != null && document.isRejected) ...[
            const SizedBox(height: 10),
            KycRejectionNote(document: document),
          ],
          if (kycReplacementRefused(item)) ...[
            const SizedBox(height: 10),
            Text(kycText('kyc_replacement_refused'),
                key: const ValueKey('kyc-replacement-refused'), style: orpStyle(12.5, AppFont.semiBold, color: OrpColors.bad)),
            const SizedBox(height: 6),
            KycRejectionNote(document: item.replacement!),
          ],
          if (kycHasPendingReplacement(item)) ...[
            const SizedBox(height: 10),
            Text(kycText('kyc_replacement_pending'),
                key: const ValueKey('kyc-replacement-pending'), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
          ],
          if (_justSaved && !_open) ...[
            const SizedBox(height: 10),
            Text(kycText(_savedKey), key: const ValueKey('kyc-saved'), style: orpStyle(12.5, AppFont.semiBold, color: OrpColors.good)),
          ],
          if (_replacing && !_open) ...[
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: KycButton(
                key: ValueKey('kyc-action-$type'),
                label: kycText(kycReplaceIsPrimary(item) ? 'kyc_replace_refused' : 'kyc_replace'),
                icon: Icons.swap_horiz,
                filled: kycReplaceIsPrimary(item),
                onTap: widget.disabled ? null : () => setState(() => _open = true),
              ),
            ),
          ],
          if (_showForm) ...[
            const SizedBox(height: 12),
            AbsorbPointer(absorbing: _locked, child: _form()),
          ],
        ],
      ),
    );
  }

  Widget _form() {
    final type = item.typeCode;
    final expiryMode = item.expiryMode;
    final mode = const ['required', 'optional', 'none'].contains(expiryMode) ? expiryMode! : 'optional';
    final needsLabel = type == 'other' && !_replacing;
    final locale = kycLocale();
    return Column(
      key: ValueKey('kyc-form-$type'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_replacing && item.document?.isApproved == true && !kycHasPendingReplacement(item))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(kycText('kyc_replace_keeps_old'),
                key: const ValueKey('kyc-keeps-old'), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
          ),
        if (needsLabel) ...[
          Text.rich(TextSpan(children: [
            TextSpan(text: kycText('kyc_other_label'), style: orpStyle(13, AppFont.semiBold)),
            TextSpan(text: ' *', style: orpStyle(13, AppFont.bold, color: OrpColors.bad)),
          ])),
          const SizedBox(height: 4),
          TextField(
            key: ValueKey('kyc-label-$type'),
            controller: _label,
            maxLength: 100,
            enabled: !_locked,
            style: orpStyle(14, AppFont.regular),
            decoration: _decoration(error: _errors.label),
          ),
          if (_errors.label != null) _error(_errors.label!, 'kyc-label-error'),
          const SizedBox(height: 6),
        ],
        Text(kycText(_replacing ? 'kyc_choose_new_file' : 'kyc_choose_file'), style: orpStyle(13, AppFont.semiBold)),
        const SizedBox(height: 6),
        KycButton(
          key: ValueKey('kyc-pick-$type'),
          label: _file == null ? kycText('kyc_choose_file') : _file!.name,
          icon: Icons.upload_file,
          onTap: _locked ? null : _pickFile,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(kycText('kyc_formats'), style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
        ),
        if (_errors.file != null) _error(_errors.file!, 'kyc-file-error'),
        if (_isLicence) ...[const SizedBox(height: 12), _numberField()],
        if (_isIdentity) ...[const SizedBox(height: 12), _birthField()],
        const SizedBox(height: 12),
        if (mode != 'none') ...[
          Text.rich(TextSpan(children: [
            TextSpan(text: kycText('kyc_expiry_date'), style: orpStyle(13, AppFont.semiBold)),
            if (mode == 'required')
              TextSpan(text: ' *', style: orpStyle(13, AppFont.bold, color: OrpColors.bad))
            else
              TextSpan(text: '  ${kycText('kyc_optional')}', style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
          ])),
          const SizedBox(height: 6),
          KycButton(
            key: ValueKey('kyc-date-$type'),
            label: _expiresAt == null ? kycText('kyc_expiry_placeholder') : kycDisplayDate(_expiresAt, locale),
            icon: Icons.calendar_today_outlined,
            onTap: _locked ? null : _pickDate,
          ),
          if (_errors.expiry != null) _error(_errors.expiry!, 'kyc-expiry-error'),
        ] else
          Text(kycText('kyc_no_expiry_needed'), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
        if (_message != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(_message!, key: const ValueKey('kyc-form-message'), style: orpStyle(13, AppFont.semiBold, color: OrpColors.bad)),
          ),
        ],
        const SizedBox(height: 14),
        Wrap(spacing: 10, runSpacing: 8, children: [
          KycButton(
            key: ValueKey('kyc-save-$type'),
            label: kycText(_busy ? 'kyc_sending' : 'kyc_send'),
            filled: true,
            busy: _busy,
            onTap: _locked ? null : _submit,
          ),
          if (_replacing)
            KycButton(
              key: ValueKey('kyc-cancel-$type'),
              label: kycText('kyc_cancel'),
              onTap: _locked ? null : () => setState(_reset),
            ),
        ]),
      ],
    );
  }

  Widget _requiredLabel(String key) => Text.rich(TextSpan(children: [
        TextSpan(text: kycText(key), style: orpStyle(13, AppFont.semiBold)),
        TextSpan(text: ' *', style: orpStyle(13, AppFont.bold, color: OrpColors.bad)),
      ]));

  Widget _numberField() => Column(
        key: ValueKey('kyc-number-field-${item.typeCode}'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _requiredLabel('kyc_licence_number'),
          const SizedBox(height: 4),
          TextField(
            key: ValueKey('kyc-number-${item.typeCode}'),
            controller: _number,
            maxLength: 30,
            enabled: !_locked,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            style: orpStyle(14, AppFont.regular),
            decoration: _decoration(error: _errors.number),
            onChanged: (_) {
              if (_errors.number != null) setState(() => _errors = _errors.copyWith(number: () => null));
            },
          ),
          if (_errors.number != null) _error(_errors.number!, 'kyc-number-error'),
        ],
      );

  Widget _birthField() {
    final value = _birthValue;
    return Column(
      key: ValueKey('kyc-birth-field-${item.typeCode}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _requiredLabel('kyc_birth_date'),
        const SizedBox(height: 6),
        KycButton(
          key: ValueKey('kyc-birth-${item.typeCode}'),
          label: (value ?? '').isEmpty ? kycText('kyc_birth_date_placeholder') : kycDisplayDate(value, kycLocale()),
          icon: Icons.cake_outlined,
          onTap: _locked ? null : _pickBirthDate,
        ),
        if (_errors.birthDate != null) _error(_errors.birthDate!, 'kyc-birth-error'),
      ],
    );
  }

  /// The date of birth or the licence number alone, for a document already on file.
  Widget _fieldOnly({required String noteKey, required Widget field, required String buttonKey, required VoidCallback onTap}) {
    return AbsorbPointer(
      absorbing: _locked,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(kycText(noteKey), key: ValueKey('$buttonKey-note'), style: orpStyle(12.5, AppFont.semiBold, color: kycToneColor(KycTone.warning))),
        const SizedBox(height: 8),
        field,
        if (_message != null && !_showForm) ...[
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(_message!, key: const ValueKey('kyc-field-message'), style: orpStyle(13, AppFont.semiBold, color: OrpColors.bad)),
          ),
        ],
        const SizedBox(height: 10),
        KycButton(
          key: ValueKey(buttonKey),
          label: kycText(_busy ? 'kyc_sending' : 'kyc_send'),
          filled: true,
          busy: _busy,
          onTap: _locked ? null : onTap,
        ),
      ]),
    );
  }

  InputDecoration _decoration({String? error}) => InputDecoration(
        isDense: true,
        counterText: '',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: error == null ? OrpColors.border : OrpColors.bad),
        ),
      );

  Widget _error(String key, String id) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Semantics(
          liveRegion: true,
          child: Text(kycText(key), key: ValueKey(id), style: orpStyle(12.5, AppFont.semiBold, color: OrpColors.bad)),
        ),
      );
}
