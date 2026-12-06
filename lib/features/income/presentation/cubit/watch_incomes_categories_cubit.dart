import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';
import 'package:monex/features/income/domain/usecase/watch_incomes_categories_use_case.dart';

part 'watch_incomes_categories_state.dart';

class WatchIncomesCategoriesCubit extends Cubit<WatchIncomesCategoriesState> {
  WatchIncomesCategoriesCubit(this.watchIncomesCategoriesUseCase)
    : super(WatchIncomesCategoriesInitial());
  final WatchIncomesCategoriesUseCase watchIncomesCategoriesUseCase;
  StreamSubscription? _categoriesSubscription;

  void watchCategories() {
    emit(WatchIncomesCategoriesLoading());

    _categoriesSubscription?.cancel();

    _categoriesSubscription = watchIncomesCategoriesUseCase().listen((data) {
      data.fold(
        (failure) =>
            emit(WatchIncomesCategoriesFailure(message: failure.message)),
        (categories) =>
            emit(WatchIncomesCategoriesSuccess(categories: categories)),
      );
    });
  }

  @override
  Future<void> close() {
    _categoriesSubscription?.cancel();
    return super.close();
  }
}
