import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class GoalProgressBar extends StatelessWidget {
  final double progress;
  final Color color;

  /// Bar thickness as a fraction of the screen height.
  final double height;

  const GoalProgressBar({
    super.key,
    required this.progress,
    required this.color,
    this.height = 0.012,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: 0,
        end: progress.clamp(0.0, 1.0).toDouble(),
      ),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(ScreenSize.height),
          child: LinearProgressIndicator(
            value: value,
            minHeight: ScreenSize.height * height,
            backgroundColor: HomePalette.track,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        );
      },
    );
  }
}
