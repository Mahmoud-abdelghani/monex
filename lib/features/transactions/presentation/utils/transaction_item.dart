import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/income/domain/entities/income_entity.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

/// A single income or expense, already matched with its category.
class TransactionItem {
  final String id;
  final String title;
  final String userId;
  final double amount;
  final String method;

  /// The original date exactly as stored. It is never modified.
  final DateTime date;

  /// The raw category id stored on the entity, even if it is unknown.
  final String categoryId;

  final CategoryInfo category;
  final TransactionType type;

  const TransactionItem({
    required this.id,
    required this.title,
    required this.userId,
    required this.amount,
    required this.method,
    required this.date,
    required this.categoryId,
    required this.category,
    required this.type,
  });

  factory TransactionItem.fromIncome(
    IncomeEntity income,
    CategoryResolver resolver,
  ) {
    return TransactionItem(
      id: income.id,
      title: income.title,
      userId: income.userId,
      amount: income.amount,
      method: income.method,
      date: income.date,
      categoryId: income.categoryId,
      category: resolver.resolve(income.categoryId),
      type: TransactionType.income,
    );
  }

  factory TransactionItem.fromExpense(
    ExpenseEntity expense,
    CategoryResolver resolver,
  ) {
    return TransactionItem(
      id: expense.id,
      title: expense.title,
      userId: expense.userId,
      amount: expense.amount,
      method: expense.method,
      date: expense.date,
      categoryId: expense.categoryId,
      category: resolver.resolve(expense.categoryId),
      type: TransactionType.expense,
    );
  }

  bool isInMonth(DateTime month) {
    final local = date.toLocal();
    return local.year == month.year && local.month == month.month;
  }
}
