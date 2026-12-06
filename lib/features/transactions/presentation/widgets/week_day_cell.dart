import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class WeekDayCell extends StatelessWidget {
  final DateTime day;
  final bool isSelected;
  final bool isToday;
  final bool isDimmed;
  final bool isEnabled;
  final VoidCallback onTap;

  const WeekDayCell({
    super.key,
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.isDimmed,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final box = ScreenSize.height * 0.05;
    final Color textColor;
    if (isSelected) {
      textColor = Colors.white;
    } else if (!isEnabled) {
      textColor = Colors.grey.shade300;
    } else if (isDimmed) {
      textColor = Colors.grey.shade400;
    } else {
      textColor = HomePalette.textDark;
    }

    return Semantics(
      button: true,
      enabled: isEnabled,
      selected: isSelected,
      label: '${day.day}/${day.month}/${day.year}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: isEnabled ? onTap : null,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: box,
            height: box,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? HomePalette.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(ScreenSize.height * 0.014),
              border: (isToday && !isSelected)
                  ? Border.all(color: HomePalette.primary, width: 1.2)
                  : null,
            ),
            child: Text(
              '${day.day}',
              style: TextStyle(
                fontSize: ScreenSize.height * 0.0175,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
