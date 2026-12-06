import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/goals/presentation/widgets/goal_info_row.dart';
import 'package:monex/features/goals/presentation/widgets/goal_status_pill.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';

class GoalOverviewCard extends StatelessWidget {
  final GoalEntity goal;

  const GoalOverviewCard({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    final countdown = goal.status == GoalStatus.active
        ? GoalFormatters.countdown(goal.deadline)
        : null;

    return HomeSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  goal.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0255,
                    fontWeight: FontWeight.w800,
                    color: HomePalette.textDark,
                  ),
                ),
              ),
              SizedBox(width: ScreenSize.width * 0.03),
              GoalStatusPill(status: goal.status),
            ],
          ),
          SizedBox(height: ScreenSize.height * 0.01),
          const Divider(height: 1, color: HomePalette.track),
          GoalInfoRow(
            icon: Icons.flag_outlined,
            label: 'Target',
            value: AmountFormatter.money(goal.targetAmount),
          ),
          const Divider(height: 1, color: HomePalette.track),
          GoalInfoRow(
            icon: Icons.event_outlined,
            label: 'Deadline',
            value: GoalFormatters.date(goal.deadline),
            note: countdown?.label,
            noteColor:
                countdown?.isOverdue == true ? HomePalette.expense : null,
          ),
          const Divider(height: 1, color: HomePalette.track),
          GoalInfoRow(
            icon: Icons.repeat_rounded,
            label: 'Contribution',
            value: GoalFormatters.periodLabel(goal.contributionPeriod),
          ),
        ],
      ),
    );
  }
}
