import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/error_message_extraction.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/core/error/failures/local_storage_failure.dart';
import 'package:monex/features/expense/data/source/local/expenses_categories_local_data_source.dart';
import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';
import 'package:monex/features/expense/domain/repository/expenses_categories_repository.dart';

class ExpensesCategoriesRepositoryImpl implements ExpensesCategoriesRepository {
  final ExpensesCategoriesLocalDataSource localDataSource;

  ExpensesCategoriesRepositoryImpl({required this.localDataSource});
  @override
  Stream<Either<Failure, List<ExpenseCategoryEntity>>>
  watchCategories() async* {
    try {
      await for (final data in localDataSource.watchCategories()) {
        yield Right(data.map((e) => e.toEntity()).toList());
      }
    } on Exception catch (e) {
      yield Left(LocalStorageFailure(extractErrorMessage(e)));
    }
  }
}
