import 'package:monex/core/local/database/app_database.dart';
import 'package:monex/core/local/database/dao/incomes_category_dao.dart';
import 'package:monex/features/income/data/mappers/incomes_categories_local_mapper.dart';
import 'package:monex/features/income/data/models/incomes_categories_model.dart';
import 'package:monex/features/income/data/source/local/incomes_categories_local_data_source.dart';

class IncomesCategoriesLocalDataSourceImpl
    implements IncomesCategoriesLocalDataSource {
  final IncomesCategoryDao incomesCategoryDao;
  final AppDatabase database;
  IncomesCategoriesLocalDataSourceImpl({
    required this.incomesCategoryDao,
    required this.database,
  });
  @override
  Stream<List<IncomesCategoriesModel>> watchCategories() {
    return incomesCategoryDao.watchCategories().map(
      (categories) => categories.map((category) => category.toModel()).toList(),
    );
  }

  @override
  Future<void> insertCategories(List<IncomesCategoriesModel> data) async {
    return database.transaction(() async {
      for (var category in data) {
        await incomesCategoryDao.upsertCategory(category.toCompanion());
      }
    });
  }

  @override
  Future<void> deleteCategory(String id) {
    return incomesCategoryDao.deleteCategory(id);
  }

  @override
  Future<List<IncomesCategoriesModel>> getAllCategories() {
    return incomesCategoryDao.getAllCategories().then(
      (categories) => categories.map((category) => category.toModel()).toList(),
    );
  }
}
