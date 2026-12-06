import 'package:drift/drift.dart';
import 'package:monex/core/local/database/app_database.dart';
import 'package:monex/features/expense/data/models/expense_category_model.dart';

extension ExpensesCategoryLocalMapper on ExpenseCategoryModel {
  CategoriesTableCompanion toCompanion() {
    return CategoriesTableCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),

    );
  }
}

extension CategoriesTableDataMapper on CategoriesTableData {
  ExpenseCategoryModel toModel() {
    return ExpenseCategoryModel(
      id: id,
      name: name,
      icon: icon,
    );
  }
}