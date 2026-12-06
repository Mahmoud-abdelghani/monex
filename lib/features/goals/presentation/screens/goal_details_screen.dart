import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/widgets/add_saving_sheet.dart';
import 'package:monex/features/goals/presentation/widgets/delete_saving_dialog.dart';
import 'package:monex/features/goals/presentation/widgets/edit_saving_sheet.dart';
import 'package:monex/features/goals/presentation/widgets/goal_details_loader.dart';
import 'package:monex/features/goals/presentation/widgets/goal_overview_card.dart';
import 'package:monex/features/goals/presentation/widgets/goal_progress_section.dart';
import 'package:monex/features/goals/presentation/widgets/savings_history_section.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/section_error_view.dart';
import 'package:monex/features/transactions/presentation/widgets/add_transaction_fab.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_app_bar.dart';

/// Open it with [GoalDetailsScreen.open]. The goal can also arrive through
/// route arguments when the screen is registered as a named route. Savings are
/// only editable while the goal is active.
class GoalDetailsScreen extends StatelessWidget {
  final GoalEntity? goal;

  const GoalDetailsScreen({super.key, this.goal});

  static const String routeName = '/goal-details';

  /// Pushes the screen with the goal attached directly, so it does not depend
  /// on how the app's route table forwards arguments.
  static Future<void> open(BuildContext context, GoalEntity goal) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: routeName, arguments: goal),
        builder: (_) => GoalDetailsScreen(goal: goal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    final routeArguments = ModalRoute.of(context)?.settings.arguments;
    final goal = this.goal ?? (routeArguments is GoalEntity ? routeArguments : null);

    if (goal == null) {
      return Scaffold(
        backgroundColor: HomePalette.background,
        appBar: const TransactionsAppBar(title: 'Goal Details'),
        body: Padding(
          padding: EdgeInsets.all(ScreenSize.width * 0.05),
          child: const SectionErrorView(message: 'This goal could not be found.'),
        ),
      );
    }

    final canManageSavings = goal.status == GoalStatus.active;

    return Scaffold(
      backgroundColor: HomePalette.background,
      appBar: const TransactionsAppBar(title: 'Goal Details'),
      floatingActionButton: canManageSavings
          ? AddTransactionFab(
              label: 'Add saving',
              onPressed: () => AddSavingSheet.show(context, goal: goal),
            )
          : null,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.01,
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.14,
          ),
          child: Column(
            children: [
              GoalOverviewCard(goal: goal),
              SizedBox(height: ScreenSize.height * 0.02),
              GoalDetailsLoader(
                goal: goal,
                builder: (context, data) {
                  return Column(
                    children: [
                      GoalProgressSection(
                        item: data.summary,
                        remaining: data.remaining,
                        isCompleted: goal.status == GoalStatus.completed,
                      ),
                      SizedBox(height: ScreenSize.height * 0.03),
                      SavingsHistorySection(
                        savings: data.savings,
                        canManage: canManageSavings,
                        onEdit: (saving) => EditSavingSheet.show(
                          context,
                          goal: goal,
                          saving: saving,
                        ),
                        onDelete: (saving) => DeleteSavingDialog.show(
                          context,
                          saving: saving,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}