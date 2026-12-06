import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:monex/core/enums/pages_enum.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/widgets/home_bottom_nav_item.dart';

class HomeBottomNavBar extends StatelessWidget {
  final PagesEnum currentPage;
  final ValueChanged<PagesEnum> onTap;

  const HomeBottomNavBar({
    super.key,
    required this.currentPage,
    required this.onTap,
  });

  static const double _blurSigma = 20;
  static const double _surfaceOpacity = 0.72;

  static const List<
      ({PagesEnum page, IconData icon, IconData activeIcon, String label})
  > _items = [
    (
      page: PagesEnum.home,
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    (
      page: PagesEnum.goals,
      icon: Icons.flag_outlined,
      activeIcon: Icons.flag_rounded,
      label: 'Goals',
    ),
    (
      page: PagesEnum.expensesAndIncomes,
      icon: Icons.swap_vert_rounded,
      activeIcon: Icons.swap_vert_rounded,
      label: 'Income & Expenses',
    ),
    (
      page: PagesEnum.reminders,
      icon: Icons.notifications_none_rounded,
      activeIcon: Icons.notifications_rounded,
      label: 'Reminders',
    ),
    (
      page: PagesEnum.settings,
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings_rounded,
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: _blurSigma, sigmaY: _blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: _surfaceOpacity),
            border: Border(
              top: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: ScreenSize.height * 0.075,
              child: Row(
                children: [
                  for (final item in _items)
                    Expanded(
                      child: HomeBottomNavItem(
                        icon: item.icon,
                        activeIcon: item.activeIcon,
                        label: item.label,
                        isSelected: item.page == currentPage,
                        onTap: () => onTap(item.page),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}