import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';

abstract class IncomesCategoriesRepository {
Stream<Either<Failure, List<IncomesCategoriesEntity>>> watchCategories();
}