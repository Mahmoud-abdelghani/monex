import 'package:bloc/bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:monex/features/expense/domain/entities/expense_entity.dart';
import 'package:monex/features/expense/domain/repository/expense_repository.dart';
import 'package:monex/features/expense/domain/usecase/add_expense_use_case.dart';
import 'package:uuid/uuid.dart';

part 'add_expense_state.dart';

class AddExpenseCubit extends Cubit<AddExpenseState> {
  AddExpenseCubit(this.expenseUseCase) : super(AddExpenseInitial());

  final AddExpenseUseCase expenseUseCase;

  Future<void> addExpense({
    required String title,
    required double amount,
    required String categoryId,
    required String method,
    required DateTime date,
    required String userId,
  }) async {
    emit(AddExpenseLoading());

    final result = await expenseUseCase(
      title: title,
      amount: amount,
      categoryId: categoryId,
      method: method,
      date: date,
      userId: userId,
    );

    result.fold(
      (failure) => emit(AddExpenseFailure(failure.message)),
      (_) => emit(AddExpenseSuccess()),
    );
  }
}
