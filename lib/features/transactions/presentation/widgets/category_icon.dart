import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class CategoryIcon extends StatelessWidget {
  final String assetPath;
  final double size;

  const CategoryIcon({super.key, required this.assetPath, this.size = 0.052});

  /// [size] is a fraction of the screen height.
  @override
  Widget build(BuildContext context) {
    final box = ScreenSize.height * size;

    return Container(
      width: box,
      height: box,
      padding: EdgeInsets.all(box * 0.22),
      decoration: BoxDecoration(
        color: HomePalette.background,
        borderRadius: BorderRadius.circular(box * 0.3),
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.category_outlined,
          size: box * 0.5,
          color: HomePalette.textGrey,
        ),
      ),
    );
  }
}
