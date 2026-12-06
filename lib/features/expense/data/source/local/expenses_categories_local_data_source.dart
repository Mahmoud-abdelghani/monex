import 'package:monex/features/expense/data/models/expense_category_model.dart';

abstract class ExpensesCategoriesLocalDataSource {
  Stream<List<ExpenseCategoryModel>> watchCategories();
  Future<void> insertCategories(List<ExpenseCategoryModel> data);
  Future<void> deleteCategory(String id);
  Future<List<ExpenseCategoryModel>> getAllCategories();
}