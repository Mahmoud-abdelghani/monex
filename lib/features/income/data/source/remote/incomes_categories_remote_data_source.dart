import 'package:monex/features/income/data/models/incomes_categories_model.dart';

abstract class IncomesCategoriesRemoteDataSource {
  Future<List<IncomesCategoriesModel>> getCategories();
}