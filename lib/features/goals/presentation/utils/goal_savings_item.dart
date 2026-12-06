import 'package:monex/features/goals/domain/entities/goal_entity.dart';

/// A goal together with the total savings recorded for it.
class GoalSavingsItem {
  final GoalEntity goal;
  final double savedAmount;

  const GoalSavingsItem({required this.goal, required this.savedAmount});

  double get targetAmount => goal.targetAmount;

  /// True once savings reach the target. This never changes the goal status:
  /// completing a goal always requires explicit confirmation.
  bool get isTargetReached => targetAmount > 0 && savedAmount >= targetAmount;

  /// Fill ratio for progress bars, always within 0..1.
  double get progress {
    if (targetAmount <= 0) return 0;
    return (savedAmount / targetAmount).clamp(0.0, 1.0).toDouble();
  }

  /// Percentage shown to the user, within 0..100. It only shows 100 when the
  /// target is actually reached.
  int get percent {
    if (isTargetReached) return 100;
    if (targetAmount <= 0) return 0;
    return (savedAmount * 100 / targetAmount).floor().clamp(0, 99).toInt();
  }
}
