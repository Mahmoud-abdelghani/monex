import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/month_range.dart';
import 'package:monex/features/home/presentation/widgets/month_selector.dart';

/// Shows the shared month selector and rebuilds only [builder] when the
/// selected month changes. The month is clamped into [range], so a month that
/// stops being valid after a data change never reaches the UI.
class MonthScope extends StatelessWidget {
  final MonthRange range;
  final ValueNotifier<DateTime> selectedMonth;
  final Widget emptyView;
  final Widget Function(BuildContext context, DateTime month) builder;

  const MonthScope({
    super.key,
    required this.range,
    required this.selectedMonth,
    required this.emptyView,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    if (!range.hasTransactions) return emptyView;

    return ValueListenableBuilder<DateTime>(
      valueListenable: selectedMonth,
      builder: (context, value, _) {
        final month = range.clamp(value);

        return Column(
          children: [
            MonthSelector(
              selectedMonth: month,
              range: range,
              onChanged: (newMonth) => selectedMonth.value = newMonth,
            ),
            SizedBox(height: ScreenSize.height * 0.016),
            builder(context, month),
          ],
        );
      },
    );
  }
}
