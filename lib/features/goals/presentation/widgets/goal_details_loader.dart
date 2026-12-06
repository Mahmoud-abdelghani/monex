import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/utils/goal_details_data.dart';
import 'package:monex/features/home/presentation/widgets/section_error_view.dart';
import 'package:monex/features/home/presentation/widgets/section_loading_view.dart';
import 'package:monex/features/savings/presentation/cubit/watch_savings_cubit.dart';

/// Watches the existing savings stream and filters it for [goal]. Nothing is
/// calculated until the stream has data, so totals are never partial.
class GoalDetailsLoader extends StatelessWidget {
  final GoalEntity goal;
  final Widget Function(BuildContext context, GoalDetailsData data) builder;

  const GoalDetailsLoader({
    super.key,
    required this.goal,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final state = context.watch<WatchSavingsCubit>().state;

    if (state is WatchSavingsFailure) {
      return SectionErrorView(message: state.message);
    }
    if (state is WatchSavingsSuccess) {
      return builder(
        context,
        GoalDetailsData.from(goal: goal, allSavings: state.savings),
      );
    }
    return const SectionLoadingView();
  }
}
