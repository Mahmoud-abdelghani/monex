import 'package:intl/intl.dart';

abstract final class TransactionFormatters {
  static final DateFormat _date = DateFormat('d MMM yyyy', 'en_US');
  static final DateFormat _month = DateFormat('MMM yyyy', 'en_US');
  static final NumberFormat _whole = NumberFormat('#,##0', 'en_US');
  static final NumberFormat _fraction = NumberFormat('#,##0.00', 'en_US');

  static String date(DateTime value) => _date.format(value.toLocal());

  static String month(DateTime value) => _month.format(value);

  /// Used while a number is counting up, so decimals do not flicker.
  static String animatedAmount(double value, {required bool hasFraction}) {
    return (hasFraction ? _fraction : _whole).format(value);
  }

  static String percent(double value) {
    final text = value >= 10 ? value.round().toString() : value.toStringAsFixed(1);
    final trimmed = text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
    return '$trimmed%';
  }
}
