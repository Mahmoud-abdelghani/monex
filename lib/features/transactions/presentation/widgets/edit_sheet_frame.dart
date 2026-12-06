import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class EditSheetFrame extends StatelessWidget {
  final String title;
  final bool isBusy;
  final Widget child;

  const EditSheetFrame({
    super.key,
    required this.title,
    required this.isBusy,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ScreenSize.height * 0.028),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(top: ScreenSize.height * 0.015),
              child: Container(
                width: ScreenSize.width * 0.1,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                ScreenSize.width * 0.05,
                ScreenSize.height * 0.02,
                ScreenSize.width * 0.04,
                ScreenSize.height * 0.01,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: ScreenSize.height * 0.024,
                        fontWeight: FontWeight.w700,
                        color: HomePalette.textDark,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: isBusy ? null : () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: Colors.grey.shade500,
                    splashRadius: 20,
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.01,
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.03,
                ),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
