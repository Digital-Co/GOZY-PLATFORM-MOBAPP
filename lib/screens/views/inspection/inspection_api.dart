import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gozy/config/client.dart';
import 'package:gozy/graphql/__generated__/schema.schema.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/add_dispute_statement.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/add_dispute_statement.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/confirm_amicable_agreement.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/confirm_amicable_agreement.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/contest_inspection.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/contest_inspection.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_dispute.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_dispute.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_inspection.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_inspection.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_inspection_history.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/get_inspection_history.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/propose_amicable_agreement.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/propose_amicable_agreement.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/request_dispute_intervention.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/request_dispute_intervention.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/request_inspection_changes.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/request_inspection_changes.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/save_inspection_draft.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/save_inspection_draft.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/submit_checkout.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/submit_checkout.req.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/validate_inspection.data.gql.dart';
import 'package:gozy/graphql/inspection/__generated__/validate_inspection.req.gql.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/utils/inspection/inspection_models.dart';

/// Calls of the departure / return inspections and of the dispute. Every
/// method returns a plain model; a request that did not reach the server
/// (offline, timeout) returns a "network failure" answer instead of throwing.
/// An interface so the screens can be tested without a server.
abstract class InspectionGateway {
  Future<InspectionOutcome> getInspection(int reservationId, String type);
  Future<DisputeOutcome> getDispute(int reservationId);
  Future<List<InspectionHistoryEntry>?> getHistory(int reservationId);
  Future<InspectionOutcome> saveDraft(int reservationId, String type, Map<String, dynamic> input, {int? expectedVersion});
  Future<InspectionOutcome> validate(int reservationId, String type, int version);
  Future<InspectionOutcome> requestChanges(int reservationId, String type, int version, String comment);
  Future<InspectionOutcome> submitCheckout(int reservationId, bool hasDamage, Map<String, dynamic> input);
  Future<InspectionOutcome> contest(int reservationId, String type, String comment, List<int> photoIds);
  Future<DisputeOutcome> addStatement(int disputeId, String content, List<int> attachments);
  Future<DisputeOutcome> proposeAmicable(int disputeId, int? version);
  Future<DisputeOutcome> confirmAmicable(int disputeId, int? version);
  Future<DisputeOutcome> requestIntervention(int disputeId, int? version, {String? comment, double? claimAmount});
}

class InspectionApi implements InspectionGateway {
  InspectionApi(this.host);

  /// Controller of the screen (needed by the GraphQL client).
  final BaseController host;

  @override
  Future<InspectionOutcome> getInspection(int reservationId, String type) async {
    final json = await _run<GgetInspectionData>(
      GgetInspectionReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.type = type),
      (data) => data.getInspection?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  @override
  Future<DisputeOutcome> getDispute(int reservationId) async {
    final json = await _run<GgetDisputeData>(
      GgetDisputeReq((b) => b..vars.reservationId = reservationId),
      (data) => data.getDispute?.toJson(),
    );
    return DisputeOutcome.fromJson(json);
  }

  /// Null = not reached / refused (the history is then hidden).
  @override
  Future<List<InspectionHistoryEntry>?> getHistory(int reservationId) async {
    final json = await _run<GgetInspectionHistoryData>(
      GgetInspectionHistoryReq((b) => b..vars.reservationId = reservationId),
      (data) => data.getInspectionHistory?.toJson(),
    );
    if (json == null || json['status'] != 200) return null;
    return InspectionHistoryEntry.listFromJson(json);
  }

  /// Creates (no [expectedVersion]) or edits a record.
  @override
  Future<InspectionOutcome> saveDraft(int reservationId, String type, Map<String, dynamic> input,
      {int? expectedVersion}) async {
    final json = await _run<GsaveInspectionDraftData>(
      GsaveInspectionDraftReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.type = type
        ..vars.input = GInspectionInput.fromJson(input)!.toBuilder()
        ..vars.expectedVersion = expectedVersion),
      (data) => data.saveInspectionDraft?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  @override
  Future<InspectionOutcome> validate(int reservationId, String type, int version) async {
    final json = await _run<GvalidateInspectionData>(
      GvalidateInspectionReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.type = type
        ..vars.version = version),
      (data) => data.validateInspection?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  @override
  Future<InspectionOutcome> requestChanges(int reservationId, String type, int version, String comment) async {
    final json = await _run<GrequestInspectionChangesData>(
      GrequestInspectionChangesReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.type = type
        ..vars.version = version
        ..vars.comment = comment.trim().isEmpty ? null : comment.trim()),
      (data) => data.requestInspectionChanges?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  @override
  Future<InspectionOutcome> submitCheckout(int reservationId, bool hasDamage, Map<String, dynamic> input) async {
    final json = await _run<GsubmitCheckoutData>(
      GsubmitCheckoutReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.hasDamage = hasDamage
        ..vars.input = GCheckoutInput.fromJson(input)!.toBuilder()),
      (data) => data.submitCheckout?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  /// Contest of the return: motive and evidence photos, never an amount.
  @override
  Future<InspectionOutcome> contest(int reservationId, String type, String comment, List<int> photoIds) async {
    final json = await _run<GcontestInspectionData>(
      GcontestInspectionReq((b) => b
        ..vars.reservationId = reservationId
        ..vars.type = type
        ..vars.comment = comment
        ..vars.photoIds.replace(photoIds)),
      (data) => data.contestInspection?.toJson(),
    );
    return InspectionOutcome.fromJson(json);
  }

  @override
  Future<DisputeOutcome> addStatement(int disputeId, String content, List<int> attachments) async {
    final json = await _run<GaddDisputeStatementData>(
      GaddDisputeStatementReq((b) => b
        ..vars.disputeId = disputeId
        ..vars.content = content
        ..vars.attachments.replace(attachments)),
      (data) => data.addDisputeStatement?.toJson(),
    );
    return DisputeOutcome.fromJson(json);
  }

  @override
  Future<DisputeOutcome> proposeAmicable(int disputeId, int? version) async {
    final json = await _run<GproposeAmicableAgreementData>(
      GproposeAmicableAgreementReq((b) => b
        ..vars.disputeId = disputeId
        ..vars.version = version),
      (data) => data.proposeAmicableAgreement?.toJson(),
    );
    return DisputeOutcome.fromJson(json);
  }

  @override
  Future<DisputeOutcome> confirmAmicable(int disputeId, int? version) async {
    final json = await _run<GconfirmAmicableAgreementData>(
      GconfirmAmicableAgreementReq((b) => b
        ..vars.disputeId = disputeId
        ..vars.version = version),
      (data) => data.confirmAmicableAgreement?.toJson(),
    );
    return DisputeOutcome.fromJson(json);
  }

  /// [claimAmount] is only given by the owner's screen (R4).
  @override
  Future<DisputeOutcome> requestIntervention(int disputeId, int? version, {String? comment, double? claimAmount}) async {
    final text = comment?.trim();
    final json = await _run<GrequestDisputeInterventionData>(
      GrequestDisputeInterventionReq((b) => b
        ..vars.disputeId = disputeId
        ..vars.version = version
        ..vars.comment = (text == null || text.isEmpty) ? null : text
        ..vars.claimAmount = claimAmount),
      (data) => data.requestDisputeIntervention?.toJson(),
    );
    return DisputeOutcome.fromJson(json);
  }

  Future<Map<String, dynamic>?> _run<T>(dynamic request, Map<String, dynamic>? Function(T data) pick) async {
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
      final data = res?.data as T?;
      if (data == null) return null;
      return pick(data);
    } on TimeoutException {
      return null;
    } catch (e) {
      debugPrint('InspectionApi request failed: $e');
      return null;
    }
  }
}
