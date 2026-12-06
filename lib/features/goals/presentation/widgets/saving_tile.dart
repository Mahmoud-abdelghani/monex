import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';

class SavingTile extends StatelessWidget {
  final SavingEntity saving;
  final Widget? trailing;

  const SavingTile({super.key, required this.saving, this.trailing});

  @override
  Widget build(BuildContext context) {
    final iconCircle = ScreenSize.height * 0.052;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.012),
      child: Row(
        children: [
          Container(
            width: iconCircle,
            height: iconCircle,
            decoration: BoxDecoration(
              color: HomePalette.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.savings_outlined,
              color: HomePalette.primary,
              size: ScreenSize.height * 0.026,
            ),
          ),
          SizedBox(width: ScreenSize.width * 0.035),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saving',
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0145,
                    fontWeight: FontWeight.w600,
                    color: HomePalette.textGrey,
                  ),
                ),
                SizedBox(height: ScreenSize.height * 0.002),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    AmountFormatter.money(saving.amount),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.0215,
                      fontWeight: FontWeight.w800,
                      color: HomePalette.income,
                    ),
                  ),
                ),
                SizedBox(height: ScreenSize.height * 0.002),
                Text(
                  GoalFormatters.date(saving.date),
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0145,
                    color: HomePalette.textGrey,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
