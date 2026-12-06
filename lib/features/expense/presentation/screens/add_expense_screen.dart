import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/expense/presentation/cubit/add_expense_cubit.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/current_user_id.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/add_transaction_form.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_categories_loader.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_app_bar.dart';

class AddExpenseScreen extends StatelessWidget {
  const AddExpenseScreen({super.key});

  static const String routeName = '/add-expense';

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return BlocConsumer<AddExpenseCubit, AddExpenseState>(
      listener: (context, state) {
        if (state is AddExpenseSuccess) {
          Navigator.of(context).pop();
        } else if (state is AddExpenseFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: HomePalette.background,
          appBar: const TransactionsAppBar(title: 'Add Expense'),
          body: SafeArea(
            child: TransactionCategoriesLoader(
              type: TransactionType.expense,
              builder: (context, categories) {
                return AddTransactionForm(
                  type: TransactionType.expense,
                  categories: categories,
                  isLoading: state is AddExpenseLoading,
                  onSubmit: (values) {
                    context.read<AddExpenseCubit>().addExpense(
                          title: values.title,
                          amount: values.amount,
                          categoryId: values.categoryId,
                          method: values.method,
                          date: values.date,
                          userId: resolveCurrentUserId(),
                        );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}