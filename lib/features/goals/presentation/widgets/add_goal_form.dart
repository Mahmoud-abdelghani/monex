import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monex/core/enums/contribution_period.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/auth/presentation/widgets/auth_button.dart';
import 'package:monex/features/goals/presentation/utils/goal_form_values.dart';
import 'package:monex/features/goals/presentation/widgets/contribution_period_dropdown.dart';
import 'package:monex/features/goals/presentation/widgets/goal_deadline_field.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

class AddGoalForm extends StatefulWidget {
  final bool isLoading;
  final ValueChanged<GoalFormValues> onSubmit;

  const AddGoalForm({
    super.key,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<AddGoalForm> createState() => _AddGoalFormState();
}

class _AddGoalFormState extends State<AddGoalForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _targetController = TextEditingController();

  ContributionPeriod? _period;
  DateTime? _deadline;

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
    final gap = SizedBox(height: ScreenSize.height * 0.022);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              ScreenSize.width * 0.05,
              ScreenSize.height * 0.02,
              ScreenSize.width * 0.05,
              ScreenSize.height * 0.03,
            ),
            child: Form(
              key: _formKey,
              child: AbsorbPointer(
                absorbing: widget.isLoading,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      decoration: buildTransactionInputDecoration(
                        label: 'Goal Title',
                        hint: 'e.g. New house',
                        icon: Icons.flag_outlined,
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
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
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d+\.?\d{0,2}'),
                        ),
                      ],
                      decoration: buildTransactionInputDecoration(
                        label: 'Amount',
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
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.015,
            ScreenSize.width * 0.05,
            ScreenSize.height * 0.03,
          ),
          decoration: BoxDecoration(
            color: HomePalette.background,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: AuthButton(
            label: 'ADD GOAL',
            isLoading: widget.isLoading,
            onPressed: widget.isLoading ? null : _submit,
          ),
        ),
      ],
    );
  }
}
