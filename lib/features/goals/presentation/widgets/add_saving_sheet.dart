import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/widgets/saving_amount_form.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/savings/presentation/cubit/add_saving_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/edit_sheet_frame.dart';

class AddSavingSheet extends StatelessWidget {
  final GoalEntity goal;

  const AddSavingSheet({super.key, required this.goal});

  static Future<void> show(BuildContext context, {required GoalEntity goal}) {
    final cubit = context.read<AddSavingCubit>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: AddSavingSheet(goal: goal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddSavingCubit, AddSavingState>(
      listener: (context, state) {
        if (state is AddSavingSuccess) {
          Navigator.of(context).pop();
        } else if (state is AddSavingFailure) {
          showTransactionErrorSnackBar(context, state.message);
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading = state is AddSavingLoading;

        return EditSheetFrame(
          title: 'Add saving',
          isBusy: isLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Adding to "${goal.title}"',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: ScreenSize.height * 0.0158,
                  color: HomePalette.textGrey,
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.018),
              SavingAmountForm(
                submitLabel: 'ADD SAVING',
                isLoading: isLoading,
                onSubmit: (amount) {
                  context.read<AddSavingCubit>().addSaving(
                    goalId: goal.id,
                    amount: amount,
                    date: DateTime.now(),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
