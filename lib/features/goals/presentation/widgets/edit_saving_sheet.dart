import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/widgets/goal_confirmation_dialog.dart';
import 'package:monex/features/goals/presentation/widgets/saving_amount_form.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';
import 'package:monex/features/savings/presentation/cubit/update_saving_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';
import 'package:monex/features/transactions/presentation/widgets/edit_sheet_frame.dart';

class EditSavingSheet extends StatelessWidget {
  final GoalEntity goal;
  final SavingEntity saving;

  const EditSavingSheet({super.key, required this.goal, required this.saving});

  static Future<void> show(
    BuildContext context, {
    required GoalEntity goal,
    required SavingEntity saving,
  }) {
    final cubit = context.read<UpdateSavingCubit>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: EditSavingSheet(goal: goal, saving: saving),
      ),
    );
  }

  /// The wording stays deliberately general until it is checked against
  /// UpdateSavingUsecase: it states the amount change and that the budget may
  /// be affected, without describing how.
  String _confirmationMessage(double newAmount) {
    return 'The saving amount will change from '
        '${AmountFormatter.money(saving.amount)} to '
        '${AmountFormatter.money(newAmount)}. Your available budget may be '
        'affected by this change.';
  }

  Future<void> _submit(BuildContext context, double newAmount) async {
    if (newAmount == saving.amount) {
      Navigator.of(context).pop();
      return;
    }

    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (dialogContext) => GoalConfirmationDialog(
        title: 'Update this saving?',
        message: _confirmationMessage(newAmount),
        confirmLabel: 'Update',
        isDestructive: false,
        isLoading: false,
        onConfirm: () => Navigator.of(dialogContext).pop(true),
      ),
    );
    if (confirmed != true || !context.mounted) return;

    context.read<UpdateSavingCubit>().updateSaving(
      id: saving.id,
      goalId: goal.id,
      amount: newAmount,
      date: saving.date,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateSavingCubit, UpdateSavingState>(
      listener: (context, state) {
        if (state is UpdateSavingSuccess) {
          Navigator.of(context).pop();
        } else if (state is UpdateSavingFailure) {
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is UpdateSavingLoading;

        return EditSheetFrame(
          title: 'Edit saving',
          isBusy: isLoading,
          child: SavingAmountForm(
            initialAmount: saving.amount,
            date: saving.date,
            submitLabel: 'SAVE CHANGES',
            isLoading: isLoading,
            onSubmit: (amount) => _submit(context, amount),
          ),
        );
      },
    );
  }
}
