import 'package:flutter/cupertino.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

class DeleteTransactionDialog extends StatelessWidget {
  final TransactionType type;
  final String transactionTitle;
  final bool isLoading;
  final VoidCallback onConfirm;

  const DeleteTransactionDialog({
    super.key,
    required this.type,
    required this.transactionTitle,
    required this.isLoading,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text('Delete ${type.singular}?'),
      content: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(
          'You are about to delete "$transactionTitle". This cannot be '
          'undone. The ${type.singular} will be permanently removed and your '
          'monthly totals will be updated.',
        ),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        CupertinoDialogAction(
          isDestructiveAction: true,
          onPressed: isLoading ? null : onConfirm,
          child: isLoading
              ? const CupertinoActivityIndicator()
              : const Text('Delete'),
        ),
      ],
    );
  }
}
