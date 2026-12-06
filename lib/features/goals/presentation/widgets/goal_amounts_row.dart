import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class GoalAmountsRow extends StatelessWidget {
  final double savedAmount;
  final double targetAmount;

  const GoalAmountsRow({
    super.key,
    required this.savedAmount,
    required this.targetAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            AmountFormatter.money(savedAmount),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: ScreenSize.height * 0.0148,
              fontWeight: FontWeight.w700,
              color: HomePalette.textDark,
            ),
          ),
        ),
        SizedBox(width: ScreenSize.width * 0.02),
        Flexible(
          child: Text(
            AmountFormatter.money(targetAmount),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: ScreenSize.height * 0.0148,
              color: HomePalette.textGrey,
            ),
          ),
        ),
      ],
    );
  }
}
