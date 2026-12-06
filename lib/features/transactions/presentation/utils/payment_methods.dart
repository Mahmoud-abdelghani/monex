import 'package:flutter/material.dart';

abstract final class PaymentMethods {
  static const String visa = 'Visa';
  static const String cash = 'Cash';

  static const List<String> all = [visa, cash];

  static IconData iconFor(String method) =>
      method == visa ? Icons.credit_card_rounded : Icons.payments_outlined;

  /// Returns the supported method that matches [raw] ignoring case, or null
  /// when the stored value is not one of the supported methods.
  static String? match(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final method in all) {
      if (method.toLowerCase() == normalized) return method;
    }
    return null;
  }
}
