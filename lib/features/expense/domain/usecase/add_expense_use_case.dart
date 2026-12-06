import 'package:fpdart/fpdart.dart';
import 'package:monex/core/di/uuid_container.dart';
import 'package:monex/core/error/failure.dart';
import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/expense/domain/repository/expense_repository.dart';

class AddExpenseUseCase {
  final ExpenseRepository expenseRepository;

  AddExpenseUseCase(this.expenseRepository);

  Future<Either<Failure, void>> call({
    required String title,
    required double amount,
    required String categoryId,
    required String method,
    required DateTime date,
    required String userId,
  }) => expenseRepository.addExpense(
    expense: ExpenseEntity(
      id: uuid.v4(),
      title: title,
      userId: userId,
      amount: amount,
      categoryId: categoryId,
      date: date,
      method: method,
    ),
  );
}
