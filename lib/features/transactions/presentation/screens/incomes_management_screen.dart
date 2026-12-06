import 'package:flutter/material.dart';
import 'package:monex/features/transactions/presentation/screens/transaction_management_screen.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';

class IncomesManagementScreen extends StatelessWidget {
  const IncomesManagementScreen({super.key});

  static const String routeName = '/incomes';

  @override
  Widget build(BuildContext context) {
    return const TransactionManagementScreen(type: TransactionType.income);
  }
}
