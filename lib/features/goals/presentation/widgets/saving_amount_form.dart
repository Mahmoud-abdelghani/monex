import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/auth/presentation/widgets/auth_button.dart';
import 'package:monex/features/goals/presentation/utils/goal_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

/// Single-amount form shared by Add Saving and Edit Saving. When [date] is
/// given it is shown in a disabled field, because a saving's date is fixed.
class SavingAmountForm extends StatefulWidget {
  final double? initialAmount;
  final DateTime? date;
  final String submitLabel;
  final bool isLoading;
  final ValueChanged<double> onSubmit;

  const SavingAmountForm({
    super.key,
    this.initialAmount,
    this.date,
    required this.submitLabel,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<SavingAmountForm> createState() => _SavingAmountFormState();
}

class _SavingAmountFormState extends State<SavingAmountForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    final amount = widget.initialAmount;
    final isWhole = amount != null && amount == amount.roundToDouble();

    _amountController = TextEditingController(
      text: amount == null ? '' : amount.toStringAsFixed(isWhole ? 0 : 2),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(double.parse(_amountController.text));
  }

  @override
  Widget build(BuildContext context) {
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
                  controller: _amountController,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                  onFieldSubmitted: (_) {
                    if (!widget.isLoading) _submit();
                  },
                  decoration: buildTransactionInputDecoration(
                    label: 'Amount',
                    hint: '0.00',
                    icon: Icons.attach_money_outlined,
                    suffixText: 'EGP',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Amount is required';
                    }
                    final parsed = double.tryParse(value);
                    if (parsed == null) return 'Enter a valid number';
                    if (parsed <= 0) return 'Amount must be greater than zero';
                    return null;
                  },
                ),
                if (widget.date != null) ...[
                  SizedBox(height: ScreenSize.height * 0.018),
                  TextFormField(
                    enabled: false,
                    initialValue: GoalFormatters.date(widget.date!),
                    style: TextStyle(color: Colors.grey.shade600),
                    decoration: buildTransactionInputDecoration(
                      label: 'Date',
                      hint: '',
                      icon: Icons.calendar_today_outlined,
                      suffixIcon:
                          const Icon(Icons.lock_outline_rounded, size: 18),
                      helperText: 'The date cannot be changed',
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: ScreenSize.height * 0.028),
          AuthButton(
            label: widget.submitLabel,
            isLoading: widget.isLoading,
            onPressed: widget.isLoading ? null : _submit,
          ),
        ],
      ),
    );
  }
}
