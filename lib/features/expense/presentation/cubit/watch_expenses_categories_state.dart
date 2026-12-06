part of 'watch_expenses_categories_cubit.dart';

@immutable
sealed class WatchExpensesCategoriesState {}

final class WatchExpensesCategoriesInitial extends WatchExpensesCategoriesState {}
final class WatchExpensesCategoriesLoading extends WatchExpensesCategoriesState {}
final class WatchExpensesCategoriesSuccess extends WatchExpensesCategoriesState {
  final List<ExpenseCategoryEntity> categories;
  WatchExpensesCategoriesSuccess(this.categories);
}
final class WatchExpensesCategoriesFailure extends WatchExpensesCategoriesState {
  final String message;
  WatchExpensesCategoriesFailure(this.message);
}
