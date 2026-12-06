import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/expense/presentation/cubit/delete_expense_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/delete_transaction_dialog.dart';

class ExpenseDeleteDialog extends StatelessWidget {
  final TransactionItem item;

  const ExpenseDeleteDialog({super.key, required this.item});

  static Future<void> show(
    BuildContext context, {
    required TransactionItem item,
  }) {
    final cubit = context.read<DeleteExpenseCubit>();

    return showCupertinoDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: ExpenseDeleteDialog(item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteExpenseCubit, DeleteExpenseState>(
      listener: (context, state) {
        if (state is DeleteExpenseSuccess) {
          Navigator.of(context).pop();
        } else if (state is DeleteExpenseFailure) {
          Navigator.of(context).pop();
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return DeleteTransactionDialog(
          type: TransactionType.expense,
          transactionTitle: item.title,
          isLoading: state is DeleteExpenseLoading,
          onConfirm: () => context.read<DeleteExpenseCubit>().deleteExpense(item.id),
        );
      },
    );
  }
}
