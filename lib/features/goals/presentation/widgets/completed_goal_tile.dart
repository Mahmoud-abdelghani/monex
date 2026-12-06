import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_amounts_row.dart';
import 'package:monex/features/goals/presentation/widgets/goal_progress_bar.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class CompletedGoalTile extends StatelessWidget {
  final GoalSavingsItem item;
  final VoidCallback onTap;

  const CompletedGoalTile({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final iconBox = ScreenSize.height * 0.05;

    return Semantics(
      button: true,
      label: 'Open completed goal ${item.goal.title}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenSize.width * 0.02,
            vertical: ScreenSize.height * 0.014,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: iconBox,
                height: iconBox,
                decoration: const BoxDecoration(
                  color: HomePalette.income,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: ScreenSize.height * 0.028,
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
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: ScreenSize.width * 0.024,
                            vertical: ScreenSize.height * 0.004,
                          ),
                          decoration: BoxDecoration(
                            color: HomePalette.income.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(ScreenSize.height * 0.02),
                          ),
                          child: Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: ScreenSize.height * 0.0135,
                              fontWeight: FontWeight.w700,
                              color: HomePalette.income,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenSize.height * 0.01),
                    const GoalProgressBar(
                      progress: 1,
                      color: HomePalette.income,
                      height: 0.013,
                    ),
                    SizedBox(height: ScreenSize.height * 0.008),
                    GoalAmountsRow(
                      savedAmount: item.savedAmount,
                      targetAmount: item.targetAmount,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
