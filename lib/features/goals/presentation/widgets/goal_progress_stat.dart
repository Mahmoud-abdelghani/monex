import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class GoalProgressStat extends StatelessWidget {
  final String label;
  final Widget child;

  const GoalProgressStat({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: ScreenSize.height * 0.0145,
            color: HomePalette.textGrey,
          ),
        ),
        SizedBox(height: ScreenSize.height * 0.005),
        FittedBox(fit: BoxFit.scaleDown, child: child),
      ],
    );
  }
}
