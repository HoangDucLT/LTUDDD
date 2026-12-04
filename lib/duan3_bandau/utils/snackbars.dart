import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Hiện SnackBar nổi, thay thế SnackBar đang hiện (nếu có).
void showAppSnackBar(
  BuildContext context,
  String message, {
  Color? color,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final defaultColor =
      AppColors.isDark(context) ? const Color(0xFF2C2C2C) : AppColors.textPrimary;
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: color ?? defaultColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        action: (actionLabel != null && onAction != null)
            ? SnackBarAction(label: actionLabel, textColor: Colors.white, onPressed: onAction)
            : null,
      ),
    );
}
