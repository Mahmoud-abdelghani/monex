import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/income/presentation/cubit/add_income_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/current_user_id.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/add_transaction_form.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_categories_loader.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_app_bar.dart';

class AddIncomeScreen extends StatelessWidget {
  const AddIncomeScreen({super.key});

  static const String routeName = '/add-income';

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return BlocConsumer<AddIncomeCubit, AddIncomeState>(
      listener: (context, state) {
        if (state is AddIncomeSuccess) {
          Navigator.of(context).pop();
        } else if (state is AddIncomeFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: HomePalette.background,
          appBar: const TransactionsAppBar(title: 'Add Income'),
          body: SafeArea(
            child: TransactionCategoriesLoader(
              type: TransactionType.income,
              builder: (context, categories) {
                return AddTransactionForm(
                  type: TransactionType.income,
                  categories: categories,
                  isLoading: state is AddIncomeLoading,
                  onSubmit: (values) {
                    context.read<AddIncomeCubit>().addIncome(
                          title: values.title,
                          method: values.method,
                          amount: values.amount,
                          userId: resolveCurrentUserId(),
                          categoryId: values.categoryId,
                          date: values.date,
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