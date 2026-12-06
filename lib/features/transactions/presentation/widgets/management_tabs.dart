import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class ManagementTabs extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const ManagementTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final lastIndex = labels.length - 1;
    final indicatorX = lastIndex <= 0 ? -1.0 : -1 + 2 * selectedIndex / lastIndex;

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(i),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: ScreenSize.height * 0.014,
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: ScreenSize.height * 0.0185,
                        fontWeight: i == selectedIndex
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: i == selectedIndex
                            ? HomePalette.textDark
                            : HomePalette.textGrey,
                      ),
                      child: Text(labels[i]),
                    ),
                  ),
                ),
              ),
          ],
        ),
        Stack(
          children: [
            Container(height: 2, color: HomePalette.track),
            AnimatedAlign(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment(indicatorX, 0),
              child: FractionallySizedBox(
                widthFactor: 1 / labels.length,
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: HomePalette.primary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
