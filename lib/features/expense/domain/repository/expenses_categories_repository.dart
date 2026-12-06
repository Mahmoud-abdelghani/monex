import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';

abstract class ExpensesCategoriesRepository {
  Stream<Either<Failure, List<ExpenseCategoryEntity>>> watchCategories();
  
}