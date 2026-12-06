import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/widgets/saving_tile.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/home/presentation/widgets/home_section_title.dart';
import 'package:monex/features/home/presentation/widgets/home_surface_card.dart';
import 'package:monex/features/home/presentation/widgets/section_empty_view.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';
import 'package:monex/features/transactions/presentation/widgets/transaction_actions_menu.dart';

class SavingsHistorySection extends StatelessWidget {
  final List<SavingEntity> savings;

  /// False for goals that no longer accept changes to their savings.
  final bool canManage;
  final ValueChanged<SavingEntity> onEdit;
  final ValueChanged<SavingEntity> onDelete;

  const SavingsHistorySection({
    super.key,
    required this.savings,
    required this.canManage,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HomeSectionTitle(title: 'Savings History'),
        SizedBox(height: ScreenSize.height * 0.012),
        if (savings.isEmpty)
          SectionEmptyView(
            icon: Icons.savings_outlined,
            title: 'No savings yet',
            message: canManage
                ? 'Start building your goal today! Tap the + button to add your first saving.'
                : 'No savings were recorded for this goal.',
          )
        else
          HomeSurfaceCard(
            padding: EdgeInsets.only(
              left: ScreenSize.width * 0.04,
              right: canManage ? ScreenSize.width * 0.01 : ScreenSize.width * 0.04,
              top: ScreenSize.height * 0.004,
              bottom: ScreenSize.height * 0.004,
            ),
            child: Column(
              children: [
                for (var i = 0; i < savings.length; i++) ...[
                  if (i > 0) const Divider(height: 1, color: HomePalette.track),
                  SavingTile(
                    key: ValueKey(savings[i].id),
                    saving: savings[i],
                    trailing: canManage
                        ? TransactionActionsMenu(
                            onEdit: () => onEdit(savings[i]),
                            onDelete: () => onDelete(savings[i]),
                          )
                        : null,
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
