import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goals_savings_overview.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/active_goals_list.dart';
import 'package:monex/features/goals/presentation/widgets/completed_goals_list.dart';
import 'package:monex/features/home/presentation/widgets/home_section_title.dart';
import 'package:monex/features/transactions/presentation/widgets/management_tabs.dart';

/// "Your Goals" with the Active / Completed tabs.
class GoalsSection extends StatefulWidget {
  final GoalsSavingsOverview overview;
  final ValueChanged<GoalSavingsItem> onOpenActive;
  final ValueChanged<GoalSavingsItem> onOpenCompleted;
  final ValueChanged<GoalSavingsItem> onEdit;
  final ValueChanged<GoalSavingsItem> onComplete;
  final ValueChanged<GoalSavingsItem> onDelete;

  const GoalsSection({
    super.key,
    required this.overview,
    required this.onOpenActive,
    required this.onOpenCompleted,
    required this.onEdit,
    required this.onComplete,
    required this.onDelete,
  });

  @override
  State<GoalsSection> createState() => _GoalsSectionState();
}

class _GoalsSectionState extends State<GoalsSection> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HomeSectionTitle(title: 'Your Goals'),
        SizedBox(height: ScreenSize.height * 0.004),
        ManagementTabs(
          labels: const ['Active Goals', 'Completed Goals'],
          selectedIndex: _tabIndex,
          onChanged: (index) => setState(() => _tabIndex = index),
        ),
        SizedBox(height: ScreenSize.height * 0.016),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            layoutBuilder: (currentChild, previousChildren) => Stack(
              alignment: Alignment.topCenter,
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            ),
            child: KeyedSubtree(
              key: ValueKey(_tabIndex),
              child: _tabIndex == 0
                  ? ActiveGoalsList(
                      items: widget.overview.activeGoals,
                      onOpen: widget.onOpenActive,
                      onEdit: widget.onEdit,
                      onComplete: widget.onComplete,
                      onDelete: widget.onDelete,
                    )
                  : CompletedGoalsList(
                      items: widget.overview.completedGoals,
                      onOpen: widget.onOpenCompleted,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
