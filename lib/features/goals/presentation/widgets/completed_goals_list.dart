import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/completed_goal_tile.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';

class CompletedGoalsList extends StatelessWidget {
  final List<GoalSavingsItem> items;
  final ValueChanged<GoalSavingsItem> onOpen;

  const CompletedGoalsList({
    super.key,
    required this.items,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SectionEmptyView(
        icon: Icons.emoji_events_outlined,
        title: 'No completed goals yet',
        message: 'Goals you complete will be listed here.',
      );
    }

    return HomeSurfaceCard(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenSize.width * 0.03,
        vertical: ScreenSize.height * 0.004,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: HomePalette.track),
            CompletedGoalTile(
              key: ValueKey(items[i].goal.id),
              item: items[i],
              onTap: () => onOpen(items[i]),
            ),
          ],
        ],
      ),
    );
  }
}
