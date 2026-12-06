import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_categories_cubit.dart';
import 'package:monex/features/home/presentation/widgets/section_error_view.dart';
import 'package:monex/features/home/presentation/widgets/section_loading_view.dart';
import 'package:monex/features/income/presentation/cubit/watch_incomes_categories_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

/// Watches only the categories stream of [type] and hands the resolved list
/// to [builder].
class TransactionCategoriesLoader extends StatelessWidget {
  final TransactionType type;
  final Widget Function(BuildContext context, List<CategoryInfo> categories)
      builder;

  const TransactionCategoriesLoader({
    super.key,
    required this.type,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    if (type.isIncome) {
      final state = context.watch<WatchIncomesCategoriesCubit>().state;

      if (state is WatchIncomesCategoriesSuccess) {
        return builder(
          context,
          state.categories.map(CategoryInfo.fromIncome).toList(),
        );
      }
      return _status(
        state is WatchIncomesCategoriesFailure
            ? SectionErrorView(message: state.message)
            : const SectionLoadingView(),
      );
    }

    final state = context.watch<WatchExpensesCategoriesCubit>().state;

    if (state is WatchExpensesCategoriesSuccess) {
      return builder(
        context,
        state.categories.map(CategoryInfo.fromExpense).toList(),
      );
    }
    return _status(
      state is WatchExpensesCategoriesFailure
          ? SectionErrorView(message: state.message)
          : const SectionLoadingView(),
    );
  }

  Widget _status(Widget child) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.all(ScreenSize.width * 0.05),
        child: child,
      ),
    );
  }
}
