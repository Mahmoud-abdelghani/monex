import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/presentation/cubit/watch_goal_cubit.dart';
import 'package:monex/features/goals/presentation/utils/goals_savings_overview.dart';
import 'package:monex/features/home/presentation/widgets/section_error_view.dart';
import 'package:monex/features/home/presentation/widgets/section_loading_view.dart';
import 'package:monex/features/savings/presentation/cubit/watch_savings_cubit.dart';

/// Watches the existing goals and savings cubits. Totals are only calculated
/// once both streams have data, so incomplete data never produces numbers.
class GoalsDataLoader extends StatelessWidget {
  final Widget Function(BuildContext context, GoalsSavingsOverview overview)
      builder;

  const GoalsDataLoader({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    final goalsState = context.watch<WatchGoalCubit>().state;
    final savingsState = context.watch<WatchSavingsCubit>().state;

    if (goalsState is WatchGoalFailure) {
      return SectionErrorView(message: goalsState.message);
    }
    if (savingsState is WatchSavingsFailure) {
      return SectionErrorView(message: savingsState.message);
    }

    if (goalsState is WatchGoalSuccess && savingsState is WatchSavingsSuccess) {
      return builder(
        context,
        GoalsSavingsOverview.build(
          goals: goalsState.goals,
          savings: savingsState.savings,
        ),
      );
    }

    return const SectionLoadingView();
  }
}
