import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/payment_methods.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_input_decoration.dart';

class PaymentMethodDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  const PaymentMethodDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      // ignore: deprecated_member_use
      value: PaymentMethods.all.contains(value) ? value : null,
      isExpanded: true,
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(ScreenSize.height * 0.015),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: Colors.grey.shade500,
      ),
      decoration: buildTransactionInputDecoration(
        label: 'Payment method',
        hint: 'Select a method',
        icon: Icons.account_balance_wallet_outlined,
      ),
      items: [
        for (final method in PaymentMethods.all)
          DropdownMenuItem<String>(
            value: method,
            child: Row(
              children: [
                Icon(
                  PaymentMethods.iconFor(method),
                  size: ScreenSize.height * 0.022,
                  color: HomePalette.primary,
                ),
                SizedBox(width: ScreenSize.width * 0.03),
                Text(
                  method,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.017,
                    fontWeight: FontWeight.w500,
                    color: HomePalette.textDark,
                  ),
                ),
              ],
            ),
          ),
      ],
      onChanged: onChanged,
      validator: (selected) =>
          selected == null ? 'Select a payment method' : null,
    );
  }
}
