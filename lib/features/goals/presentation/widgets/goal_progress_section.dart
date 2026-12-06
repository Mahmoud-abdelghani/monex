import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_progress_stat.dart';
import 'package:monex/features/goals/presentation/widgets/ready_to_complete_label.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';

/// Circular progress plus the saved / remaining / target figures. Values
/// animate from their previous value, so a stream update never restarts them
/// from zero.
class GoalProgressSection extends StatelessWidget {
  final GoalSavingsItem item;
  final double remaining;
  final bool isCompleted;

  const GoalProgressSection({
    super.key,
    required this.item,
    required this.remaining,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final reached = item.isTargetReached || isCompleted;
    final accent = reached ? HomePalette.income : HomePalette.primary;
    final ringSize = ScreenSize.height * 0.2;
    final savedHasFraction = item.savedAmount != item.savedAmount.roundToDouble();
    final progress = isCompleted ? 1.0 : item.progress;
    final percent = isCompleted ? 100 : item.percent;

    return HomeSurfaceCard(
      child: Column(
        children: [
          SizedBox(
            width: ringSize,
            height: ringSize,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progress),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                final shownPercent =
                    value >= progress ? percent : (value * 100).floor().clamp(0, 99);

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: value,
                      strokeWidth: ScreenSize.height * 0.014,
                      strokeCap: StrokeCap.round,
                      backgroundColor: HomePalette.track,
                      valueColor: AlwaysStoppedAnimation<Color>(accent),
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$shownPercent%',
                            style: TextStyle(
                              fontSize: ScreenSize.height * 0.04,
                              fontWeight: FontWeight.w800,
                              color: accent,
                            ),
                          ),
                          Text(
                            'saved',
                            style: TextStyle(
                              fontSize: ScreenSize.height * 0.0155,
                              color: HomePalette.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (item.isTargetReached && !isCompleted) ...[
            SizedBox(height: ScreenSize.height * 0.018),
            const ReadyToCompleteLabel(),
          ],
          SizedBox(height: ScreenSize.height * 0.022),
          const Divider(height: 1, color: HomePalette.track),
          SizedBox(height: ScreenSize.height * 0.016),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: GoalProgressStat(
                  label: 'Saved',
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: item.savedAmount),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => Text(
                      '${TransactionFormatters.animatedAmount(value, hasFraction: savedHasFraction)} ${AmountFormatter.currency}',
                      maxLines: 1,
                      style: _valueStyle(accent),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GoalProgressStat(
                  label: 'Remaining',
                  child: Text(
                    AmountFormatter.money(remaining),
                    maxLines: 1,
                    style: _valueStyle(HomePalette.textDark),
                  ),
                ),
              ),
              Expanded(
                child: GoalProgressStat(
                  label: 'Target',
                  child: Text(
                    AmountFormatter.money(item.targetAmount),
                    maxLines: 1,
                    style: _valueStyle(HomePalette.textDark),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static TextStyle _valueStyle(Color color) => TextStyle(
        fontSize: ScreenSize.height * 0.0165,
        fontWeight: FontWeight.w800,
        color: color,
      );
}