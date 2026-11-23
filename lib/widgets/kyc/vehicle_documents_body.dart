import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gozy/resources/app_dimen.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/screens/views/kyc/vehicle_documents_controller.dart';
import 'package:gozy/screens/views/kyc/kyc_controller.dart';
import 'package:gozy/utils/kyc/kyc_api.dart';
import 'package:gozy/utils/kyc/kyc_models.dart';
import 'package:gozy/widgets/kyc/kyc_common.dart';
import 'package:gozy/widgets/kyc/kyc_screen_bits.dart';
import 'package:gozy/widgets/kyc/vehicle_documents_view.dart';

/// Scrollable documents of one vehicle, wired to its controller. Used by the
/// creation step (as a sub-page) and by the "My vehicles" documents screen.
class VehicleDocumentsBody extends StatefulWidget {
  const VehicleDocumentsBody({super.key, required this.listId, this.showTitle = true});

  final int listId;
  final bool showTitle;

  @override
  State<VehicleDocumentsBody> createState() => _VehicleDocumentsBodyState();
}

class _VehicleDocumentsBodyState extends State<VehicleDocumentsBody> {
  late final String _tag = 'kyc-vehicle-${widget.listId}';
  late final VehicleDocumentsController _controller;
  final KycPreviewLoader _previewLoader = defaultKycPreviewLoader();

  @override
  void initState() {
    super.initState();
    _controller = Get.isRegistered<VehicleDocumentsController>(tag: _tag)
        ? Get.find<VehicleDocumentsController>(tag: _tag)
        : Get.put(VehicleDocumentsController(widget.listId), tag: _tag);
    _controller.open();
  }

  @override
  void dispose() {
    VehicleDocumentBadgeCache.invalidate(widget.listId);
    if (Get.isRegistered<VehicleDocumentsController>(tag: _tag)) {
      Get.delete<VehicleDocumentsController>(tag: _tag);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = _controller.model;
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) => RefreshIndicator(
        onRefresh: model.load,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(AppDimen.startMargin, 8, AppDimen.startMargin, 32),
          child: Column(children: [
            if (model.sessionExpired && model.overview != null)
              KycSessionBanner(onLogin: () => _controller.clearLoginSession()),
            VehicleDocumentsView(
              overview: model.overview,
              isLoading: model.isFetching,
              loadFailure: model.loadFailure,
              showTitle: widget.showTitle,
              onRetry: model.load,
              onLogin: () => _controller.clearLoginSession(),
              cardBuilder: (item) => buildKycCard(model, item, previewLoader: _previewLoader, compact: true, vehicle: true),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Short-lived memory of the badges of "My vehicles": a list scrolls and
/// rebuilds its cards, which must not ask the server again each time.
class VehicleDocumentBadgeCache {
  VehicleDocumentBadgeCache._();

  static const Duration ttl = Duration(seconds: 60);
  static final Map<int, ({DateTime at, List<KycRequirementInfo> requirements})> _entries = {};

  static List<KycRequirementInfo>? read(int listId, {DateTime? now}) {
    final entry = _entries[listId];
    if (entry == null) return null;
    if ((now ?? DateTime.now()).difference(entry.at) > ttl) {
      _entries.remove(listId);
      return null;
    }
    return entry.requirements;
  }

  static void write(int listId, List<KycRequirementInfo> requirements, {DateTime? now}) {
    _entries[listId] = (at: now ?? DateTime.now(), requirements: requirements);
  }

  static void invalidate(int listId) => _entries.remove(listId);
  static void clear() => _entries.clear();
}

/// Badges of one vehicle in "My vehicles". A failure just hides them: the list
/// stays usable. Display only: no listing status is read or changed.
class VehicleDocumentBadges extends StatefulWidget {
  const VehicleDocumentBadges({super.key, required this.listId, this.onManage, this.service});

  final int listId;

  /// Opens the documents of the vehicle; the badges reload when it returns.
  final Future<void> Function()? onManage;

  /// Injectable in tests.
  final KycService? service;

  @override
  State<VehicleDocumentBadges> createState() => _VehicleDocumentBadgesState();
}

class _VehicleDocumentBadgesState extends State<VehicleDocumentBadges> {
  List<KycRequirementInfo>? _requirements;

  @override
  void initState() {
    super.initState();
    _requirements = VehicleDocumentBadgeCache.read(widget.listId);
    if (_requirements == null) _load();
  }

  @override
  void didUpdateWidget(covariant VehicleDocumentBadges old) {
    super.didUpdateWidget(old);
    if (old.listId != widget.listId) {
      _requirements = VehicleDocumentBadgeCache.read(widget.listId);
      if (_requirements == null) _load();
    }
  }

  Future<void> _load() async {
    final listId = widget.listId;
    final service = widget.service ?? KycApi(KycController.shared());
    final call = await service.getListingDocuments(listId);
    if (!mounted || listId != widget.listId) return;
    if (call.isOk) {
      final list = call.data!.requirements;
      VehicleDocumentBadgeCache.write(listId, list);
      setState(() => _requirements = list);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _requirements;
    if (list == null || list.isEmpty) return const SizedBox.shrink();
    return VehicleDocumentBadgesView(
      requirements: list,
      onManage: widget.onManage == null
          ? null
          : () async {
              await widget.onManage!();
              VehicleDocumentBadgeCache.invalidate(widget.listId);
              if (mounted) _load();
            },
    );
  }
}
