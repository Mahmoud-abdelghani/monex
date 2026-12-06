import 'package:drift/drift.dart';
import 'package:monex/core/local/database/app_database.dart';
import 'package:monex/features/income/data/models/incomes_categories_model.dart';

extension IncomesCategoriesLocalMapper on IncomesCategoriesModel {
  IncomesCategoriesTableCompanion toCompanion() {
    return IncomesCategoriesTableCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
    );
  }
}

extension IncomesCategoriesDataMapper on IncomesCategoriesTableData {
  IncomesCategoriesModel toModel() {
    return IncomesCategoriesModel(id: id, name: name, icon: icon);
  }
}
