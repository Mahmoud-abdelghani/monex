import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

enum _GoalAction { edit, complete, delete }

class GoalActionsMenu extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onComplete;
  final VoidCallback onDelete;

  const GoalActionsMenu({
    super.key,
    required this.onEdit,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenSize.width * 0.08,
      height: ScreenSize.height * 0.04,
      child: PopupMenuButton<_GoalAction>(
        padding: EdgeInsets.zero,
        color: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.016),
        ),
        icon: Icon(
          Icons.more_vert_rounded,
          color: Colors.grey.shade500,
          size: ScreenSize.height * 0.024,
        ),
        onSelected: (action) {
          switch (action) {
            case _GoalAction.edit:
              onEdit();
            case _GoalAction.complete:
              onComplete();
            case _GoalAction.delete:
              onDelete();
          }
        },
        itemBuilder: (context) => [
          _item(_GoalAction.edit, Icons.edit_outlined, 'Edit',
              HomePalette.textDark),
          _item(_GoalAction.complete, Icons.task_alt_rounded, 'Complete',
              HomePalette.income),
          _item(_GoalAction.delete, Icons.delete_outline_rounded, 'Delete',
              Colors.redAccent),
        ],
      ),
    );
  }

  PopupMenuItem<_GoalAction> _item(
    _GoalAction value,
    IconData icon,
    String label,
    Color color,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: color, size: ScreenSize.height * 0.022),
          SizedBox(width: ScreenSize.width * 0.025),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: ScreenSize.height * 0.0165,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
