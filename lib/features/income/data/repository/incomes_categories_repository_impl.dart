import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/error_message_extraction.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/core/error/failures/local_storage_failure.dart';
import 'package:monex/features/income/data/source/local/incomes_categories_local_data_source.dart';
import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';
import 'package:monex/features/income/domain/repository/incomes_categories_repository.dart';

class IncomesCategoriesRepositoryImpl implements IncomesCategoriesRepository {
  final IncomesCategoriesLocalDataSource localDataSource;

  IncomesCategoriesRepositoryImpl({required this.localDataSource});

  @override
  Stream<Either<Failure, List<IncomesCategoriesEntity>>>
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
