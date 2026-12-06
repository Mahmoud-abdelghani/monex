import 'package:flutter/material.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

enum TransactionType { income, expense }

extension TransactionTypeStyle on TransactionType {
  bool get isIncome => this == TransactionType.income;

  String get plural => isIncome ? 'Incomes' : 'Expenses';
  String get singular => isIncome ? 'income' : 'expense';
  String get listTabLabel => isIncome ? 'Earnings' : 'Spends';
  String get screenTitle => isIncome ? 'Total Incomes' : 'Total Expenses';
  String get circleVerb => isIncome ? 'Earned' : 'Spent';
  String get amountSign => isIncome ? '+' : '-';

  Color get amountColor => isIncome ? HomePalette.income : HomePalette.expense;

  /// Color the total circle reaches once the monthly total hits its maximum.
  Color get circleEndColor =>
      isIncome ? const Color(0xFF00B67A) : const Color(0xFFE5393F);
}
