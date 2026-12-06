import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/di/core_dependency_injection.dart';
import 'package:monex/core/di/injection_container.dart';
import 'package:monex/core/local/database/dao/budget_dao.dart';
import 'package:monex/core/notifications/di/notifications_dependency_injection.dart';
import 'package:monex/core/notifications/notification_service.dart';
import 'package:monex/core/sync/sync_coordinator.dart';
import 'package:monex/core/sync/sync_engine.dart';
import 'package:monex/features/auth/di/auth_depenency_injection.dart';
import 'package:monex/features/auth/presentation/cubit/change_password_cubit.dart';
import 'package:monex/features/auth/presentation/cubit/login_with_email_password_cubit.dart';
import 'package:monex/features/auth/presentation/cubit/logout_cubit.dart';
import 'package:monex/features/auth/presentation/cubit/register_cubit.dart';
import 'package:monex/features/auth/presentation/cubit/send_email_reset_password_cubit.dart';
import 'package:monex/features/auth/presentation/cubit/sign_in_with_google_cubit.dart';
import 'package:monex/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:monex/features/auth/presentation/screens/login_screen.dart';
import 'package:monex/features/auth/presentation/screens/password_updated_screen.dart';
import 'package:monex/features/auth/presentation/screens/register_screen.dart';
import 'package:monex/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:monex/features/auth/presentation/screens/verification_screen.dart';
import 'package:monex/features/budget/di/budget_dependency_injection.dart';
import 'package:monex/features/budget/presentation/cubit/create_budget_cubit.dart';
import 'package:monex/features/budget/presentation/cubit/get_current_budget_cubit.dart';
import 'package:monex/features/budget/presentation/cubit/update_budget_cubit.dart';
import 'package:monex/features/budget/presentation/cubit/watch_budget_cubit.dart';
import 'package:monex/features/expense/di/expense_dependency_injection.dart';
import 'package:monex/features/expense/presentation/cubit/add_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/delete_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/update_expense_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_categories_cubit.dart';
import 'package:monex/features/expense/presentation/cubit/watch_expenses_cubit.dart';
import 'package:monex/features/expense/presentation/screens/add_expense_screen.dart';
import 'package:monex/features/goals/di/goals_dependency_injection.dart';
import 'package:monex/features/goals/presentation/cubit/add_goal_cubit.dart';
import 'package:monex/features/goals/presentation/cubit/complete_goal_cubit.dart';
import 'package:monex/features/goals/presentation/cubit/delete_goal_cubit.dart';
import 'package:monex/features/goals/presentation/cubit/update_goal_cubit.dart';
import 'package:monex/features/goals/presentation/cubit/watch_goal_cubit.dart';
import 'package:monex/features/goals/presentation/screens/add_goal_screen.dart';
import 'package:monex/features/goals/presentation/screens/goal_details_screen.dart';
import 'package:monex/features/home/presentation/screens/create_budget_screen.dart';
import 'package:monex/features/home/presentation/screens/home_screen.dart';
import 'package:monex/features/home/presentation/screens/main_screen.dart';
import 'package:monex/features/income/di/incomes_dependency_injection.dart';
import 'package:monex/features/income/presentation/cubit/add_income_cubit.dart';
import 'package:monex/features/income/presentation/cubit/delete_income_cubit.dart';
import 'package:monex/features/income/presentation/cubit/update_income_cubit.dart';
import 'package:monex/features/income/presentation/cubit/watch_incomes_categories_cubit.dart';
import 'package:monex/features/income/presentation/cubit/watch_incomes_cubit.dart';
import 'package:monex/features/income/presentation/screens/add_income_screen.dart';
import 'package:monex/features/reminders/di/reminders_dependency_injection.dart';
import 'package:monex/features/reminders/presentation/cubit/add_reminder_cubit.dart';
import 'package:monex/features/reminders/presentation/cubit/delete_reminder_cubit.dart';
import 'package:monex/features/reminders/presentation/cubit/get_reminder_by_id_cubit.dart';
import 'package:monex/features/reminders/presentation/cubit/reschedule_reminder_cubit.dart';
import 'package:monex/features/reminders/presentation/cubit/update_reminder_cubit.dart';
import 'package:monex/features/reminders/presentation/cubit/watch_reminder_cubit.dart';
import 'package:monex/features/reminders/presentation/screens/add_reminder_screen.dart';
import 'package:monex/features/reminders/presentation/screens/reminders_list_screen.dart';
import 'package:monex/features/savings/di/savings_dependency_injection.dart';
import 'package:monex/features/savings/presentation/cubit/add_saving_cubit.dart';
import 'package:monex/features/savings/presentation/cubit/delete_saving_cubit.dart';
import 'package:monex/features/savings/presentation/cubit/get_savings_by_goal_id_cubit.dart';
import 'package:monex/features/savings/presentation/cubit/update_saving_cubit.dart';
import 'package:monex/features/savings/presentation/cubit/watch_savings_cubit.dart';
import 'package:monex/features/transactions/presentation/screens/expenses_management_screen.dart';
import 'package:monex/features/transactions/presentation/screens/incomes_management_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void setupDependencies() {
  registerCoreDependencies();
  registerNotificationsDependencies();
  registerAuthDependencies();
  registerExpenseDependencies();
  registerIncomesDependencies();
  registerGoalsDependencies();
  registerSavingsDependencies();
  registerBudgetDependencies();
  registerRemindersDependencies();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();

  await Supabase.initialize(
    url: 'https://cnuoluqzsdycntejglgr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNudW9sdXF6c2R5Y250ZWpnbGdyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc4MzQwNjIsImV4cCI6MjA5MzQxMDA2Mn0.XoLJZtrY-QgvanX_EdhTojo4jqWHYKRgbxHexFSbwZM',
  );

  getIt<SupabaseClient>().auth.onAuthStateChange.listen((data) {
    try {
      final event = data.event;
      final session = data.session;

      /// Password Recovery Flow
      if (event == AuthChangeEvent.passwordRecovery) {
        navigatorKey.currentState?.pushNamed(ResetPasswordScreen.routeName);
      }

      /// Email Verification / OAuth Login Flow
      if (event == AuthChangeEvent.signedIn && session != null) {
        navigatorKey.currentState?.pushNamedAndRemoveUntil(
          HomeScreen.routeName,
          (route) => false,
        );
      }

      /// Logout Flow
      if (event == AuthChangeEvent.signedOut) {
        navigatorKey.currentState?.pushNamedAndRemoveUntil(
          LoginScreen.routeName,
          (route) => false,
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  });

  await getIt<NotificationService>().initialize();

  final syncCoordinator = getIt<SyncCoordinator>();
  await syncCoordinator.start();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Build a smooth fade transition for auth screens.
  static Route<dynamic> _fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: const Duration(milliseconds: 260),
      reverseTransitionDuration: const Duration(milliseconds: 200),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<RegisterCubit>()),
        BlocProvider(create: (context) => getIt<LoginWithEmailPasswordCubit>()),
        BlocProvider(create: (context) => getIt<SignInWithGoogleCubit>()),
        BlocProvider(create: (context) => getIt<LogoutCubit>()),
        BlocProvider(create: (context) => getIt<SendEmailResetPasswordCubit>()),
        BlocProvider(create: (context) => getIt<ChangePasswordCubit>()),
        BlocProvider(
          create: (context) => getIt<WatchExpensesCubit>()..watchExpenses(),
        ),
        BlocProvider(create: (context) => getIt<AddExpenseCubit>()),
        BlocProvider(create: (context) => getIt<UpdateExpenseCubit>()),
        BlocProvider(create: (context) => getIt<DeleteExpenseCubit>()),
        BlocProvider(
          create: (context) => getIt<WatchIncomesCubit>()..watchIncomes(),
        ),
        BlocProvider(create: (context) => getIt<AddIncomeCubit>()),
        BlocProvider(create: (context) => getIt<UpdateIncomeCubit>()),
        BlocProvider(create: (context) => getIt<DeleteIncomeCubit>()),

        BlocProvider(
          create: (context) => getIt<WatchGoalCubit>()..watchGoals(),
        ),
        BlocProvider(create: (context) => getIt<AddGoalCubit>()),
        BlocProvider(create: (context) => getIt<UpdateGoalCubit>()),
        BlocProvider(create: (context) => getIt<DeleteGoalCubit>()),
        BlocProvider(create: (context) => getIt<CompleteGoalCubit>()),

        BlocProvider(
          create: (context) => getIt<WatchSavingsCubit>()..watchSavings(),
        ),
        BlocProvider(create: (context) => getIt<AddSavingCubit>()),
        BlocProvider(create: (context) => getIt<UpdateSavingCubit>()),
        BlocProvider(create: (context) => getIt<DeleteSavingCubit>()),
        BlocProvider(create: (context) => getIt<GetSavingsByGoalIdCubit>()),
        BlocProvider(
          create: (context) => getIt<WatchBudgetCubit>()..watchBudget(),
        ),
        BlocProvider(create: (context) => getIt<CreateBudgetCubit>()),
        BlocProvider(create: (context) => getIt<UpdatebudgetCubit>()),
        BlocProvider(create: (context) => getIt<GetCurrentBudgetCubit>()),
        BlocProvider(create: (context) => getIt<AddReminderCubit>()),
        BlocProvider(create: (context) => getIt<UpdateReminderCubit>()),
        BlocProvider(create: (context) => getIt<DeleteReminderCubit>()),
        BlocProvider(create: (context) => getIt<GetReminderByIdCubit>()),
        BlocProvider(
          create: (context) => getIt<WatchReminderCubit>()..watchReminders(),
        ),
        BlocProvider(create: (context) => getIt<RescheduleReminderCubit>()),
        BlocProvider(
          create: (context) =>
              getIt<WatchIncomesCategoriesCubit>()..watchCategories(),
        ),
        BlocProvider(
          create: (context) =>
              getIt<WatchExpensesCategoriesCubit>()..watchCategories(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        onGenerateRoute: (settings) {
          final routeName = settings.name ?? '';

          // Handle deep links such as:
          // /?code=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
          final uri = Uri.tryParse(routeName);

          if (uri != null && uri.path == '/') {
            return _fadeRoute(
              getIt<SupabaseClient>().auth.currentUser != null
                  ? const HomeScreen()
                  : const LoginScreen(),
            );
          }

          switch (routeName) {
            case LoginScreen.routeName:
              return _fadeRoute(const LoginScreen());

            case RegisterScreen.routeName:
              return _fadeRoute(const RegisterScreen());

            case ForgotPasswordScreen.routeName:
              return _fadeRoute(const ForgotPasswordScreen());

            case ResetPasswordScreen.routeName:
              return _fadeRoute(const ResetPasswordScreen());

            case PasswordUpdatedScreen.routeName:
              return _fadeRoute(const PasswordUpdatedScreen());

            case EmailVerificationScreen.routeName:
              return _fadeRoute(const EmailVerificationScreen());

            case HomeScreen.routeName:
              return _fadeRoute(const HomeScreen());

            case CreateBudgetScreen.routeName:
              return _fadeRoute(const CreateBudgetScreen());

            case RemindersListScreen.routeName:
              return _fadeRoute(
                const RemindersListScreen(showBackButton: false),
              );

            case AddReminderScreen.routeName:
              return _fadeRoute(const AddReminderScreen());

            case MainScreen.routeName:
              return _fadeRoute(const MainScreen());

            case AddIncomeScreen.routeName:
              return _fadeRoute(const AddIncomeScreen());

            case AddExpenseScreen.routeName:
              return _fadeRoute(const AddExpenseScreen());

            case ExpensesManagementScreen.routeName:
              return _fadeRoute(const ExpensesManagementScreen());

            case IncomesManagementScreen.routeName:
              return _fadeRoute(const IncomesManagementScreen());

            case AddGoalScreen.routeName:
              return _fadeRoute(const AddGoalScreen());
            case GoalDetailsScreen.routeName:
              return _fadeRoute(const GoalDetailsScreen());
            default:
              return null;
          }
        },

        home: FutureBuilder(
          future: _handleLoginBudget(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return snapshot.data as Widget;
            } else {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
          },
        ),
      ),
    );
  }

  Future<Widget> _handleLoginBudget() async {
    if (getIt<SupabaseClient>().auth.currentUser != null) {
      if (await getIt<BudgetDao>().getCurrentBudget() == null) {
        await getIt<SyncEngine>().sync();
        if (await getIt<BudgetDao>().getCurrentBudget() == null) {
          return const CreateBudgetScreen();
        } else {
          getIt<WatchBudgetCubit>().watchBudget();
          return const MainScreen();
        }
      } else {
        getIt<WatchBudgetCubit>().watchBudget();
        return const MainScreen();
      }
    } else {
      return const LoginScreen();
    }
  }
}
