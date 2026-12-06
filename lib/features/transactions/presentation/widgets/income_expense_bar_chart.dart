import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/cash_flow_legend_item.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';

class IncomeExpenseBarChart extends StatelessWidget {
  final double income;
  final double expense;

  const IncomeExpenseBarChart({
    super.key,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    if (income <= 0 && expense <= 0) {
      return const SectionEmptyView(
        icon: Icons.bar_chart_rounded,
        title: 'Nothing to compare yet',
        message:
            'Add income or expenses in this month to see how they compare.',
      );
    }

    final entries = [
      (label: 'Income', value: income, color: HomePalette.income),
      (label: 'Expenses', value: expense, color: HomePalette.expense),
    ];
    final chartMax = math.max(income, expense) * 1.15;
    final net = income - expense;

    return HomeSurfaceCard(
      child: Column(
        children: [
          SizedBox(
            height: ScreenSize.height * 0.2,
            child: BarChart(
              BarChartData(
                minY: 0,
                maxY: chartMax,
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(enabled: false),
                titlesData: const FlTitlesData(show: false),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: [
                  for (var i = 0; i < entries.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: entries[i].value,
                          width: ScreenSize.width * 0.17,
                          color: entries[i].color,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(ScreenSize.height * 0.012),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: chartMax,
                            color: HomePalette.track,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
            ),
          ),
          SizedBox(height: ScreenSize.height * 0.014),
          Row(
            children: [
              for (final entry in entries)
                Expanded(
                  child: Column(
                    children: [
                      CashFlowLegendItem(
                        color: entry.color,
                        label: entry.label,
                      ),
                      SizedBox(height: ScreenSize.height * 0.004),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          AmountFormatter.money(entry.value),
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0185,
                            fontWeight: FontWeight.w800,
                            color: HomePalette.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: ScreenSize.height * 0.014),
          const Divider(height: 1, color: HomePalette.track),
          SizedBox(height: ScreenSize.height * 0.012),
          Row(
            children: [
              Text(
                'Net this month',
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.0155,
                  color: HomePalette.textGrey,
                ),
              ),
              SizedBox(width: ScreenSize.width * 0.03),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      AmountFormatter.signedMoney(net),
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: ScreenSize.height * 0.0178,
                        fontWeight: FontWeight.w800,
                        color: net > 0
                            ? HomePalette.income
                            : (net < 0
                                ? HomePalette.expense
                                : HomePalette.textDark),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
