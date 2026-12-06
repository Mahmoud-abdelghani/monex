import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/cubit/add_goal_cubit.dart';
import 'package:monex/features/goals/presentation/widgets/add_goal_form.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/transactions_app_bar.dart';

class AddGoalScreen extends StatelessWidget {
  const AddGoalScreen({super.key});

  static const String routeName = '/add-goal';

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return BlocConsumer<AddGoalCubit, AddGoalState>(
      listener: (context, state) {
        if (state is AddGoalSuccess) {
          Navigator.of(context).pop();
        } else if (state is AddGoalFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: HomePalette.background,
          appBar: const TransactionsAppBar(title: 'Add Goal'),
          body: SafeArea(
            child: AddGoalForm(
              isLoading: state is AddGoalLoading,
              onSubmit: (values) {
                context.read<AddGoalCubit>().addGoal(
                      title: values.title,
                      targetAmount: values.targetAmount,
                      deadline: values.deadline,
                      status: GoalStatus.active,
                      contributionPeriod: values.contributionPeriod,
                    );
              },
            ),
          ),
        );
      },
    );
  }
}
