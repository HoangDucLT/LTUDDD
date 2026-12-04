import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../login_page.dart';

/// Hộp thoại xác nhận đăng xuất. Chọn "Hủy" thì không làm gì.
/// Chọn "Đăng xuất" thì xóa hết màn hình và về trang đăng nhập.
Future<void> confirmLogout(
  BuildContext context, {
  String title = 'Xác nhận đăng xuất',
  String message = 'Bạn có chắc chắn muốn đăng xuất khỏi ứng dụng không?',
  String cancelLabel = 'Hủy',
  String confirmLabel = 'Đăng xuất',
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );

  if (confirmed == true && context.mounted) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }
}
