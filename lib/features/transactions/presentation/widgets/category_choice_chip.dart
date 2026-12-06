import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/widgets/category_icon.dart';

class CategoryChoiceChip extends StatelessWidget {
  final CategoryInfo category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChoiceChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: category.name,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.fromLTRB(
            ScreenSize.width * 0.015,
            ScreenSize.height * 0.006,
            ScreenSize.width * 0.035,
            ScreenSize.height * 0.006,
          ),
          decoration: BoxDecoration(
            gradient: isSelected ? HomePalette.primaryGradient : null,
            color: isSelected ? null : Colors.white,
            borderRadius: BorderRadius.circular(ScreenSize.height * 0.022),
            border: isSelected ? null : Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? HomePalette.primary.withValues(alpha: 0.3)
                    : Colors.black.withValues(alpha: 0.04),
                blurRadius: isSelected ? 14 : 10,
                offset: Offset(0, isSelected ? 6 : 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CategoryIcon(assetPath: category.iconPath, size: 0.036),
              SizedBox(width: ScreenSize.width * 0.02),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: ScreenSize.width * 0.32),
                child: Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0158,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : HomePalette.textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
