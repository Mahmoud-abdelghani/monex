import 'dart:math' as math;

import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';

/// Totals and history for one goal, derived from the complete savings list
/// delivered by the existing savings stream.
class GoalDetailsData {
  final GoalSavingsItem summary;

  /// Savings that belong to the goal, newest first.
  final List<SavingEntity> savings;

  const GoalDetailsData({required this.summary, required this.savings});

  double get totalSaved => summary.savedAmount;

  double get remaining => math.max(summary.targetAmount - totalSaved, 0);

  factory GoalDetailsData.from({
    required GoalEntity goal,
    required List<SavingEntity> allSavings,
  }) {
    final savings = allSavings
        .where((saving) => saving.goalId == goal.id)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    var total = 0.0;
    for (final saving in savings) {
      total += saving.amount;
    }

    return GoalDetailsData(
      summary: GoalSavingsItem(goal: goal, savedAmount: total),
      savings: savings,
    );
  }
}
