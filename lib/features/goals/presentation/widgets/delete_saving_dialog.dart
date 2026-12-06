import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/goals/presentation/widgets/goal_confirmation_dialog.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/savings/domain/entities/saving_entity.dart';
import 'package:monex/features/savings/presentation/cubit/delete_saving_cubit.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_snackbar.dart';

class DeleteSavingDialog extends StatelessWidget {
  final SavingEntity saving;

  const DeleteSavingDialog({super.key, required this.saving});

  static Future<void> show(
    BuildContext context, {
    required SavingEntity saving,
  }) {
    final cubit = context.read<DeleteSavingCubit>();

    return showCupertinoDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: DeleteSavingDialog(saving: saving),
      ),
    );
  }

  String get _message =>
      'The saving of ${AmountFormatter.money(saving.amount)} from '
      '${GoalFormatters.date(saving.date)} will be deleted, and its amount '
      'will be returned to your available budget. This cannot be undone.';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteSavingCubit, DeleteSavingState>(
      listener: (context, state) {
        if (state is DeleteSavingSuccess) {
          Navigator.of(context).pop();
        } else if (state is DeleteSavingFailure) {
          Navigator.of(context).pop();
          showTransactionErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        return GoalConfirmationDialog(
          title: 'Delete this saving?',
          message: _message,
          confirmLabel: 'Delete',
          isDestructive: true,
          isLoading: state is DeleteSavingLoading,
          onConfirm: () =>
              context.read<DeleteSavingCubit>().deleteSaving(saving.id),
        );
      },
    );
  }
}
