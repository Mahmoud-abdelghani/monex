import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/presentation/cubit/delete_goal_cubit.dart';
import 'package:monex/features/goals/presentation/utils/goal_savings_item.dart';
import 'package:monex/features/goals/presentation/widgets/goal_confirmation_dialog.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';

class DeleteGoalDialog extends StatelessWidget {
  final GoalSavingsItem item;

  const DeleteGoalDialog({super.key, required this.item});

  static Future<void> show(
    BuildContext context, {
    required GoalSavingsItem item,
  }) {
    final cubit = context.read<DeleteGoalCubit>();

    return showCupertinoDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: DeleteGoalDialog(item: item),
      ),
    );
  }

  String get _message {
    final base = '"${item.goal.title}" will be permanently deleted. Any '
        'savings associated with this goal will be returned to your available '
        'budget. This cannot be undone.';

    if (item.savedAmount <= 0) return base;
    return '$base\n\nSaved so far: ${AmountFormatter.money(item.savedAmount)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteGoalCubit, DeleteGoalState>(
      listener: (context, state) {
        if (state is DeleteGoalSuccess) {
          Navigator.of(context).pop();
        } else if (state is DeleteGoalFailure) {
          Navigator.of(context).pop();
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return GoalConfirmationDialog(
          title: 'Delete this goal?',
          message: _message,
          confirmLabel: 'Delete',
          isDestructive: true,
          isLoading: state is DeleteGoalLoading,
          onConfirm: () =>
              context.read<DeleteGoalCubit>().deleteGoal(item.goal.id),
        );
      },
    );
  }
}
