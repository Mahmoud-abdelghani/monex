import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/expense/presentation/screens/add_expense_screen.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/utils/month_range.dart';
import 'package:monex/features/income/presentation/screens/add_income_screen.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/utils/transactions_data.dart';
import 'package:monex/features/transactions/presentation/widgets/add_transaction_fab.dart';
import 'package:monex/features/transactions/presentation/widgets/expense_delete_dialog.dart';
import 'package:monex/features/transactions/presentation/widgets/expense_edit_sheet.dart';
import 'package:monex/features/transactions/presentation/widgets/income_delete_dialog.dart';
import 'package:monex/features/transactions/presentation/widgets/income_edit_sheet.dart';
import 'package:monex/features/transactions/presentation/widgets/management_body.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_app_bar.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_data_loader.dart';

/// Shared management screen. [type] decides the data, colors, and which
/// existing add/update/delete flows are used.
class TransactionManagementScreen extends StatefulWidget {
  final TransactionType type;

  const TransactionManagementScreen({super.key, required this.type});

  @override
  State<TransactionManagementScreen> createState() =>
      _TransactionManagementScreenState();
}

class _TransactionManagementScreenState
    extends State<TransactionManagementScreen> {
  final ValueNotifier<DateTime> _selectedMonth = ValueNotifier<DateTime>(
    MonthRange.firstDayOfMonth(DateTime.now()),
  );

  @override
  void dispose() {
    _selectedMonth.dispose();
    super.dispose();
  }

  void _openAddScreen() {
    Navigator.pushNamed(
      context,
      widget.type.isIncome
          ? AddIncomeScreen.routeName
          : AddExpenseScreen.routeName,
    );
  }

  void _edit(TransactionsData data, TransactionItem item) {
    final categories = data.categoriesFor(widget.type);

    if (widget.type.isIncome) {
      IncomeEditSheet.show(context, item: item, categories: categories);
    } else {
      ExpenseEditSheet.show(context, item: item, categories: categories);
    }
  }

  void _delete(TransactionItem item) {
    if (widget.type.isIncome) {
      IncomeDeleteDialog.show(context, item: item);
    } else {
      ExpenseDeleteDialog.show(context, item: item);
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return Scaffold(
      backgroundColor: HomePalette.background,
      appBar: TransactionsAppBar(title: widget.type.screenTitle),
      floatingActionButton: AddTransactionFab(
        label: 'Add ${widget.type.singular}',
        onPressed: _openAddScreen,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.01,
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.14,
          ),
          child: TransactionsDataLoader(
            types: {widget.type},
            builder: (context, data) {
              return ManagementBody(
                type: widget.type,
                data: data,
                selectedMonth: _selectedMonth,
                onEdit: (item) => _edit(data, item),
                onDelete: _delete,
              );
            },
          ),
        ),
      ),
    );
  }
}
