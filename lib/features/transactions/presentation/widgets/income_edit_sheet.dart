import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/income/presentation/cubit/update_income_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/edit_sheet_frame.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_edit_form.dart';

class IncomeEditSheet extends StatelessWidget {
  final TransactionItem item;
  final List<CategoryInfo> categories;

  const IncomeEditSheet({
    super.key,
    required this.item,
    required this.categories,
  });

  static Future<void> show(
    BuildContext context, {
    required TransactionItem item,
    required List<CategoryInfo> categories,
  }) {
    final cubit = context.read<UpdateIncomeCubit>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: IncomeEditSheet(item: item, categories: categories),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateIncomeCubit, UpdateIncomeState>(
      listener: (context, state) {
        if (state is UpdateIncomeSuccess) {
          Navigator.of(context).pop();
        } else if (state is UpdateIncomeFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is UpdateIncomeLoading;

        return EditSheetFrame(
          title: 'Edit income',
          isBusy: isLoading,
          child: TransactionEditForm(
            item: item,
            categories: categories,
            isLoading: isLoading,
            onSubmit: (values) {
              context.read<UpdateIncomeCubit>().updateIncome(
                    id: item.id,
                    title: values.title,
                    method: values.method,
                    amount: values.amount,
                    userId: item.userId,
                    categoryId: values.categoryId,
                    date: item.date,
                  );
            },
          ),
        );
      },
    );
  }
}
