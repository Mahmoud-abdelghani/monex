import 'package:monex/core/enums/contribution_period.dart';

/// Values collected by the goal forms (add and edit).
class GoalFormValues {
  final String title;
  final double targetAmount;
  final ContributionPeriod contributionPeriod;
  final DateTime deadline;

  const GoalFormValues({
    required this.title,
    required this.targetAmount,
    required this.contributionPeriod,
    required this.deadline,
  });
}
