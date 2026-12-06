import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';

abstract final class TransactionFilters {
  static List<TransactionItem> forMonth(
    List<TransactionItem> items,
    DateTime month,
  ) {
    return items.where((item) => item.isInMonth(month)).toList(growable: false);
  }

  static double total(Iterable<TransactionItem> items) {
    var sum = 0.0;
    for (final item in items) {
      sum += item.amount;
    }
    return sum;
  }
}
