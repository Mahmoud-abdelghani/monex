import 'package:flutter/cupertino.dart';

class GoalConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final bool isDestructive;
  final bool isLoading;
  final VoidCallback onConfirm;

  const GoalConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.isDestructive,
    required this.isLoading,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(title),
      content: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(message),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        CupertinoDialogAction(
          isDestructiveAction: isDestructive,
          onPressed: isLoading ? null : onConfirm,
          child: isLoading
              ? const CupertinoActivityIndicator()
              : Text(confirmLabel),
        ),
      ],
    );
  }
}
