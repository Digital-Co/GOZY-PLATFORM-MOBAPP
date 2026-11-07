import 'package:flutter/material.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/utils/country_codes.dart';
import 'package:gozy/utils/kyc/kyc_i18n.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/utils/kyc/kyc_workflow.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/owner_reporting/orp_common.dart';

class KycCountry {
  const KycCountry(this.code, this.name);
  final String code;
  final String name;
}

/// Countries offered for the registration of a company (the app's own list).
List<KycCountry> defaultKycCountries() {
  final list = [
    for (final row in codes)
      if (row['code'] is String && row['name'] is String) KycCountry(row['code'] as String, row['name'] as String),
  ]..sort((a, b) => a.name.compareTo(b.name));
  return list;
}

typedef KycSaveProfile = Future<KycActionResult> Function(KycProfileDraft draft);
typedef KycSubmitOwner = Future<KycActionResult> Function(KycProfileDraft draft, bool certified);

/// Owner KYC (RF-PRO-01..03): type of account, company information, the
/// documents the server asks for this type of account, certification and
/// submission. No payment method here (existing payout screen). The documents
/// shown are the ones of `getMyKyc`; nothing is decided locally.
class KycOwnerForm extends StatefulWidget {
  const KycOwnerForm({
    super.key,
    required this.overview,
    required this.onSaveProfile,
    required this.onSubmit,
    required this.cardBuilder,
    this.countries,
    this.disabled = false,
  });

  final KycOverview overview;
  final KycSaveProfile onSaveProfile;
  final KycSubmitOwner onSubmit;

  /// Builds the card of one requirement (the screen provides the actions).
  final Widget Function(KycRequirementInfo item) cardBuilder;
  final List<KycCountry>? countries;
  final bool disabled;

  @override
  State<KycOwnerForm> createState() => _KycOwnerFormState();
}

class _KycOwnerFormState extends State<KycOwnerForm> {
  late KycProfileDraft _draft = KycProfileDraft.fromProfile(widget.overview.profile);
  late bool _certified = widget.overview.profile?.isCertified ?? false;
  Map<String, String> _errors = const {};
  ({bool ok, String text})? _message;
  bool _busy = false;
  late final Map<String, TextEditingController> _controllers = {
    'companyName': TextEditingController(text: _draft.companyName),
    'registrationNumber': TextEditingController(text: _draft.registrationNumber),
    'headquartersAddress': TextEditingController(text: _draft.headquartersAddress),
    'legalRepName': TextEditingController(text: _draft.legalRepName),
    'legalRepRole': TextEditingController(text: _draft.legalRepRole),
    'legalRepPhone': TextEditingController(text: _draft.legalRepPhone),
    'legalRepEmail': TextEditingController(text: _draft.legalRepEmail),
  };

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _locked => _busy || widget.disabled;
  bool get _documentsReady => widget.overview.profile?.accountType == _draft.accountType;

  KycProfileDraft _currentDraft() => _draft.copyWith(
        companyName: _controllers['companyName']!.text,
        registrationNumber: _controllers['registrationNumber']!.text,
        headquartersAddress: _controllers['headquartersAddress']!.text,
        legalRepName: _controllers['legalRepName']!.text,
        legalRepRole: _controllers['legalRepRole']!.text,
        legalRepPhone: _controllers['legalRepPhone']!.text,
        legalRepEmail: _controllers['legalRepEmail']!.text,
      );

  Future<void> _run(Future<KycActionResult> Function(KycProfileDraft draft) action, {required String successKey}) async {
    final draft = _currentDraft();
    setState(() {
      _draft = draft;
      _busy = true;
      _message = null;
      _errors = const {};
    });
    KycActionResult result;
    try {
      result = await action(draft);
    } catch (_) {
      result = const KycActionResult.failed(KycFailure('kyc_error_upload'));
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (result.ok) {
        _message = (ok: true, text: kycText(successKey));
      } else if (result.profileErrors.isNotEmpty) {
        _errors = result.profileErrors;
      } else if (result.failure != null) {
        _message = (ok: false, text: kycFailureText(result.failure!));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final requirements = widget.overview.requirements;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OrpSectionTitle(kycText('kyc_account_type')),
        _accountChoice('individual', 'kyc_account_individual', 'kyc_account_individual_text', Icons.person_outline),
        const SizedBox(height: 8),
        _accountChoice('company', 'kyc_account_company', 'kyc_account_company_text', Icons.apartment),
        if (_draft.isCompany) ..._companyFields() else ...[
          const SizedBox(height: 10),
          Text(kycText('kyc_individual_note'), style: orpStyle(13, AppFont.regular, color: OrpColors.muted)),
        ],
        const SizedBox(height: 14),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: KycButton(
            key: const ValueKey('kyc-save-profile'),
            label: kycText('kyc_save_info'),
            busy: _busy,
            onTap: _locked ? null : () => _run((d) => widget.onSaveProfile(d), successKey: 'kyc_profile_saved'),
          ),
        ),
        OrpSectionTitle(kycText('kyc_documents_to_upload')),
        if (_documentsReady) ...[
          Text(kycText('kyc_owner_docs_hint'), style: orpStyle(13, AppFont.regular, color: OrpColors.muted)),
          const SizedBox(height: 10),
          if (requirements.isEmpty)
            OrpCard(child: Text(kycText('kyc_no_requirement'), style: orpStyle(13.5, AppFont.regular)))
          else
            for (final item in requirements) Padding(padding: const EdgeInsets.only(bottom: 12), child: widget.cardBuilder(item)),
        ] else
          OrpCard(child: Text(kycText('kyc_save_info_first'), key: const ValueKey('kyc-save-first'), style: orpStyle(13.5, AppFont.regular))),
        const SizedBox(height: 8),
        _certifyRow(),
        if (_errors['certified'] != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(kycText(_errors['certified']!), key: const ValueKey('kyc-certify-error'), style: orpStyle(12.5, AppFont.semiBold, color: OrpColors.bad)),
          ),
        if (_message != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(
              _message!.text,
              key: const ValueKey('kyc-owner-message'),
              style: orpStyle(13, AppFont.semiBold, color: _message!.ok ? OrpColors.good : OrpColors.bad),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: KycButton(
            key: const ValueKey('kyc-submit-account'),
            label: kycText('kyc_submit_account'),
            filled: true,
            busy: _busy,
            onTap: (_locked || !_documentsReady)
                ? null
                : () => _run((d) => widget.onSubmit(d, _certified), successKey: 'kyc_owner_submitted'),
          ),
        ),
      ],
    );
  }

  Widget _accountChoice(String type, String titleKey, String textKey, IconData icon) {
    final selected = _draft.accountType == type;
    final color = selected ? OrpColors.accent : OrpColors.border;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      button: true,
      label: '${kycText(titleKey)}. ${kycText(textKey)}',
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('kyc-account-$type'),
        borderRadius: BorderRadius.circular(14),
        onTap: _locked
            ? null
            : () => setState(() {
                  _draft = _currentDraft().copyWith(accountType: type);
                  _message = null;
                  _errors = const {};
                }),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: kycMinTouch),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? OrpColors.accent.withValues(alpha: 0.10) : OrpColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color, width: selected ? 1.6 : 1),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, size: 24, color: OrpColors.accent),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(kycText(titleKey), style: orpStyle(14.5, AppFont.bold)),
                const SizedBox(height: 2),
                Text(kycText(textKey), style: orpStyle(12.5, AppFont.regular, color: OrpColors.muted)),
              ]),
            ),
            const SizedBox(width: 8),
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_unchecked, size: 22, color: color),
          ]),
        ),
      ),
    );
  }

  List<Widget> _companyFields() {
    final countries = widget.countries ?? defaultKycCountries();
    final hasCountry = countries.any((c) => c.code == _draft.registrationCountry);
    return [
      OrpSectionTitle(kycText('kyc_company_info')),
      _field('companyName', 'kyc_company_name', required: true, maxLength: 255),
      const SizedBox(height: 10),
      _label('kyc_registration_country', required: true),
      const SizedBox(height: 4),
      DropdownButtonFormField<String>(
        key: const ValueKey('kyc-registration-country'),
        initialValue: hasCountry ? _draft.registrationCountry : null,
        isExpanded: true,
        hint: Text(kycText('kyc_select_country'), overflow: TextOverflow.ellipsis),
        decoration: _decoration(_errors['registrationCountry']),
        style: orpStyle(14, AppFont.regular),
        items: [
          for (final c in countries) DropdownMenuItem(value: c.code, child: Text(c.name, overflow: TextOverflow.ellipsis)),
        ],
        onChanged: _locked ? null : (value) => setState(() => _draft = _currentDraft().copyWith(registrationCountry: value ?? '')),
      ),
      if (_errors['registrationCountry'] != null) _error('registrationCountry'),
      const SizedBox(height: 10),
      _field('registrationNumber', 'kyc_registration_number', required: true, maxLength: 100),
      const SizedBox(height: 10),
      _field('headquartersAddress', 'kyc_headquarters_address', maxLength: 255),
      OrpSectionTitle(kycText('kyc_legal_rep')),
      _field('legalRepName', 'kyc_legal_rep_name', required: true, maxLength: 255),
      const SizedBox(height: 10),
      _field('legalRepRole', 'kyc_legal_rep_role', maxLength: 100),
      const SizedBox(height: 10),
      _field('legalRepPhone', 'kyc_legal_rep_phone', maxLength: 50, keyboardType: TextInputType.phone),
      const SizedBox(height: 10),
      _field('legalRepEmail', 'kyc_legal_rep_email', maxLength: 255, keyboardType: TextInputType.emailAddress),
    ];
  }

  Widget _label(String key, {bool required = false}) => Text.rich(TextSpan(children: [
        TextSpan(text: kycText(key), style: orpStyle(13, AppFont.semiBold)),
        if (required)
          TextSpan(text: ' *', style: orpStyle(13, AppFont.bold, color: OrpColors.bad))
        else
          TextSpan(text: '  ${kycText('kyc_optional')}', style: orpStyle(12, AppFont.regular, color: OrpColors.muted)),
      ]));

  Widget _field(String name, String labelKey, {bool required = false, int? maxLength, TextInputType? keyboardType}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _label(labelKey, required: required),
      const SizedBox(height: 4),
      TextField(
        key: ValueKey('kyc-field-$name'),
        controller: _controllers[name],
        enabled: !_locked,
        maxLength: maxLength,
        keyboardType: keyboardType,
        style: orpStyle(14, AppFont.regular),
        decoration: _decoration(_errors[name]),
      ),
      if (_errors[name] != null) _error(name),
    ]);
  }

  InputDecoration _decoration(String? error) => InputDecoration(
        isDense: true,
        counterText: '',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: error == null ? OrpColors.border : OrpColors.bad),
        ),
      );

  Widget _error(String name) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Semantics(
          liveRegion: true,
          child: Text(kycText(_errors[name]!), key: ValueKey('kyc-error-$name'), style: orpStyle(12.5, AppFont.semiBold, color: OrpColors.bad)),
        ),
      );

  Widget _certifyRow() {
    return Semantics(
      checked: _certified,
      button: true,
      label: kycText('kyc_certify'),
      excludeSemantics: true,
      child: InkWell(
        key: const ValueKey('kyc-certify'),
        onTap: _locked ? null : () => setState(() => _certified = !_certified),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kycMinTouch),
          child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            Icon(_certified ? Icons.check_box : Icons.check_box_outline_blank, size: 26, color: OrpColors.accent),
            const SizedBox(width: 10),
            Expanded(child: Text(kycText('kyc_certify'), style: orpStyle(13.5, AppFont.regular))),
          ]),
        ),
      ),
    );
  }
}
