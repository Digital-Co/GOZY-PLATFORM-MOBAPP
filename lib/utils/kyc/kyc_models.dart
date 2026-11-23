// Models of the KYC and documents feature (contract: Docs/api-kyc-contract.md).
//
// Every status, state, day count and requirement comes from the server and is
// kept as received: nothing is computed here. All fields are tolerant to null.

String? _string(Object? value) {
  if (value == null) return null;
  final text = '$value';
  return text.isEmpty ? null : text;
}

int? _int(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

/// How a call to the API ended.
enum KycCallKind {
  /// `status: "success"`.
  success,

  /// `status: "400"`: the data was refused (see the error code).
  invalid,

  /// `status: "failed"`: business refusal (not found, not allowed, ...).
  failed,

  /// `status: "notLoggedIn"`: the user has to log in again.
  notLoggedIn,

  /// No usable answer (offline, timeout, malformed answer).
  network,
}

/// Maps the `status` of an answer. The contract uses strings; integers are
/// accepted in case a proxy or an older server answers like the other modules.
KycCallKind kycKindOfStatus(Object? status) {
  final text = '$status'.trim();
  switch (text) {
    case 'success':
    case '200':
      return KycCallKind.success;
    case '400':
      return KycCallKind.invalid;
    case 'notLoggedIn':
    case '500':
      return KycCallKind.notLoggedIn;
    default:
      return KycCallKind.failed;
  }
}

/// Result of one call: [data] is only set when [kind] is success.
class KycCall<T> {
  const KycCall({required this.kind, this.errorCode, this.errorMessage, this.data});

  const KycCall.network()
      : kind = KycCallKind.network,
        errorCode = null,
        errorMessage = null,
        data = null;

  final KycCallKind kind;
  final String? errorCode;
  final String? errorMessage;
  final T? data;

  bool get isOk => kind == KycCallKind.success && data != null;
}

class KycDocumentInfo {
  const KycDocumentInfo({
    this.id,
    this.typeCode,
    this.customLabel,
    this.fileType,
    this.expiresAt,
    this.status,
    this.effectiveStatus,
    this.daysLeft,
    this.rejectionReasonCode,
    this.rejectionComment,
    this.reviewedAt,
    this.createdAt,
    this.replacesDocumentId,
    this.documentNumber,
    this.birthDate,
    this.needsNumber = false,
    this.needsBirthDate = false,
  });

  final int? id;
  final String? typeCode;
  final String? customLabel;
  final String? fileType;

  /// `YYYY-MM-DD` as sent by the server.
  final String? expiresAt;

  /// Stored status: submitted, approved, rejected, superseded.
  final String? status;

  /// Computed by the server: also expired and expiring_soon.
  final String? effectiveStatus;

  /// Days left as sent by the server (negative when expired, null without date).
  final int? daysLeft;
  final String? rejectionReasonCode;
  final String? rejectionComment;
  final String? reviewedAt;
  final String? createdAt;
  final int? replacesDocumentId;

  /// Driving licence number (lot L), as stored.
  final String? documentNumber;

  /// Date of birth of an identity document (lot L2), `YYYY-MM-DD`.
  final String? birthDate;

  /// A licence uploaded before the number existed: only the number is asked (`saveLicenseNumber`).
  final bool needsNumber;

  /// An identity document uploaded without a date of birth: only the date is asked (`saveBirthDate`).
  final bool needsBirthDate;

  bool get isRejected => status == 'rejected';
  bool get isApproved => status == 'approved';
  bool get isSubmitted => status == 'submitted';
  bool get isImage => (fileType ?? '').toLowerCase().startsWith('image/');
  bool get isPdf => (fileType ?? '').toLowerCase() == 'application/pdf';

  static KycDocumentInfo? fromJson(Object? raw) {
    if (raw is! Map) return null;
    return KycDocumentInfo(
      id: _int(raw['id']),
      typeCode: _string(raw['typeCode']),
      customLabel: _string(raw['customLabel']),
      fileType: _string(raw['fileType']),
      expiresAt: _string(raw['expiresAt']),
      status: _string(raw['status']),
      effectiveStatus: _string(raw['effectiveStatus']),
      daysLeft: _int(raw['daysLeft']),
      rejectionReasonCode: _string(raw['rejectionReasonCode']),
      rejectionComment: _string(raw['rejectionComment']),
      reviewedAt: _string(raw['reviewedAt']),
      createdAt: _string(raw['createdAt']),
      replacesDocumentId: _int(raw['replacesDocumentId']),
      documentNumber: _string(raw['documentNumber']),
      birthDate: _string(raw['birthDate']),
      needsNumber: raw['needsNumber'] == true,
      needsBirthDate: raw['needsBirthDate'] == true,
    );
  }
}

class KycRequirementInfo {
  const KycRequirementInfo({
    this.documentTypeId,
    required this.typeCode,
    this.requirement,
    this.expiryMode,
    this.expiryEffect,
    this.requested = false,
    this.displayStatus,
    this.document,
    this.replacement,
  });

  final int? documentTypeId;
  final String typeCode;

  /// required | optional | hidden (hidden ones are not sent to a user).
  final String? requirement;

  /// required | optional | none: whether the expiry date is asked.
  final String? expiryMode;
  final String? expiryEffect;
  final bool requested;

  /// to_complete, not_provided, requested, submitted, approved, rejected,
  /// expired, expiring_soon (server value).
  final String? displayStatus;
  final KycDocumentInfo? document;
  final KycDocumentInfo? replacement;

  bool get isRequired => requirement == 'required';

  static KycRequirementInfo? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final code = _string(raw['typeCode']);
    if (code == null) return null;
    return KycRequirementInfo(
      documentTypeId: _int(raw['documentTypeId']),
      typeCode: code,
      requirement: _string(raw['requirement']),
      expiryMode: _string(raw['expiryMode']),
      expiryEffect: _string(raw['expiryEffect']),
      requested: raw['requested'] == true,
      displayStatus: _string(raw['displayStatus']),
      document: KycDocumentInfo.fromJson(raw['document']),
      replacement: KycDocumentInfo.fromJson(raw['replacement']),
    );
  }
}

class KycStateInfo {
  const KycStateInfo({this.state, this.missingTypeCodes = const []});

  /// validated | pending | rejected | incomplete | expired (server value, read only).
  final String? state;
  final List<String> missingTypeCodes;

  static KycStateInfo? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final missing = raw['missingTypeCodes'];
    return KycStateInfo(
      state: _string(raw['state']),
      missingTypeCodes: missing is List ? missing.map(_string).whereType<String>().toList() : const [],
    );
  }
}

class KycProfileInfo {
  const KycProfileInfo({
    this.accountType,
    this.operatingCountry,
    this.companyName,
    this.registrationCountry,
    this.registrationNumber,
    this.legalRepName,
    this.legalRepRole,
    this.legalRepPhone,
    this.legalRepEmail,
    this.headquartersAddress,
    this.certifiedAt,
  });

  final String? accountType;
  final String? operatingCountry;
  final String? companyName;
  final String? registrationCountry;
  final String? registrationNumber;
  final String? legalRepName;
  final String? legalRepRole;
  final String? legalRepPhone;
  final String? legalRepEmail;
  final String? headquartersAddress;
  final String? certifiedAt;

  bool get isCertified => certifiedAt != null;

  static KycProfileInfo? fromJson(Object? raw) {
    if (raw is! Map) return null;
    return KycProfileInfo(
      accountType: _string(raw['accountType']),
      operatingCountry: _string(raw['operatingCountry']),
      companyName: _string(raw['companyName']),
      registrationCountry: _string(raw['registrationCountry']),
      registrationNumber: _string(raw['registrationNumber']),
      legalRepName: _string(raw['legalRepName']),
      legalRepRole: _string(raw['legalRepRole']),
      legalRepPhone: _string(raw['legalRepPhone']),
      legalRepEmail: _string(raw['legalRepEmail']),
      headquartersAddress: _string(raw['headquartersAddress']),
      certifiedAt: _string(raw['certifiedAt']),
    );
  }
}

/// Answer of `getMyKyc`, `getListingDocuments` and `submitKyc`.
class KycOverview {
  const KycOverview({
    this.audience,
    this.countryCode,
    this.state,
    this.requirements = const [],
    this.profile,
  });

  final String? audience;
  final String? countryCode;
  final KycStateInfo? state;
  final List<KycRequirementInfo> requirements;
  final KycProfileInfo? profile;

  static KycOverview fromJson(Map<dynamic, dynamic> raw) {
    final list = raw['requirements'];
    return KycOverview(
      audience: _string(raw['audience']),
      countryCode: _string(raw['countryCode']),
      state: KycStateInfo.fromJson(raw['state']),
      requirements: list is List
          ? list.map(KycRequirementInfo.fromJson).whereType<KycRequirementInfo>().toList()
          : const [],
      profile: KycProfileInfo.fromJson(raw['profile']),
    );
  }
}

/// Builds a [KycCall] from the JSON of a result type (status, errorCode,
/// errorMessage + payload read by [pick]).
KycCall<T> kycCallFromJson<T>(Map<dynamic, dynamic>? json, T? Function(Map<dynamic, dynamic> json) pick) {
  if (json == null) return const KycCall.network();
  final kind = kycKindOfStatus(json['status']);
  final data = kind == KycCallKind.success ? pick(json) : null;
  // A "success" without the expected payload is not usable.
  final effective = (kind == KycCallKind.success && data == null) ? KycCallKind.failed : kind;
  return KycCall<T>(
    kind: effective,
    errorCode: _string(json['errorCode']),
    errorMessage: _string(json['errorMessage']),
    data: data,
  );
}
