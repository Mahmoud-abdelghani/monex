import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/utils/category_total.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/category_total_tile.dart';

class CategoryBreakdownView extends StatelessWidget {
  final List<TransactionItem> items;
  final TransactionType type;

  const CategoryBreakdownView({
    super.key,
    required this.items,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final totals = CategoryTotal.fromItems(items);

    if (totals.isEmpty) {
      return SectionEmptyView(
        icon: Icons.donut_large_rounded,
        title: 'No categories to show',
        message:
            'Categories appear here once you record ${type.plural.toLowerCase()} in this month.',
      );
    }

    final monthTotal = totals.fold<double>(0, (sum, item) => sum + item.total);
    final centerRadius = ScreenSize.height * 0.07;

    return HomeSurfaceCard(
      child: Column(
        children: [
          SizedBox(
            height: ScreenSize.height * 0.26,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: -90,
                    sectionsSpace: 3,
                    centerSpaceRadius: centerRadius,
                    pieTouchData: PieTouchData(enabled: false),
                    borderData: FlBorderData(show: false),
                    sections: [
                      for (final item in totals)
                        PieChartSectionData(
                          value: item.total,
                          color: item.color,
                          showTitle: false,
                          radius: ScreenSize.height * 0.036,
                        ),
                    ],
                  ),
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeInOutCubic,
                ),
                SizedBox(
                  width: centerRadius * 1.6,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0145,
                            color: HomePalette.textGrey,
                          ),
                        ),
                        Text(
                          AmountFormatter.number(monthTotal),
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.024,
                            fontWeight: FontWeight.w800,
                            color: HomePalette.textDark,
                          ),
                        ),
                        Text(
                          AmountFormatter.currency,
                          style: TextStyle(
                            fontSize: ScreenSize.height * 0.0138,
                            color: HomePalette.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenSize.height * 0.01),
          for (var i = 0; i < totals.length; i++) ...[
            const Divider(height: 1, color: HomePalette.track),
            CategoryTotalTile(
              key: ValueKey(totals[i].category.id),
              item: totals[i],
            ),
          ],
        ],
      ),
    );
  }
}
