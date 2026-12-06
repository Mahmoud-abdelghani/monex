import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_actions_menu.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_tile.dart';

class ManagedTransactionList extends StatelessWidget {
  final List<TransactionItem> items;
  final DateTime month;
  final TransactionType type;
  final ValueChanged<TransactionItem> onEdit;
  final ValueChanged<TransactionItem> onDelete;

  const ManagedTransactionList({
    super.key,
    required this.items,
    required this.month,
    required this.type,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SectionEmptyView(
        icon: Icons.receipt_long_rounded,
        title:
            'No ${type.plural.toLowerCase()} in ${TransactionFormatters.month(month)}',
        message: 'Tap the + button to add a new ${type.singular}.',
      );
    }

    return HomeSurfaceCard(
      padding: EdgeInsets.only(
        left: ScreenSize.width * 0.04,
        right: ScreenSize.width * 0.01,
        top: ScreenSize.height * 0.006,
        bottom: ScreenSize.height * 0.006,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: HomePalette.track),
            TransactionTile(
              key: ValueKey(items[i].id),
              item: items[i],
              trailing: TransactionActionsMenu(
                onEdit: () => onEdit(items[i]),
                onDelete: () => onDelete(items[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
