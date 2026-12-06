import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_filters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/utils/transactions_data.dart';
import 'package:monex/features/transactions/presentation/widgets/animated_total_circle.dart';
import 'package:monex/features/transactions/presentation/widgets/category_breakdown_view.dart';
import 'package:monex/features/transactions/presentation/widgets/managed_transaction_list.dart';
import 'package:monex/features/transactions/presentation/widgets/management_tabs.dart';
import 'package:monex/features/transactions/presentation/widgets/month_scope.dart';

/// Shared body of the Expenses and Incomes management screens.
class ManagementBody extends StatefulWidget {
  final TransactionType type;
  final TransactionsData data;
  final ValueNotifier<DateTime> selectedMonth;
  final ValueChanged<TransactionItem> onEdit;
  final ValueChanged<TransactionItem> onDelete;

  const ManagementBody({
    super.key,
    required this.type,
    required this.data,
    required this.selectedMonth,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<ManagementBody> createState() => _ManagementBodyState();
}

class _ManagementBodyState extends State<ManagementBody> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final type = widget.type;

    return MonthScope(
      range: widget.data.monthRange,
      selectedMonth: widget.selectedMonth,
      emptyView: SectionEmptyView(
        icon: Icons.receipt_long_rounded,
        title: 'No ${type.plural.toLowerCase()} yet',
        message: 'Tap the + button to add your first ${type.singular}.',
      ),
      builder: (context, month) {
        final monthItems = TransactionFilters.forMonth(widget.data.items, month);
        final total = TransactionFilters.total(monthItems);
        final count = monthItems.length;

        return Column(
          children: [
            SizedBox(height: ScreenSize.height * 0.01),
            AnimatedTotalCircle(
              total: total,
              month: month,
              type: type,
              caption: '${type.circleVerb} in ${TransactionFormatters.month(month)}',
              subCaption: count == 1 ? '1 transaction' : '$count transactions',
            ),
            SizedBox(height: ScreenSize.height * 0.03),
            ManagementTabs(
              labels: [type.listTabLabel, 'Categories'],
              selectedIndex: _tabIndex,
              onChanged: (index) => setState(() => _tabIndex = index),
            ),
            SizedBox(height: ScreenSize.height * 0.016),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                layoutBuilder: (currentChild, previousChildren) => Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    ...previousChildren,
                    if (currentChild != null) currentChild,
                  ],
                ),
                child: KeyedSubtree(
                  key: ValueKey(_tabIndex),
                  child: _tabIndex == 0
                      ? ManagedTransactionList(
                          items: monthItems,
                          month: month,
                          type: type,
                          onEdit: widget.onEdit,
                          onDelete: widget.onDelete,
                        )
                      : CategoryBreakdownView(items: monthItems, type: type),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
