import 'package:flutter/material.dart';
import 'package:monex/core/enums/pages_enum.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/screens/goals_savings_screen.dart';
import 'package:monex/features/home/presentation/screens/home_screen.dart';
import 'package:monex/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:monex/features/reminders/presentation/screens/reminders_list_screen.dart';
import 'package:monex/features/transactions/presentation/screens/transactions_overview_screen.dart';

/// Hosts the main sections of the app and owns the single bottom navigation
/// bar, so the bar stays visible while the user switches between sections.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  static const String routeName = '/main';

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  PagesEnum _currentPage = PagesEnum.home;

  // Pages are created the first time they are opened, then kept alive so
  // their scroll position and state survive tab switches.
  final Set<PagesEnum> _visitedPages = {PagesEnum.home};

  void _onPageSelected(PagesEnum page) {
    if (page == _currentPage) return;
    setState(() {
      _currentPage = page;
      _visitedPages.add(page);
    });
  }

  Widget _buildPage(PagesEnum page) {
    return switch (page) {
      PagesEnum.home => const HomeScreen(),
      PagesEnum.goals => const GoalsSavingsScreen(),
      PagesEnum.expensesAndIncomes => const TransactionsOverviewScreen(),
      PagesEnum.reminders => const RemindersListScreen(showBackButton: false),
      // TODO: Replace with the Settings screen.
      PagesEnum.settings => const SizedBox.shrink(),
    };
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return PopScope(
      canPop: _currentPage == PagesEnum.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _currentPage = PagesEnum.home);
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: _currentPage.index,
          children: [
            for (final page in PagesEnum.values)
              _visitedPages.contains(page)
                  ? _buildPage(page)
                  : const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: HomeBottomNavBar(
          currentPage: _currentPage,
          onTap: _onPageSelected,
        ),
      ),
    );
  }
}