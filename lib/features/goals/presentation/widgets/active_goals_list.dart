import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/active_goal_tile.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';

class ActiveGoalsList extends StatelessWidget {
  final List<GoalSavingsItem> items;
  final ValueChanged<GoalSavingsItem> onOpen;
  final ValueChanged<GoalSavingsItem> onEdit;
  final ValueChanged<GoalSavingsItem> onComplete;
  final ValueChanged<GoalSavingsItem> onDelete;

  const ActiveGoalsList({
    super.key,
    required this.items,
    required this.onOpen,
    required this.onEdit,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SectionEmptyView(
        icon: Icons.flag_outlined,
        title: 'No active goals',
        message: 'Tap the + button to create a goal and start saving.',
      );
    }

    return HomeSurfaceCard(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenSize.width * 0.03,
        vertical: ScreenSize.height * 0.006,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: HomePalette.track),
            ActiveGoalTile(
              key: ValueKey(items[i].goal.id),
              item: items[i],
              onTap: () => onOpen(items[i]),
              onEdit: () => onEdit(items[i]),
              onComplete: () => onComplete(items[i]),
              onDelete: () => onDelete(items[i]),
            ),
          ],
        ],
      ),
    );
  }
}
