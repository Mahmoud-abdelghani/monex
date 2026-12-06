import 'package:monex/features/income/data/models/incomes_categories_model.dart';
import 'package:monex/features/income/data/source/remote/incomes_categories_remote_data_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class IncomesCategoriesRemoteDataSourceImpl
    implements IncomesCategoriesRemoteDataSource {
  final SupabaseClient supabaseClient;
  IncomesCategoriesRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<IncomesCategoriesModel>> getCategories() async {
    final response = await supabaseClient.from('incomes_categories').select();
    return response
        .map((data) => IncomesCategoriesModel.fromJson(data))
        .toList();
  }
}
