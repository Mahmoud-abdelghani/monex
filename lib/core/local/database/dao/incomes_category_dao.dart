import 'package:drift/drift.dart';
import 'package:monex/core/local/database/app_database.dart';

import 'package:monex/core/local/database/tables/incomes_categories_table.dart';

part 'incomes_category_dao.g.dart';

@DriftAccessor(tables: [IncomesCategoriesTable])
class IncomesCategoryDao extends DatabaseAccessor<AppDatabase>
    with _$IncomesCategoryDaoMixin {
  IncomesCategoryDao(super.db);

  Stream<List<IncomesCategoriesTableData>> watchCategories() =>
      select(incomesCategoriesTable).watch();
  Future<void> upsertCategory(IncomesCategoriesTableCompanion data) =>
      into(incomesCategoriesTable).insertOnConflictUpdate(data);

      Future<void> deleteCategory(String id) =>
      (delete(incomesCategoriesTable)..where((tbl) => tbl.id.equals(id))).go();
      Future<List<IncomesCategoriesTableData>> getAllCategories() =>
      select(incomesCategoriesTable).get();
}
