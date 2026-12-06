import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';
import 'package:monex/features/expense/domain/usecase/watch_expenses_categories_use_case.dart';

part 'watch_expenses_categories_state.dart';

class WatchExpensesCategoriesCubit extends Cubit<WatchExpensesCategoriesState> {
  WatchExpensesCategoriesCubit(this.watchExpensesCategoriesUseCase)
    : super(WatchExpensesCategoriesInitial());
  final WatchExpensesCategoriesUseCase watchExpensesCategoriesUseCase;
  StreamSubscription? _categoriesSubscription;

  void watchCategories() {
    emit(WatchExpensesCategoriesLoading());

    _categoriesSubscription?.cancel();

    _categoriesSubscription = watchExpensesCategoriesUseCase().listen((data) {
      data.fold(
        (failure) => emit(WatchExpensesCategoriesFailure(failure.message)),
        (categories) => emit(WatchExpensesCategoriesSuccess(categories)),
      );
    });
  }

  @override
  Future<void> close() {
    _categoriesSubscription?.cancel();
    return super.close();
  }
}
