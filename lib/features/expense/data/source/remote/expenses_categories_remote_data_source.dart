import 'package:monex/features/expense/data/models/expense_category_model.dart';

abstract class ExpensesCategoriesRemoteDataSource {
  Future<List<ExpenseCategoryModel>> getCategories();
}