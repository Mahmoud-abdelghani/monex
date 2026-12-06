import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

InputDecoration buildTransactionInputDecoration({
  required String label,
  required String hint,
  required IconData icon,
  Widget? suffixIcon,
  String? suffixText,
  String? helperText,
}) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.015),
        borderSide: BorderSide(color: color),
      );

  return InputDecoration(
    labelText: label,
    hintText: hint,
    helperText: helperText,
    prefixIcon: Icon(icon, size: ScreenSize.height * 0.022),
    suffixIcon: suffixIcon,
    suffixText: suffixText,
    filled: true,
    fillColor: Colors.grey.shade50,
    contentPadding: EdgeInsets.symmetric(
      horizontal: ScreenSize.width * 0.04,
      vertical: ScreenSize.height * 0.018,
    ),
    enabledBorder: border(Colors.grey.shade400),
    focusedBorder: border(HomePalette.primary),
    errorBorder: border(Colors.redAccent),
    focusedErrorBorder: border(Colors.redAccent),
    disabledBorder: border(Colors.grey.shade300),
  );
}
