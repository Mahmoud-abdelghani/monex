import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

enum _TransactionAction { edit, delete }

class TransactionActionsMenu extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TransactionActionsMenu({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenSize.width * 0.08,
      height: ScreenSize.height * 0.05,
      child: PopupMenuButton<_TransactionAction>(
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
            case _TransactionAction.edit:
              onEdit();
            case _TransactionAction.delete:
              onDelete();
          }
        },
        itemBuilder: (context) => [
          _item(_TransactionAction.edit, Icons.edit_outlined, 'Edit',
              HomePalette.textDark),
          _item(_TransactionAction.delete, Icons.delete_outline_rounded,
              'Delete', Colors.redAccent),
        ],
      ),
    );
  }

  PopupMenuItem<_TransactionAction> _item(
    _TransactionAction value,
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
