import 'package:monex/features/expense/data/models/expense_category_model.dart';
import 'package:monex/features/expense/data/source/remote/expenses_categories_remote_data_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ExpensesCategoriesRemoteDataSourceImpl
    implements ExpensesCategoriesRemoteDataSource {
  final SupabaseClient supabaseClient;

  ExpensesCategoriesRemoteDataSourceImpl(this.supabaseClient);
  @override
  Future<List<ExpenseCategoryModel>> getCategories() async {
    final response = await supabaseClient.from('categories').select();
    return response.map((data) => ExpenseCategoryModel.fromJson(data)).toList();
  }
}
