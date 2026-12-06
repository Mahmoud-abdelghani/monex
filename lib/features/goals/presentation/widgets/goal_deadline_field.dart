import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/goals/presentation/utils/themed_date_picker.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

/// Tap-to-pick deadline field. The selected date lives in the parent form so
/// it can be validated together with the other fields.
class GoalDeadlineField extends StatelessWidget {
  final DateTime? deadline;
  final ValueChanged<DateTime> onChanged;

  const GoalDeadlineField({
    super.key,
    required this.deadline,
    required this.onChanged,
  });

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = deadline?.toLocal();
    final currentDay =
        current == null ? null : DateTime(current.year, current.month, current.day);

    // An overdue deadline stays selectable so editing other fields still works.
    final firstDate =
        (currentDay != null && currentDay.isBefore(today)) ? currentDay : today;

    final picked = await showThemedDatePicker(
      context,
      initialDate: currentDay ?? today,
      firstDate: firstDate,
      lastDate: DateTime(today.year + 50),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime>(
      validator: (_) => deadline == null ? 'Select a deadline' : null,
      builder: (state) {
        return Semantics(
          button: true,
          label: 'Deadline',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _pick(context),
            child: InputDecorator(
              isEmpty: deadline == null,
              decoration: buildTransactionInputDecoration(
                label: 'Deadline',
                hint: 'Select a date',
                icon: Icons.event_outlined,
                suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
              ).copyWith(errorText: state.errorText),
              child: Text(
                deadline == null ? '' : GoalFormatters.date(deadline!),
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.017,
                  color: HomePalette.textDark,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
