import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/home/presentation/utils/month_range.dart';
import 'package:monex/features/income/domain/entities/income_entity.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

/// Everything the Income & Expenses screens need, built once per stream
/// emission. Month filtering happens later on [items].
class TransactionsData {
  /// All transactions of the requested types, newest first.
  final List<TransactionItem> items;
  final List<IncomeEntity> incomes;
  final List<ExpenseEntity> expenses;
  final List<CategoryInfo> incomeCategories;
  final List<CategoryInfo> expenseCategories;

  TransactionsData({
    required this.items,
    required this.incomes,
    required this.expenses,
    required this.incomeCategories,
    required this.expenseCategories,
  });

  late final MonthRange monthRange = MonthRange.fromTransactions(
    incomes: incomes,
    expenses: expenses,
    now: DateTime.now(),
  );

  List<CategoryInfo> categoriesFor(TransactionType type) =>
      type.isIncome ? incomeCategories : expenseCategories;
}
