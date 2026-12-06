import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/month_arrow_button.dart';
import 'package:monex/features/transactions/presentation/widgets/week_day_cell.dart';

/// Compact week calendar. The arrows move one week at a time, tapping the
/// month label opens the full date picker, and future dates are disabled.
class WeekDatePicker extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onChanged;

  const WeekDatePicker({
    super.key,
    required this.selectedDate,
    required this.onChanged,
  });

  @override
  State<WeekDatePicker> createState() => _WeekDatePickerState();
}

class _WeekDatePickerState extends State<WeekDatePicker> {
  static const List<String> _weekdayLabels = [
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
    'Su',
  ];

  late DateTime _weekStart = _startOfWeek(widget.selectedDate);

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime _startOfWeek(DateTime date) =>
      DateTime(date.year, date.month, date.day - (date.weekday - 1));

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _openFullPicker() async {
    final today = _dateOnly(DateTime.now());
    final initial =
        widget.selectedDate.isAfter(today) ? today : widget.selectedDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: today,
      builder: _themedPicker,
    );
    if (picked == null || !mounted) return;

    setState(() => _weekStart = _startOfWeek(picked));
    widget.onChanged(_dateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    final today = _dateOnly(DateTime.now());
    final days = [
      for (var i = 0; i < 7; i++)
        DateTime(_weekStart.year, _weekStart.month, _weekStart.day + i),
    ];
    final labelDay = days[3];
    final nextWeekStart =
        DateTime(_weekStart.year, _weekStart.month, _weekStart.day + 7);

    return HomeSurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              MonthArrowButton(
                icon: Icons.chevron_left_rounded,
                label: 'Previous week',
                isEnabled: true,
                onTap: () => setState(() {
                  _weekStart = DateTime(
                    _weekStart.year,
                    _weekStart.month,
                    _weekStart.day - 7,
                  );
                }),
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _openFullPicker,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          DateFormat('MMMM - yyyy', 'en_US').format(labelDay),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0178,
                            fontWeight: FontWeight.w700,
                            color: HomePalette.textDark,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: ScreenSize.height * 0.026,
                        color: HomePalette.primary,
                      ),
                    ],
                  ),
                ),
              ),
              MonthArrowButton(
                icon: Icons.chevron_right_rounded,
                label: 'Next week',
                isEnabled: !nextWeekStart.isAfter(today),
                onTap: () => setState(() => _weekStart = nextWeekStart),
              ),
            ],
          ),
          SizedBox(height: ScreenSize.height * 0.016),
          Row(
            children: [
              for (final label in _weekdayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: ScreenSize.height * 0.0148,
                        fontWeight: FontWeight.w700,
                        color: HomePalette.textDark,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: ScreenSize.height * 0.008),
          Row(
            children: [
              for (final day in days)
                Expanded(
                  child: WeekDayCell(
                    day: day,
                    isSelected: _isSameDay(day, widget.selectedDate),
                    isToday: _isSameDay(day, today),
                    isDimmed: day.month != labelDay.month,
                    isEnabled: !day.isAfter(today),
                    onTap: () => widget.onChanged(day),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _themedPicker(BuildContext context, Widget? child) {
  const blue = HomePalette.primary;

  return Theme(
    data: Theme.of(context).copyWith(
      colorScheme: Theme.of(context).colorScheme.copyWith(
            primary: blue,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: HomePalette.textDark,
          ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.white,
        headerBackgroundColor: Colors.white,
        headerForegroundColor: HomePalette.textDark,
        todayBorder: const BorderSide(color: blue, width: 1),
        todayForegroundColor: WidgetStateColor.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? Colors.white : blue,
        ),
        dayForegroundColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.white
              : HomePalette.textDark,
        ),
        dayBackgroundColor: WidgetStateColor.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? blue : Colors.transparent,
        ),
        yearForegroundColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.white
              : HomePalette.textDark,
        ),
        yearBackgroundColor: WidgetStateColor.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? blue : Colors.transparent,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.022),
        ),
      ),
    ),
    child: child!,
  );
}
