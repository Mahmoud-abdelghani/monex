import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monex/core/enums/contribution_period.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/auth/presentation/widgets/auth_button.dart';
import 'package:monex/features/goals/domain/entities/goal_entity.dart';
import 'package:monex/features/goals/presentation/utils/goal_form_values.dart';
import 'package:monex/features/goals/presentation/widgets/contribution_period_dropdown.dart';
import 'package:monex/features/goals/presentation/widgets/goal_deadline_field.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

class GoalEditForm extends StatefulWidget {
  final GoalEntity goal;
  final bool isLoading;
  final ValueChanged<GoalFormValues> onSubmit;

  const GoalEditForm({
    super.key,
    required this.goal,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<GoalEditForm> createState() => _GoalEditFormState();
}

class _GoalEditFormState extends State<GoalEditForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _targetController;
  late ContributionPeriod? _period;
  late DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    final goal = widget.goal;
    final isWhole = goal.targetAmount == goal.targetAmount.roundToDouble();

    _titleController = TextEditingController(text: goal.title);
    _targetController = TextEditingController(
      text: goal.targetAmount.toStringAsFixed(isWhole ? 0 : 2),
    );
    _period = goal.contributionPeriod;
    _deadline = goal.deadline;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    widget.onSubmit(
      GoalFormValues(
        title: _titleController.text.trim(),
        targetAmount: double.parse(_targetController.text),
        contributionPeriod: _period!,
        deadline: _deadline!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: ScreenSize.height * 0.018);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbsorbPointer(
            absorbing: widget.isLoading,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: buildTransactionInputDecoration(
                    label: 'Goal title',
                    hint: 'Enter a title',
                    icon: Icons.flag_outlined,
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Title is required'
                      : null,
                ),
                gap,
                TextFormField(
                  controller: _targetController,
                  textInputAction: TextInputAction.done,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                  decoration: buildTransactionInputDecoration(
                    label: 'Target amount',
                    hint: '0.00',
                    icon: Icons.attach_money_outlined,
                    suffixText: 'EGP',
                  ),
                  validator: (value) {
                    final parsed = double.tryParse(value ?? '');
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a valid amount';
                    }
                    return null;
                  },
                ),
                gap,
                ContributionPeriodDropdown(
                  value: _period,
                  onChanged: (value) => setState(() => _period = value),
                ),
                gap,
                GoalDeadlineField(
                  deadline: _deadline,
                  onChanged: (date) => setState(() => _deadline = date),
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenSize.height * 0.028),
          AuthButton(
            label: 'SAVE CHANGES',
            isLoading: widget.isLoading,
            onPressed: widget.isLoading ? null : _submit,
          ),
        ],
      ),
    );
  }
}
