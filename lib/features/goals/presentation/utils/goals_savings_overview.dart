import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';

/// Everything the Goals & Savings screen shows, calculated in one pass from
/// the raw goals and savings lists delivered by the existing streams.
class GoalsSavingsOverview {
  /// Sum of savings that belong to active goals only.
  final double currentSavings;

  /// The active goal with the nearest deadline, if any.
  final GoalSavingsItem? featuredGoal;

  /// Active goals: those that reached their target first, then the rest by
  /// nearest deadline.
  final List<GoalSavingsItem> activeGoals;

  /// Completed goals, most recent deadline first.
  final List<GoalSavingsItem> completedGoals;

  const GoalsSavingsOverview({
    required this.currentSavings,
    required this.featuredGoal,
    required this.activeGoals,
    required this.completedGoals,
  });

  bool get isEmpty => activeGoals.isEmpty && completedGoals.isEmpty;

  factory GoalsSavingsOverview.build({
    required List<GoalEntity> goals,
    required List<SavingEntity> savings,
  }) {
    final totals = <String, double>{};
    for (final saving in savings) {
      totals.update(
        saving.goalId,
        (total) => total + saving.amount,
        ifAbsent: () => saving.amount,
      );
    }

    final active = <GoalSavingsItem>[];
    final completed = <GoalSavingsItem>[];
    var currentSavings = 0.0;

    for (final goal in goals) {
      final item = GoalSavingsItem(
        goal: goal,
        savedAmount: totals[goal.id] ?? 0,
      );

      switch (goal.status) {
        case GoalStatus.active:
          active.add(item);
          currentSavings += item.savedAmount;
        case GoalStatus.completed:
          completed.add(item);
        case GoalStatus.cancelled:
          break;
      }
    }

    final byDeadline = [...active]
      ..sort((a, b) => a.goal.deadline.compareTo(b.goal.deadline));
    completed.sort((a, b) => b.goal.deadline.compareTo(a.goal.deadline));

    return GoalsSavingsOverview(
      currentSavings: currentSavings,
      featuredGoal: byDeadline.isEmpty ? null : byDeadline.first,
      activeGoals: [
        ...byDeadline.where((item) => item.isTargetReached),
        ...byDeadline.where((item) => !item.isTargetReached),
      ],
      completedGoals: completed,
    );
  }
}
