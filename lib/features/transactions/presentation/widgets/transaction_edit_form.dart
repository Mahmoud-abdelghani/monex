import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/auth/presentation/widgets/auth_button.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/payment_methods.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/widgets/category_choice_chip.dart';
import 'package:monex/features/transactions/presentation/widgets/payment_method_dropdown.dart';

/// The editable values. The id, user id and date always come from the
/// original transaction and are never part of this object.
class TransactionEditValues {
  final String title;
  final double amount;
  final String method;
  final String categoryId;

  const TransactionEditValues({
    required this.title,
    required this.amount,
    required this.method,
    required this.categoryId,
  });
}

class TransactionEditForm extends StatefulWidget {
  final TransactionItem item;
  final List<CategoryInfo> categories;
  final bool isLoading;
  final ValueChanged<TransactionEditValues> onSubmit;

  const TransactionEditForm({
    super.key,
    required this.item,
    required this.categories,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<TransactionEditForm> createState() => _TransactionEditFormState();
}

class _TransactionEditFormState extends State<TransactionEditForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late String? _method;
  late String _categoryId;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    final isWhole = item.amount == item.amount.roundToDouble();

    _titleController = TextEditingController(text: item.title);
    _amountController = TextEditingController(
      text: item.amount.toStringAsFixed(isWhole ? 0 : 2),
    );
    _method = PaymentMethods.match(item.method);
    _categoryId = item.categoryId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    widget.onSubmit(
      TransactionEditValues(
        title: _titleController.text.trim(),
        amount: double.parse(_amountController.text),
        method: _method!,
        categoryId: _categoryId,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: buildTransactionInputDecoration(
                    label: 'Title',
                    hint: 'Enter a title',
                    icon: Icons.label_outline,
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Title is required'
                      : null,
                ),
                gap,
                TextFormField(
                  controller: _amountController,
                  textInputAction: TextInputAction.done,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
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
                PaymentMethodDropdown(
                  value: _method,
                  onChanged: (value) => setState(() => _method = value),
                ),
                gap,
                TextFormField(
                  enabled: false,
                  initialValue: TransactionFormatters.date(widget.item.date),
                  style: TextStyle(color: Colors.grey.shade600),
                  decoration: buildTransactionInputDecoration(
                    label: 'Date',
                    hint: '',
                    icon: Icons.calendar_today_outlined,
                    suffixIcon: const Icon(Icons.lock_outline_rounded, size: 18),
                    helperText: 'The date cannot be changed',
                  ),
                ),
                gap,
                Text(
                  'Category',
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0165,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.textDark,
                  ),
                ),
                SizedBox(height: ScreenSize.height * 0.012),
                if (widget.categories.isEmpty)
                  Text(
                    'No categories available',
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.015,
                      color: HomePalette.textGrey,
                    ),
                  )
                else
                  Wrap(
                    spacing: ScreenSize.width * 0.025,
                    runSpacing: ScreenSize.height * 0.012,
                    children: [
                      for (final category in widget.categories)
                        CategoryChoiceChip(
                          key: ValueKey(category.id),
                          category: category,
                          isSelected: category.id == _categoryId,
                          onTap: () => setState(() => _categoryId = category.id),
                        ),
                    ],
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
