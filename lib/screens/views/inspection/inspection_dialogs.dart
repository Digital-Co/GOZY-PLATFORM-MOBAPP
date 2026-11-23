import 'package:flutter/material.dart';
import 'package:gozy/screens/views/base_controller.dart';
import 'package:gozy/resources/app_font.dart';
import 'package:gozy/screens/views/inspection/inspection_widgets.dart';
import 'package:gozy/utils/inspection/inspection_i18n.dart';
import 'package:gozy/utils/inspection/inspection_rules.dart';

/// "Demander une modification" (owner, departure): optional comment. Returns
/// the comment (possibly empty) or null when cancelled.
Future<String?> askChangeRequest(BuildContext context) =>
    showDialog<String>(context: context, builder: (_) => const ChangeRequestDialog());

class ChangeRequestDialog extends StatefulWidget {
  const ChangeRequestDialog({super.key});

  @override
  State<ChangeRequestDialog> createState() => _ChangeRequestDialogState();
}

class _ChangeRequestDialogState extends State<ChangeRequestDialog> {
  final TextEditingController _comment = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      key: const ValueKey('edl-change-request-dialog'),
      backgroundColor: appColors.white,
      title: Text(inspText('edl_request_changes'), style: inspStyle(16, AppFont.semiBold)),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(inspText('edl_request_changes_hint'), style: inspStyle(13, AppFont.regular)),
          const SizedBox(height: 10),
          Text(inspText('edl_request_changes_label'), style: inspStyle(13, AppFont.semiBold)),
          const SizedBox(height: 6),
          InspTextField(
            key: const ValueKey('edl-change-request-comment'),
            controller: _comment,
            hint: inspText('edl_request_changes_placeholder'),
            maxLength: inspectionCommentMax,
            errorText: _error,
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(inspText('edl_cancel'))),
        TextButton(
          key: const ValueKey('edl-change-request-send'),
          onPressed: () {
            final error = validateChangeRequest(_comment.text);
            if (error != null) {
              setState(() => _error = inspText(error));
              return;
            }
            Navigator.of(context).pop(_comment.text.trim());
          },
          child: Text(inspText('edl_request_changes_send')),
        ),
      ],
    );
  }
}
