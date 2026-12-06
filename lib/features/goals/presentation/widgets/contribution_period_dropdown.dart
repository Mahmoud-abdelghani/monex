import 'package:flutter/material.dart';
import 'package:monex/core/enums/contribution_period.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

class ContributionPeriodDropdown extends StatelessWidget {
  final ContributionPeriod? value;
  final ValueChanged<ContributionPeriod?> onChanged;

  const ContributionPeriodDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // "None" is only offered when a goal already uses it.
    final options = ContributionPeriod.values
        .where((period) => period != ContributionPeriod.none || period == value)
        .toList();

    return DropdownButtonFormField<ContributionPeriod>(
      // ignore: deprecated_member_use
      value: value,
      isExpanded: true,
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(ScreenSize.height * 0.015),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Colors.grey.shade500,
      ),
      decoration: buildTransactionInputDecoration(
        label: 'Contribution type',
        hint: 'Select one',
        icon: Icons.repeat_rounded,
      ),
      items: [
        for (final period in options)
          DropdownMenuItem<ContributionPeriod>(
            value: period,
            child: Text(
              GoalFormatters.periodLabel(period),
              style: TextStyle(
                fontSize: ScreenSize.height * 0.017,
                fontWeight: FontWeight.w500,
                color: HomePalette.textDark,
              ),
            ),
          ),
      ],
      onChanged: onChanged,
      validator: (selected) =>
          selected == null ? 'Select a contribution type' : null,
    );
  }
}
