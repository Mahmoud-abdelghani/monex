import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_progress_bar.dart';
import 'package:monex/features/goals/presentation/widgets/ready_to_complete_label.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';

class FeaturedGoalCard extends StatelessWidget {
  final GoalSavingsItem item;
  final VoidCallback onTap;

  const FeaturedGoalCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final accent = item.isTargetReached ? HomePalette.income : HomePalette.primary;
    final countdown = GoalFormatters.countdown(item.goal.deadline);

    return Semantics(
      button: true,
      label: 'Open goal ${item.goal.title}',
      child: GestureDetector(
        onTap: onTap,
        child: HomeSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenSize.width * 0.028,
                      vertical: ScreenSize.height * 0.005,
                    ),
                    decoration: BoxDecoration(
                      color: HomePalette.primary.withValues(alpha: 0.1),
                      borderRadius:
                          BorderRadius.circular(ScreenSize.height * 0.02),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: ScreenSize.height * 0.017,
                          color: HomePalette.primary,
                        ),
                        SizedBox(width: ScreenSize.width * 0.012),
                        Text(
                          'Nearest deadline',
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0138,
                            fontWeight: FontWeight.w700,
                            color: HomePalette.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.grey.shade500,
                    size: ScreenSize.height * 0.028,
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.016),
              Text(
                item.goal.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.0245,
                  fontWeight: FontWeight.w800,
                  color: HomePalette.textDark,
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.008),
              Row(
                children: [
                  Icon(
                    Icons.event_outlined,
                    size: ScreenSize.height * 0.0175,
                    color: HomePalette.textGrey,
                  ),
                  SizedBox(width: ScreenSize.width * 0.015),
                  Text(
                    GoalFormatters.date(item.goal.deadline),
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.0148,
                      color: HomePalette.textGrey,
                    ),
                  ),
                  SizedBox(width: ScreenSize.width * 0.025),
                  Flexible(
                    child: Text(
                      countdown.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: ScreenSize.height * 0.0148,
                        fontWeight: FontWeight.w700,
                        color: countdown.isOverdue
                            ? HomePalette.expense
                            : HomePalette.textDark,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.022),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${item.percent}%',
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.036,
                      fontWeight: FontWeight.w800,
                      color: accent,
                    ),
                  ),
                  SizedBox(width: ScreenSize.width * 0.03),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text.rich(
                          TextSpan(
                            text: AmountFormatter.number(item.savedAmount),
                            style: TextStyle(
                              fontSize: ScreenSize.height * 0.0195,
                              fontWeight: FontWeight.w800,
                              color: HomePalette.textDark,
                            ),
                            children: [
                              TextSpan(
                                text: ' / ${AmountFormatter.money(item.targetAmount)}',
                                style: TextStyle(
                                  fontSize: ScreenSize.height * 0.0165,
                                  fontWeight: FontWeight.w500,
                                  color: HomePalette.textGrey,
                                ),
                              ),
                            ],
                          ),
                          maxLines: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.012),
              GoalProgressBar(
                progress: item.progress,
                color: accent,
                height: 0.016,
              ),
              if (item.isTargetReached) ...[
                SizedBox(height: ScreenSize.height * 0.014),
                const ReadyToCompleteLabel(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
