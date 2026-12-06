import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/expense/presentation/cubit/update_expense_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/edit_sheet_frame.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_edit_form.dart';

class ExpenseEditSheet extends StatelessWidget {
  final TransactionItem item;
  final List<CategoryInfo> categories;

  const ExpenseEditSheet({
    super.key,
    required this.item,
    required this.categories,
  });

  static Future<void> show(
    BuildContext context, {
    required TransactionItem item,
    required List<CategoryInfo> categories,
  }) {
    final cubit = context.read<UpdateExpenseCubit>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: ExpenseEditSheet(item: item, categories: categories),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateExpenseCubit, UpdateExpenseState>(
      listener: (context, state) {
       
        if (state is UpdateExpenseSuccess) {
          Navigator.of(context).pop();
        } else if (state is UpdateExpenseFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is UpdateExpenseLoading;

        return EditSheetFrame(
          title: 'Edit expense',
          isBusy: isLoading,
          child: TransactionEditForm(
            item: item,
            categories: categories,
            isLoading: isLoading,
            onSubmit: (values) {
              context.read<UpdateExpenseCubit>().updateExpense(
                ExpenseEntity(
                  id: item.id,
                  title: values.title,
                  userId: item.userId,
                  amount: values.amount,
                  categoryId: values.categoryId,
                  date: item.date,
                  method: values.method,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
