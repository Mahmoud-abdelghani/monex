import 'package:monex/core/local/database/app_database.dart';
import 'package:monex/core/local/database/dao/expenses_category_dao.dart';
import 'package:monex/features/expense/data/mappers/expenses_category_local_mapper.dart';
import 'package:monex/features/expense/data/models/expense_category_model.dart';
import 'package:monex/features/expense/data/source/local/expenses_categories_local_data_source.dart';

class ExpensesCategoriesLocalDataSourceImpl
    implements ExpensesCategoriesLocalDataSource {
  final AppDatabase database;
  final ExpensesCategoryDao expensesCategoryDao;

  ExpensesCategoriesLocalDataSourceImpl({
    required this.database,
    required this.expensesCategoryDao,
  });
  @override
  Future<void> insertCategories(List<ExpenseCategoryModel> data) async {
    return database.transaction(() async {
      for (var category in data) {
        await expensesCategoryDao.upsertCategory(category.toCompanion());
      }
    });
  }

  @override
  Stream<List<ExpenseCategoryModel>> watchCategories() {
    return expensesCategoryDao.watchCategories().map(
      (categories) => categories.map((category) => category.toModel()).toList(),
    );
  }

  @override
  Future<void> deleteCategory(String id) {
    return expensesCategoryDao.deleteCategory(id);
  }

  @override
  Future<List<ExpenseCategoryModel>> getAllCategories() {
    return expensesCategoryDao.getAllCategories().then(
      (categories) => categories.map((category) => category.toModel()).toList(),
    );
  }
}
