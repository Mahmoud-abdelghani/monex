import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/income/presentation/cubit/delete_income_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/delete_transaction_dialog.dart';

class IncomeDeleteDialog extends StatelessWidget {
  final TransactionItem item;

  const IncomeDeleteDialog({super.key, required this.item});

  static Future<void> show(
    BuildContext context, {
    required TransactionItem item,
  }) {
    final cubit = context.read<DeleteIncomeCubit>();

    return showCupertinoDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: IncomeDeleteDialog(item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteIncomeCubit, DeleteIncomeState>(
      listener: (context, state) {
        if (state is DeleteIncomeSuccess) {
          Navigator.of(context).pop();
        } else if (state is DeleteIncomeFailure) {
          Navigator.of(context).pop();
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return DeleteTransactionDialog(
          type: TransactionType.income,
          transactionTitle: item.title,
          isLoading: state is DeleteIncomeLoading,
          onConfirm: () => context.read<DeleteIncomeCubit>().deleteIncome(item.id),
        );
      },
    );
  }
}
