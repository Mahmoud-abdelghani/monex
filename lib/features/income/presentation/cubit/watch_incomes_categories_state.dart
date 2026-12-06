part of 'watch_incomes_categories_cubit.dart';

@immutable
sealed class WatchIncomesCategoriesState {}

final class WatchIncomesCategoriesInitial extends WatchIncomesCategoriesState {}
final class WatchIncomesCategoriesLoading extends WatchIncomesCategoriesState {}
final class WatchIncomesCategoriesSuccess extends WatchIncomesCategoriesState {
  final List<IncomesCategoriesEntity> categories;
  WatchIncomesCategoriesSuccess({required this.categories});
}
final class WatchIncomesCategoriesFailure extends WatchIncomesCategoriesState {
  final String message;
  WatchIncomesCategoriesFailure({required this.message});
}
