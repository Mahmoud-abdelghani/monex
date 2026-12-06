import 'package:monex/features/income/data/models/incomes_categories_model.dart';

abstract class IncomesCategoriesLocalDataSource {
  Stream<List<IncomesCategoriesModel>> watchCategories();
  Future<void> insertCategories(List<IncomesCategoriesModel> data);
  Future<void> deleteCategory(String id);
  Future<List<IncomesCategoriesModel>> getAllCategories();
}