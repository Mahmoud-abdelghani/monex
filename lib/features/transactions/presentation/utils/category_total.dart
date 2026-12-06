import 'package:flutter/material.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';

abstract final class CategoryChartPalette {
  static const List<Color> colors = [
    Color(0xFF3D5AFE),
    Color(0xFF00B8D9),
    Color(0xFFFFB300),
    Color(0xFFFF6B6B),
    Color(0xFF7C4DFF),
    Color(0xFF00B67A),
    Color(0xFFFF8A65),
    Color(0xFF8D99AE),
  ];
}

class CategoryTotal {
  final CategoryInfo category;
  final double total;

  /// Share of the month total, from 0 to 100.
  final double percent;
  final Color color;

  const CategoryTotal({
    required this.category,
    required this.total,
    required this.percent,
    required this.color,
  });

  /// Groups [items] by category and sorts the groups by amount, largest first.
  static List<CategoryTotal> fromItems(List<TransactionItem> items) {
    final totals = <String, double>{};
    final categories = <String, CategoryInfo>{};
    var grandTotal = 0.0;

    for (final item in items) {
      final key = item.category.id;
      totals.update(key, (value) => value + item.amount,
          ifAbsent: () => item.amount);
      categories[key] = item.category;
      grandTotal += item.amount;
    }

    if (grandTotal <= 0) return const [];

    final entries = totals.entries.where((entry) => entry.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return [
      for (var i = 0; i < entries.length; i++)
        CategoryTotal(
          category: categories[entries[i].key]!,
          total: entries[i].value,
          percent: entries[i].value / grandTotal * 100,
          color: CategoryChartPalette.colors[
              i % CategoryChartPalette.colors.length],
        ),
    ];
  }
}
