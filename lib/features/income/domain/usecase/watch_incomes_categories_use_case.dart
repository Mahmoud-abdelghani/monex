import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';
import 'package:monex/features/income/domain/repository/incomes_categories_repository.dart';

class WatchIncomesCategoriesUseCase {
  final IncomesCategoriesRepository repository;
  WatchIncomesCategoriesUseCase({required this.repository});
  Stream<Either<Failure, List<IncomesCategoriesEntity>>> call() {
    return repository.watchCategories();
  }
}