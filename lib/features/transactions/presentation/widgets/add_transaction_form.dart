import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/auth/presentation/widgets/auth_button.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/category_info.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/category_choice_chip.dart';
import 'package:monex/features/transactions/presentation/widgets/payment_method_dropdown.dart';
import 'package:monex/features/transactions/presentation/widgets/week_date_picker.dart';

class AddTransactionValues {
  final String title;
  final double amount;
  final String method;
  final String categoryId;
  final DateTime date;

  const AddTransactionValues({
    required this.title,
    required this.amount,
    required this.method,
    required this.categoryId,
    required this.date,
  });
}

class AddTransactionForm extends StatefulWidget {
  final TransactionType type;
  final List<CategoryInfo> categories;
  final bool isLoading;
  final ValueChanged<AddTransactionValues> onSubmit;

  const AddTransactionForm({
    super.key,
    required this.type,
    required this.categories,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<AddTransactionForm> createState() => _AddTransactionFormState();
}

class _AddTransactionFormState extends State<AddTransactionForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  DateTime _date = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  String? _method;
  String? _categoryId;
  String? _categoryError;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (_categoryId == null) {
      setState(() => _categoryError = 'Please select a category');
    }
    if (!isValid || _categoryId == null) return;

    // The picked day is combined with the current time so entries added on
    // the same day keep a sensible newest-first order.
    final now = DateTime.now();
    final date = DateTime(
      _date.year,
      _date.month,
      _date.day,
      now.hour,
      now.minute,
      now.second,
    );

    widget.onSubmit(
      AddTransactionValues(
        title: _titleController.text.trim(),
        amount: double.parse(_amountController.text),
        method: _method!,
        categoryId: _categoryId!,
        date: date,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final type = widget.type;
    final noun = type.isIncome ? 'Income' : 'Expense';
    final gap = SizedBox(height: ScreenSize.height * 0.02);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              ScreenSize.width * 0.05,
              ScreenSize.height * 0.01,
              ScreenSize.width * 0.05,
              ScreenSize.height * 0.03,
            ),
            child: Form(
              key: _formKey,
              child: AbsorbPointer(
                absorbing: widget.isLoading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WeekDatePicker(
                      selectedDate: _date,
                      onChanged: (date) => setState(() => _date = date),
                    ),
                    gap,
                    TextFormField(
                      controller: _titleController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      decoration: buildTransactionInputDecoration(
                        label: '$noun Title',
                        hint: 'Enter a title',
                        icon: Icons.label_outline,
                      ),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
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
                    PaymentMethodDropdown(
                      value: _method,
                      onChanged: (value) => setState(() => _method = value),
                    ),
                    gap,
                    Text(
                      '$noun Category',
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
                              onTap: () => setState(() {
                                _categoryId = category.id;
                                _categoryError = null;
                              }),
                            ),
                        ],
                      ),
                    if (_categoryError != null) ...[
                      SizedBox(height: ScreenSize.height * 0.008),
                      Text(
                        _categoryError!,
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.0145,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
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
            label: 'ADD ${noun.toUpperCase()}',
            isLoading: widget.isLoading,
            onPressed: widget.isLoading ? null : _submit,
          ),
        ),
      ],
    );
  }
}