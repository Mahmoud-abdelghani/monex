import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';

class CurrentSavingsCircle extends StatelessWidget {
  final double amount;
  final int activeGoalsCount;

  const CurrentSavingsCircle({
    super.key,
    required this.amount,
    required this.activeGoalsCount,
  });

  @override
  Widget build(BuildContext context) {
    final size = ScreenSize.height * 0.19;
    final hasFraction = amount != amount.roundToDouble();

    return Column(
      children: [
        Text(
          'Current Savings',
          style: TextStyle(
            fontSize: ScreenSize.height * 0.0185,
            fontWeight: FontWeight.w700,
            color: HomePalette.textDark,
          ),
        ),
        SizedBox(height: ScreenSize.height * 0.016),
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: amount),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return SizedBox(
              width: size * 1.35,
              height: size * 1.35,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size * 1.35,
                    height: size * 1.35,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: HomePalette.primary.withValues(alpha: 0.06),
                    ),
                  ),
                  Container(
                    width: size * 1.17,
                    height: size * 1.17,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: HomePalette.primary.withValues(alpha: 0.11),
                    ),
                  ),
                  Container(
                    width: size,
                    height: size,
                    padding: EdgeInsets.all(size * 0.12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: HomePalette.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: HomePalette.primary.withValues(alpha: 0.35),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              TransactionFormatters.animatedAmount(
                                value,
                                hasFraction: hasFraction,
                              ),
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: ScreenSize.height * 0.04,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              AmountFormatter.currency,
                              style: TextStyle(
                                fontSize: ScreenSize.height * 0.0165,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: ScreenSize.height * 0.012),
        Text(
          activeGoalsCount == 1
              ? 'Across 1 active goal'
              : 'Across $activeGoalsCount active goals',
          style: TextStyle(
            fontSize: ScreenSize.height * 0.0148,
            color: HomePalette.textGrey,
          ),
        ),
      ],
    );
  }
}
