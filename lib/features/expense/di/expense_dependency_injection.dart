import 'package:monex/core/di/injection_container.dart';
import 'package:monex/features/expense/data/repository/expense_repository_impl.dart';
import 'package:monex/features/expense/data/repository/expenses_categories_repository_impl.dart';
import 'package:monex/features/expense/data/source/local/expense_local_data_source.dart';
import 'package:monex/features/expense/data/source/local/expenses_categories_local_data_source.dart';
import 'package:monex/features/expense/data/source/remote/expense_remote_data_source.dart';
import 'package:monex/features/expense/domain/repository/expense_repository.dart';
import 'package:monex/features/expense/domain/repository/expenses_categories_repository.dart';
import 'package:monex/features/expense/domain/usecase/add_expense_use_case.dart';
import 'package:monex/features/expense/domain/usecase/delete_expense_use_case.dart';
import 'package:monex/features/expense/domain/usecase/update_expense_use_case.dart';
import 'package:monex/features/expense/domain/usecase/watch_expenses_categories_use_case.dart';
import 'package:monex/features/expense/domain/usecase/watch_expenses_use_case.dart';
import 'package:monex/features/expense/presentation/cubit/add_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/delete_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/update_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_categories_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_cubit.dart';

void registerExpenseDependencies() {
  getIt.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepositoryImpl(
      getIt<ExpenseLocalDataSource>(),
      getIt<ExpenseRemoteDataSource>(),
    ),
  );
  getIt.registerLazySingleton<WatchExpensesUseCase>(
    () => WatchExpensesUseCase(getIt<ExpenseRepository>()),
  );
  getIt.registerLazySingleton<UpdateExpenseUseCase>(
    () => UpdateExpenseUseCase(getIt<ExpenseRepository>()),
  );
  getIt.registerLazySingleton<DeleteExpenseUseCase>(
    () => DeleteExpenseUseCase(getIt<ExpenseRepository>()),
  );
  getIt.registerLazySingleton<AddExpenseUseCase>(
    () => AddExpenseUseCase(getIt<ExpenseRepository>()),
  );
  getIt.registerFactory<WatchExpensesCubit>(
    () => WatchExpensesCubit(getIt<WatchExpensesUseCase>()),
  );
  getIt.registerFactory<UpdateExpenseCubit>(
    () => UpdateExpenseCubit(getIt<UpdateExpenseUseCase>()),
  );
  getIt.registerFactory<DeleteExpenseCubit>(
    () => DeleteExpenseCubit(getIt<DeleteExpenseUseCase>()),
  );

  getIt.registerLazySingleton<ExpensesCategoriesRepository>(
    () => ExpensesCategoriesRepositoryImpl(
      localDataSource: getIt<ExpensesCategoriesLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<WatchExpensesCategoriesUseCase>(
    () => WatchExpensesCategoriesUseCase(getIt<ExpensesCategoriesRepository>()),
  );
  getIt.registerFactory<WatchExpensesCategoriesCubit>(
    () => WatchExpensesCategoriesCubit(getIt<WatchExpensesCategoriesUseCase>()),
  );
  getIt.registerFactory<AddExpenseCubit>(
    () => AddExpenseCubit(getIt<AddExpenseUseCase>()),
  );
}
