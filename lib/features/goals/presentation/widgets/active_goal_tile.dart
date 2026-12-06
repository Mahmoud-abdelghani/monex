import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_actions_menu.dart';
import 'package:monex/features/goals/presentation/widgets/goal_amounts_row.dart';
import 'package:monex/features/goals/presentation/widgets/goal_progress_bar.dart';
import 'package:monex/features/goals/presentation/widgets/ready_to_complete_label.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class ActiveGoalTile extends StatelessWidget {
  final GoalSavingsItem item;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onComplete;
  final VoidCallback onDelete;

  const ActiveGoalTile({
    super.key,
    required this.item,
    required this.onTap,
    required this.onEdit,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final reached = item.isTargetReached;
    final accent = reached ? HomePalette.income : HomePalette.primary;
    final iconBox = ScreenSize.height * 0.05;

    return Semantics(
      button: true,
      label: 'Open goal ${item.goal.title}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.004),
          padding: EdgeInsets.symmetric(
            horizontal: ScreenSize.width * 0.02,
            vertical: ScreenSize.height * 0.01,
          ),
          decoration: BoxDecoration(
            color: reached
                ? HomePalette.income.withValues(alpha: 0.07)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(ScreenSize.height * 0.018),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: iconBox,
                height: iconBox,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(ScreenSize.height * 0.014),
                ),
                child: Icon(
                  reached ? Icons.task_alt_rounded : Icons.flag_rounded,
                  color: accent,
                  size: ScreenSize.height * 0.026,
                ),
              ),
              SizedBox(width: ScreenSize.width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.goal.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: ScreenSize.height * 0.0185,
                              fontWeight: FontWeight.w700,
                              color: HomePalette.textDark,
                            ),
                          ),
                        ),
                        SizedBox(width: ScreenSize.width * 0.02),
                        Text(
                          '${item.percent}%',
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0158,
                            fontWeight: FontWeight.w800,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenSize.height * 0.01),
                    GoalProgressBar(
                      progress: item.progress,
                      color: accent,
                      height: 0.013,
                    ),
                    SizedBox(height: ScreenSize.height * 0.008),
                    GoalAmountsRow(
                      savedAmount: item.savedAmount,
                      targetAmount: item.targetAmount,
                    ),
                    if (reached) ...[
                      SizedBox(height: ScreenSize.height * 0.008),
                      const ReadyToCompleteLabel(),
                    ] else if (item.savedAmount <= 0) ...[
                      SizedBox(height: ScreenSize.height * 0.006),
                      Text(
                        'No savings yet',
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.0138,
                          color: HomePalette.textGrey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              GoalActionsMenu(
                onEdit: onEdit,
                onComplete: onComplete,
                onDelete: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
