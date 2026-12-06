import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class GoalInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? note;
  final Color? noteColor;

  const GoalInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.note,
    this.noteColor,
  });

  @override
  Widget build(BuildContext context) {
    final iconBox = ScreenSize.height * 0.038;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.009),
      child: Row(
        children: [
          Container(
            width: iconBox,
            height: iconBox,
            decoration: BoxDecoration(
              color: HomePalette.background,
              borderRadius: BorderRadius.circular(ScreenSize.height * 0.011),
            ),
            child: Icon(
              icon,
              size: ScreenSize.height * 0.02,
              color: HomePalette.textGrey,
            ),
          ),
          SizedBox(width: ScreenSize.width * 0.03),
          Text(
            label,
            style: TextStyle(
              fontSize: ScreenSize.height * 0.0158,
              color: HomePalette.textGrey,
            ),
          ),
          SizedBox(width: ScreenSize.width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0165,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.textDark,
                  ),
                ),
                if (note != null)
                  Text(
                    note!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.0135,
                      fontWeight: FontWeight.w600,
                      color: noteColor ?? HomePalette.textGrey,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
