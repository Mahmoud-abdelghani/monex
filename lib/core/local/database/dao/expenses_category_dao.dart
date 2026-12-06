import 'package:drift/drift.dart';
import 'package:monex/core/local/database/app_database.dart';
import 'package:monex/core/local/database/tables/categories_table.dart';

part 'expenses_category_dao.g.dart';

@DriftAccessor(tables: [CategoriesTable])
class ExpensesCategoryDao extends DatabaseAccessor<AppDatabase>
    with _$ExpensesCategoryDaoMixin {
  ExpensesCategoryDao(super.db);

  Stream<List<CategoriesTableData>> watchCategories() =>
      select(categoriesTable).watch();
  Future<void> upsertCategory(CategoriesTableCompanion data) =>
      into(categoriesTable).insertOnConflictUpdate(data);

  Future<void> deleteCategory(String id) =>
      (delete(categoriesTable)..where((tbl) => tbl.id.equals(id))).go();
  Future<List<CategoriesTableData>> getAllCategories() =>
      select(categoriesTable).get();
}
