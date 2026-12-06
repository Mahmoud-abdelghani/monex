import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class GoalStatusPill extends StatelessWidget {
  final GoalStatus status;

  const GoalStatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = switch (status) {
      GoalStatus.active => ('Active', HomePalette.primary, Icons.bolt_rounded),
      GoalStatus.completed => (
          'Completed',
          HomePalette.income,
          Icons.check_circle_rounded,
        ),
      GoalStatus.cancelled => (
          'Cancelled',
          HomePalette.textGrey,
          Icons.block_rounded,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenSize.width * 0.028,
        vertical: ScreenSize.height * 0.005,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.02),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: ScreenSize.height * 0.0175, color: color),
          SizedBox(width: ScreenSize.width * 0.012),
          Text(
            label,
            style: TextStyle(
              fontSize: ScreenSize.height * 0.0145,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
