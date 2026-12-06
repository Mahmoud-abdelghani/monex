import 'package:flutter/material.dart';
import 'package:monex/features/transactions/presentation/screens/transaction_management_screen.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

class ExpensesManagementScreen extends StatelessWidget {
  const ExpensesManagementScreen({super.key});

  static const String routeName = '/expenses';

  @override
  Widget build(BuildContext context) {
    return const TransactionManagementScreen(type: TransactionType.expense);
  }
}
