import 'dart:developer';

import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';
import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';

/// Presentation model shared by income and expense categories.
class CategoryInfo {
  static const String fallbackIconPath = 'assets/icons/others.png';

  static const CategoryInfo fallback = CategoryInfo(
    id: '__other__',
    name: 'Other',
    iconPath: fallbackIconPath,
  );

  final String id;
  final String name;
  final String iconPath;

  const CategoryInfo({
    required this.id,
    required this.name,
    required this.iconPath,
  });

  factory CategoryInfo.fromExpense(ExpenseCategoryEntity category) {
    return CategoryInfo(
      id: category.id,
      name: category.name,
      iconPath: normalizeAssetPath(category.icon),
    );
  }

  factory CategoryInfo.fromIncome(IncomesCategoriesEntity category) {
    return CategoryInfo(
      id: category.id,
      name: category.name,
      iconPath: normalizeAssetPath(category.icon),
    );
  }

  /// Flutter asset keys always use forward slashes, even on Windows.
  static String normalizeAssetPath(String rawPath) {
    final path = rawPath
        .trim()
        .replaceAll('\\', '/')
        .replaceFirst(RegExp(r'^/+'), '');
    log('Normalized asset path: $path');
    return path.isEmpty ? fallbackIconPath : path;
  }
}

/// Resolves category ids against an already-loaded category list.
class CategoryResolver {
  final Map<String, CategoryInfo> _byId;

  CategoryResolver(Iterable<CategoryInfo> categories)
    : _byId = {for (final category in categories) category.id: category};

  CategoryInfo resolve(String categoryId) =>
      _byId[categoryId] ?? CategoryInfo.fallback;
}
