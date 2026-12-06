import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/utils/month_range.dart';
import 'package:monex/features/home/presentation/widgets/home_section_title.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/transactions/presentation/screens/expenses_management_screen.dart';
import 'package:monex/features/transactions/presentation/screens/incomes_management_screen.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_filters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/income_expense_bar_chart.dart';
import 'package:monex/features/transactions/presentation/widgets/month_scope.dart';
import 'package:monex/features/transactions/presentation/widgets/monthly_entries_list.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_nav_card.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_data_loader.dart';

class TransactionsOverviewScreen extends StatefulWidget {
  const TransactionsOverviewScreen({super.key});

  static const String routeName = '/transactions';

  @override
  State<TransactionsOverviewScreen> createState() =>
      _TransactionsOverviewScreenState();
}

class _TransactionsOverviewScreenState
    extends State<TransactionsOverviewScreen> {
  final ValueNotifier<DateTime> _selectedMonth = ValueNotifier<DateTime>(
    MonthRange.firstDayOfMonth(DateTime.now()),
  );

  @override
  void dispose() {
    _selectedMonth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return Scaffold(
      backgroundColor: HomePalette.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.02,
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.03 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Income & Expenses',
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.032,
                    fontWeight: FontWeight.w800,
                    color: HomePalette.textDark,
                  ),
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.022),
              Row(
                children: [
                  Expanded(
                    child: TransactionNavCard(
                      type: TransactionType.expense,
                      onTap: () => Navigator.pushNamed(
                        context,
                        ExpensesManagementScreen.routeName,
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenSize.width * 0.03),
                  Expanded(
                    child: TransactionNavCard(
                      type: TransactionType.income,
                      onTap: () => Navigator.pushNamed(
                        context,
                        IncomesManagementScreen.routeName,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.03),
              const HomeSectionTitle(title: 'Monthly Entries'),
              SizedBox(height: ScreenSize.height * 0.012),
              TransactionsDataLoader(
                types: const {TransactionType.income, TransactionType.expense},
                builder: (context, data) {
                  return MonthScope(
                    range: data.monthRange,
                    selectedMonth: _selectedMonth,
                    emptyView: const SectionEmptyView(
                      icon: Icons.receipt_long_rounded,
                      title: 'No transactions yet',
                      message:
                          'Your incomes and expenses will appear here once you add them.',
                    ),
                    builder: (context, month) {
                      final monthItems =
                          TransactionFilters.forMonth(data.items, month);
                      final income = TransactionFilters.total(
                        monthItems.where((item) => item.type.isIncome),
                      );
                      final expense = TransactionFilters.total(
                        monthItems.where((item) => !item.type.isIncome),
                      );

                      return Column(
                        children: [
                          MonthlyEntriesList(items: monthItems, month: month),
                          SizedBox(height: ScreenSize.height * 0.03),
                          const HomeSectionTitle(title: 'Income vs Expenses'),
                          SizedBox(height: ScreenSize.height * 0.012),
                          IncomeExpenseBarChart(
                            income: income,
                            expense: expense,
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
