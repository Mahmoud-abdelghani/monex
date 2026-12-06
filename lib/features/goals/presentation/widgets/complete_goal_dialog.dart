import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/presentation/cubit/complete_goal_cubit.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_confirmation_dialog.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';

/// Asks for confirmation, then calls the existing [CompleteGoalCubit]. The
/// confetti is triggered by the screen once the cubit reports success.
class CompleteGoalDialog extends StatelessWidget {
  final GoalSavingsItem item;

  const CompleteGoalDialog({super.key, required this.item});

  static Future<void> show(
    BuildContext context, {
    required GoalSavingsItem item,
  }) {
    final cubit = context.read<CompleteGoalCubit>();

    return showCupertinoDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: CompleteGoalDialog(item: item),
      ),
    );
  }

  String get _message {
    final base = '"${item.goal.title}" will be marked as completed. The '
        'savings accumulated for this goal will be considered spent and will '
        'no longer be included in your Current Savings.';

    if (item.savedAmount <= 0) return base;
    return '$base\n\nSaved so far: ${AmountFormatter.money(item.savedAmount)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompleteGoalCubit, CompleteGoalState>(
      listener: (context, state) {
        if (state is CompleteGoalSuccess) {
          Navigator.of(context).pop();
        } else if (state is CompleteGoalFailure) {
          Navigator.of(context).pop();
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return GoalConfirmationDialog(
          title: 'Complete this goal?',
          message: _message,
          confirmLabel: 'Complete Goal',
          isDestructive: false,
          isLoading: state is CompleteGoalLoading,
          onConfirm: () =>
              context.read<CompleteGoalCubit>().completeGoal(item.goal.id,item.savedAmount),
        );
      },
    );
  }
}
