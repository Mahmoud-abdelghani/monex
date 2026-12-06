import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/cubit/update_goal_cubit.dart';
import 'package:monex/features/goals/presentation/widgets/goal_edit_form.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/edit_sheet_frame.dart';

class EditGoalSheet extends StatelessWidget {
  final GoalEntity goal;

  const EditGoalSheet({super.key, required this.goal});

  static Future<void> show(BuildContext context, {required GoalEntity goal}) {
    final cubit = context.read<UpdateGoalCubit>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: EditGoalSheet(goal: goal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateGoalCubit, UpdateGoalState>(
      listener: (context, state) {
        if (state is UpdateGoalSuccess) {
          Navigator.of(context).pop();
        } else if (state is UpdateGoalFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is UpdateGoalLoading;

        return EditSheetFrame(
          title: 'Edit goal',
          isBusy: isLoading,
          child: GoalEditForm(
            goal: goal,
            isLoading: isLoading,
            onSubmit: (values) {
              context.read<UpdateGoalCubit>().updateGoal(
                    title: values.title,
                    targetAmount: values.targetAmount,
                    deadline: values.deadline,
                    status: goal.status,
                    contributionPeriod: values.contributionPeriod,
                    goalId: goal.id,
                  );
            },
          ),
        );
      },
    );
  }
}
