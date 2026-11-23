import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/graphql/kyc/__generated__/get_listing_documents.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/get_listing_documents.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/get_my_kyc.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/get_my_kyc.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/replace_document.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/replace_document.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_birth_date.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_birth_date.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_kyc_profile.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_kyc_profile.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_license_number.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/save_license_number.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/submit_document.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/submit_document.req.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/submit_kyc.data.gql.dart';
import 'package:gozy/graphql/kyc/__generated__/submit_kyc.req.gql.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/utils/kyc/kyc_logic.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';

/// GraphQL calls of the KYC feature. Faked in tests.
abstract class KycService {
  Future<KycCall<KycOverview>> getMyKyc(String audience);
  Future<KycCall<KycOverview>> getListingDocuments(int listId);
  Future<KycCall<KycDocumentInfo>> submitDocument({
    required String typeCode,
    required String fileName,
    int? listId,
    String? expiresAt,
    String? customLabel,
    String? documentNumber,
    String? birthDate,
  });
  Future<KycCall<KycDocumentInfo>> replaceDocument({
    required int documentId,
    required String fileName,
    String? expiresAt,
    String? documentNumber,
    String? birthDate,
  });

  /// Identity document already uploaded without a date of birth (`needsBirthDate`).
  Future<KycCall<KycDocumentInfo>> saveBirthDate(String birthDate);

  /// Driving licence already uploaded without its number (`needsNumber`).
  Future<KycCall<KycDocumentInfo>> saveLicenseNumber(String documentNumber);
  Future<KycCall<KycProfileInfo>> saveProfile(KycProfileDraft draft, {bool? certified});
  Future<KycCall<KycOverview>> submitKyc(String audience);
}

/// Real implementation: every call goes through [FerryLoggerClient.makeRequest]
/// (header `auth`, same timeout and error handling as the other modules).
///
/// The KYC operations answer `status` as a STRING ("success", "400", "failed",
/// "notLoggedIn"); the client treats any answer other than the integer 200 as a
/// "refused" one, which is why the calls ask for it with `isToGet400Message`
/// and no snackbar: the screens read [KycCall] and show their own texts.
class KycApi implements KycService {
  const KycApi(this.host);

  /// Controller of the screen, needed by the GraphQL client.
  final BaseController host;

  @override
  Future<KycCall<KycOverview>> getMyKyc(String audience) async {
    final json = await _run<GgetMyKycData>(
      GgetMyKycReq((b) => b..vars.audience = audience),
      (data) => data.getMyKyc?.toJson(),
    );
    return kycCallFromJson(json, KycOverview.fromJson);
  }

  @override
  Future<KycCall<KycOverview>> getListingDocuments(int listId) async {
    final json = await _run<GgetListingDocumentsData>(
      GgetListingDocumentsReq((b) => b..vars.listId = listId),
      (data) => data.getListingDocuments?.toJson(),
    );
    return kycCallFromJson(json, KycOverview.fromJson);
  }

  @override
  Future<KycCall<KycDocumentInfo>> submitDocument({
    required String typeCode,
    required String fileName,
    int? listId,
    String? expiresAt,
    String? customLabel,
    String? documentNumber,
    String? birthDate,
  }) async {
    final json = await _run<GsubmitDocumentData>(
      GsubmitDocumentReq((b) => b
        ..vars.typeCode = typeCode
        ..vars.fileName = fileName
        ..vars.listId = listId
        ..vars.expiresAt = expiresAt
        ..vars.customLabel = customLabel
        ..vars.documentNumber = documentNumber
        ..vars.birthDate = birthDate),
      (data) => data.submitDocument?.toJson(),
    );
    return kycCallFromJson(json, (j) => KycDocumentInfo.fromJson(j['document']));
  }

  @override
  Future<KycCall<KycDocumentInfo>> replaceDocument({
    required int documentId,
    required String fileName,
    String? expiresAt,
    String? documentNumber,
    String? birthDate,
  }) async {
    final json = await _run<GreplaceDocumentData>(
      GreplaceDocumentReq((b) => b
        ..vars.documentId = documentId
        ..vars.fileName = fileName
        ..vars.expiresAt = expiresAt
        ..vars.documentNumber = documentNumber
        ..vars.birthDate = birthDate),
      (data) => data.replaceDocument?.toJson(),
    );
    return kycCallFromJson(json, (j) => KycDocumentInfo.fromJson(j['document']));
  }

  @override
  Future<KycCall<KycDocumentInfo>> saveBirthDate(String birthDate) async {
    final json = await _run<GsaveBirthDateData>(
      GsaveBirthDateReq((b) => b..vars.birthDate = birthDate),
      (data) => data.saveBirthDate?.toJson(),
    );
    return kycCallFromJson(json, (j) => KycDocumentInfo.fromJson(j['document']));
  }

  @override
  Future<KycCall<KycDocumentInfo>> saveLicenseNumber(String documentNumber) async {
    final json = await _run<GsaveLicenseNumberData>(
      GsaveLicenseNumberReq((b) => b..vars.documentNumber = documentNumber),
      (data) => data.saveLicenseNumber?.toJson(),
    );
    return kycCallFromJson(json, (j) => KycDocumentInfo.fromJson(j['document']));
  }

  @override
  Future<KycCall<KycProfileInfo>> saveProfile(KycProfileDraft draft, {bool? certified}) async {
    String? orNull(String value) => value.trim().isEmpty ? null : value.trim();
    final company = draft.isCompany;
    final json = await _run<GsaveKycProfileData>(
      GsaveKycProfileReq((b) => b
        ..vars.accountType = draft.accountType
        ..vars.operatingCountry = draft.operatingCountry
        ..vars.companyName = company ? orNull(draft.companyName) : null
        ..vars.registrationCountry = company ? orNull(draft.registrationCountry) : null
        ..vars.registrationNumber = company ? orNull(draft.registrationNumber) : null
        ..vars.legalRepName = company ? orNull(draft.legalRepName) : null
        ..vars.legalRepRole = company ? orNull(draft.legalRepRole) : null
        ..vars.legalRepPhone = company ? orNull(draft.legalRepPhone) : null
        ..vars.legalRepEmail = company ? orNull(draft.legalRepEmail) : null
        ..vars.headquartersAddress = company ? orNull(draft.headquartersAddress) : null
        // Absent keeps the stored certification, true dates it, false clears it.
        ..vars.certified = certified),
      (data) => data.saveKycProfile?.toJson(),
    );
    return kycCallFromJson(json, (j) => KycProfileInfo.fromJson(j['profile']));
  }

  @override
  Future<KycCall<KycOverview>> submitKyc(String audience) async {
    final json = await _run<GsubmitKycData>(
      GsubmitKycReq((b) => b..vars.audience = audience),
      (data) => data.submitKyc?.toJson(),
    );
    return kycCallFromJson(json, KycOverview.fromJson);
  }

  Future<Map<String, dynamic>?> _run<T>(
    dynamic request,
    Map<String, dynamic>? Function(T data) pick,
  ) async {
    try {
      final res = await FerryLoggerClient.makeRequest(
        request,
        host,
        () {},
        isViewLoader: false,
        isStartLoader: false,
        isViewErrorMessage: false,
        isToGet400Message: true,
      )?.timeout(const Duration(seconds: 45));
      final data = res?.data;
      if (data is! T) return null;
      return pick(data);
    } on TimeoutException {
      return null;
    } catch (e) {
      debugPrint('KycApi request failed: $e');
      return null;
    }
  }
}
