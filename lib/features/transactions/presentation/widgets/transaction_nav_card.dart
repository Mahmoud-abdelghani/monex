import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

class TransactionNavCard extends StatelessWidget {
  final TransactionType type;
  final VoidCallback onTap;

  const TransactionNavCard({
    super.key,
    required this.type,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Expenses uses the brand gradient, incomes uses a light surface.
    final isFilled = !type.isIncome;
    final foreground = isFilled ? Colors.white : HomePalette.textDark;
    final iconCircle = ScreenSize.height * 0.045;

    return Semantics(
      button: true,
      label: 'Show ${type.plural}',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(ScreenSize.width * 0.04),
          decoration: BoxDecoration(
            gradient: isFilled ? HomePalette.primaryGradient : null,
            color: isFilled ? null : Colors.white,
            borderRadius: BorderRadius.circular(ScreenSize.height * 0.024),
            boxShadow: [
              BoxShadow(
                color: isFilled
                    ? HomePalette.primary.withValues(alpha: 0.3)
                    : Colors.black.withValues(alpha: 0.05),
                blurRadius: isFilled ? 18 : 16,
                offset: Offset(0, isFilled ? 8 : 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: iconCircle,
                    height: iconCircle,
                    decoration: BoxDecoration(
                      color: isFilled
                          ? Colors.white.withValues(alpha: 0.2)
                          : HomePalette.income.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      type.isIncome
                          ? Icons.arrow_downward_rounded
                          : Icons.arrow_upward_rounded,
                      color: isFilled ? Colors.white : HomePalette.income,
                      size: ScreenSize.height * 0.023,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: foreground.withValues(alpha: 0.7),
                    size: ScreenSize.height * 0.024,
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.022),
              Text(
                'Show ${type.plural}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.0185,
                  fontWeight: FontWeight.w700,
                  color: foreground,
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.004),
              Text(
                type.isIncome ? 'Review your earnings' : 'Review your spending',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.0138,
                  color: foreground.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
