import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class TransactionsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const TransactionsAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: HomePalette.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).maybePop(),
        child: Container(
          margin: EdgeInsets.all(ScreenSize.height * 0.01),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Icon(
            Icons.chevron_left,
            size: ScreenSize.height * 0.03,
            color: HomePalette.textDark,
          ),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: ScreenSize.height * 0.024,
          fontWeight: FontWeight.w700,
          color: HomePalette.textDark,
        ),
      ),
    );
  }
}
