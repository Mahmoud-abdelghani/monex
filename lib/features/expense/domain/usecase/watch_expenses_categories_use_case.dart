import 'package:fpdart/fpdart.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';
import 'package:monex/features/expense/domain/repository/expenses_categories_repository.dart';

class WatchExpensesCategoriesUseCase {
  final ExpensesCategoriesRepository repository;
  WatchExpensesCategoriesUseCase(this.repository);

  Stream<Either<Failure, List<ExpenseCategoryEntity>>> call() {
    return repository.watchCategories();
  }
}
