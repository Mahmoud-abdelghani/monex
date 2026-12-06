import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_categories_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_cubit.dart';
import 'package:monex/features/home/presentation/widgets/section_error_view.dart';
import 'package:monex/features/home/presentation/widgets/section_loading_view.dart';
import 'package:monex/features/income/domain/entities/income_entity.dart';
import 'package:monex/features/income/presentation/cubit/watch_incomes_categories_cubit.dart';
import 'package:monex/features/income/presentation/cubit/watch_incomes_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/utils/transactions_data.dart';

/// Watches the existing income/expense and category cubits, handles their
/// loading and failure states, and hands a resolved [TransactionsData] to
/// [builder] once every required stream has data.
class TransactionsDataLoader extends StatelessWidget {
  final Set<TransactionType> types;
  final Widget Function(BuildContext context, TransactionsData data) builder;

  const TransactionsDataLoader({
    super.key,
    required this.types,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final needsIncomes = types.contains(TransactionType.income);
    final needsExpenses = types.contains(TransactionType.expense);

    final WatchIncomesState? incomesState = needsIncomes
        ? context.watch<WatchIncomesCubit>().state
        : null;
    final WatchIncomesCategoriesState? incomeCategoriesState = needsIncomes
        ? context.watch<WatchIncomesCategoriesCubit>().state
        : null;
    final WatchExpensesState? expensesState = needsExpenses
        ? context.watch<WatchExpensesCubit>().state
        : null;
    final WatchExpensesCategoriesState? expenseCategoriesState = needsExpenses
        ? context.watch<WatchExpensesCategoriesCubit>().state
        : null;
    debugPrint(
      'incomes=${incomesState.runtimeType} '
      'incomeCats=${incomeCategoriesState.runtimeType} '
      'expenses=${expensesState.runtimeType} '
      'expenseCats=${expenseCategoriesState.runtimeType}',
    );
    if (incomesState is WatchIncomesFailure) {
      return SectionErrorView(message: incomesState.message);
    }
    if (incomeCategoriesState is WatchIncomesCategoriesFailure) {
      return SectionErrorView(message: incomeCategoriesState.message);
    }
    if (expensesState is WatchExpensesFailure) {
      return SectionErrorView(message: expensesState.message);
    }
    if (expenseCategoriesState is WatchExpensesCategoriesFailure) {
      return SectionErrorView(message: expenseCategoriesState.message);
    }

    final incomesReady =
        !needsIncomes ||
        (incomesState is WatchIncomesSuccess &&
            incomeCategoriesState is WatchIncomesCategoriesSuccess);
    final expensesReady =
        !needsExpenses ||
        (expensesState is WatchExpensesSuccess &&
            expenseCategoriesState is WatchExpensesCategoriesSuccess);

    if (!incomesReady || !expensesReady) {
      return const SectionLoadingView();
    }

    final incomes = incomesState is WatchIncomesSuccess
        ? incomesState.incomes
        : <IncomeEntity>[];
    final expenses = expensesState is WatchExpensesSuccess
        ? expensesState.expenses
        : <ExpenseEntity>[];
    final incomeCategories =
        incomeCategoriesState is WatchIncomesCategoriesSuccess
        ? incomeCategoriesState.categories.map(CategoryInfo.fromIncome).toList()
        : <CategoryInfo>[];
    final expenseCategories =
        expenseCategoriesState is WatchExpensesCategoriesSuccess
        ? expenseCategoriesState.categories
              .map(CategoryInfo.fromExpense)
              .toList()
        : <CategoryInfo>[];

    final incomeResolver = CategoryResolver(incomeCategories);
    final expenseResolver = CategoryResolver(expenseCategories);

    final items = <TransactionItem>[
      for (final income in incomes)
        TransactionItem.fromIncome(income, incomeResolver),
      for (final expense in expenses)
        TransactionItem.fromExpense(expense, expenseResolver),
    ]..sort((a, b) => b.date.compareTo(a.date));

    return builder(
      context,
      TransactionsData(
        items: items,
        incomes: incomes,
        expenses: expenses,
        incomeCategories: incomeCategories,
        expenseCategories: expenseCategories,
      ),
    );
  }
}
