import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Hiện SnackBar nổi, thay thế SnackBar đang hiện (nếu có).
void showAppSnackBar(
  BuildContext context,
  String message, {
  Color color = AppColors.textPrimary,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        action: (actionLabel != null && onAction != null)
            ? SnackBarAction(label: actionLabel, textColor: Colors.white, onPressed: onAction)
            : null,
      ),
    );
}
