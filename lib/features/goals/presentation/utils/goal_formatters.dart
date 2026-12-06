import 'package:intl/intl.dart';
import 'package:monex/core/enums/contribution_period.dart';

class GoalCountdown {
  final String label;
  final bool isOverdue;

  const GoalCountdown({required this.label, required this.isOverdue});
}

abstract final class GoalFormatters {
  static final DateFormat _date = DateFormat('d MMM yyyy', 'en_US');

  static String date(DateTime value) => _date.format(value.toLocal());

  static String periodLabel(ContributionPeriod period) => switch (period) {
        ContributionPeriod.none => 'None',
        ContributionPeriod.daily => 'Daily',
        ContributionPeriod.weekly => 'Weekly',
        ContributionPeriod.monthly => 'Monthly',
        ContributionPeriod.yearly => 'Yearly',
      };

  static GoalCountdown countdown(DateTime deadline, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final due = deadline.toLocal();

    // UTC dates avoid daylight-saving shifts when counting whole days.
    final days = DateTime.utc(due.year, due.month, due.day)
        .difference(DateTime.utc(current.year, current.month, current.day))
        .inDays;

    if (days < 0) {
      final late = -days;
      return GoalCountdown(
        label: late == 1 ? 'Overdue by 1 day' : 'Overdue by $late days',
        isOverdue: true,
      );
    }
    if (days == 0) {
      return const GoalCountdown(label: 'Due today', isOverdue: false);
    }
    return GoalCountdown(
      label: days == 1 ? '1 day left' : '$days days left',
      isOverdue: false,
    );
  }
}
