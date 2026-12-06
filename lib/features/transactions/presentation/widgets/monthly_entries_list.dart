import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_tile.dart';

class MonthlyEntriesList extends StatelessWidget {
  final List<TransactionItem> items;
  final DateTime month;

  const MonthlyEntriesList({
    super.key,
    required this.items,
    required this.month,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SectionEmptyView(
        icon: Icons.event_busy_rounded,
        title: 'No entries in ${TransactionFormatters.month(month)}',
        message: 'Income and expenses recorded this month will appear here.',
      );
    }

    return HomeSurfaceCard(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenSize.width * 0.04,
        vertical: ScreenSize.height * 0.006,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: HomePalette.track),
            TransactionTile(
              key: ValueKey('${items[i].type.name}-${items[i].id}'),
              item: items[i],
            ),
          ],
        ],
      ),
    );
  }
}
