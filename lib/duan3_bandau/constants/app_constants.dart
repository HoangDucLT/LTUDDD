import 'package:flutter/material.dart';

/// Màu sắc dùng chung toàn ứng dụng (hỗ trợ cả chế độ Sáng và Tối).
class AppColors {
  AppColors._();

  static const Color primary = Colors.blue;
  static const Color accent = Color(0xFFFF6D00); // màu cam cho giá
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.grey;
  static const Color danger = Colors.red;
  static const Color success = Colors.green;
  static const Color star = Color(0xFFFFB300);
  static const Color shadow = Color(0x14000000);

  // Bảng màu chế độ tối
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceVariant = Color(0xFF2A2A2A);
  static const Color darkTextPrimary = Color(0xFFF1F3F5);
  static const Color darkTextSecondary = Color(0xFF9E9E9E);
  static const Color darkBorder = Color(0xFF333333);
  static const Color darkSoftBlue = Color(0xFF1A2B3C);
  static const Color darkIconButtonBg = Color(0xCC242424);
  static const Color darkShadow = Color(0x4D000000);

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color backgroundOf(BuildContext context) =>
      isDark(context) ? darkBackground : background;

  static Color surfaceOf(BuildContext context) =>
      isDark(context) ? darkSurface : surface;

  static Color surfaceVariantOf(BuildContext context) =>
      isDark(context) ? darkSurfaceVariant : Colors.grey.shade100;

  static Color textPrimaryOf(BuildContext context) =>
      isDark(context) ? darkTextPrimary : textPrimary;

  static Color textSecondaryOf(BuildContext context) =>
      isDark(context) ? darkTextSecondary : textSecondary;

  static Color borderOf(BuildContext context) =>
      isDark(context) ? darkBorder : Colors.grey.shade300;

  static Color dividerOf(BuildContext context) =>
      isDark(context) ? darkBorder : Colors.grey.shade200;

  static Color softBlueBgOf(BuildContext context) =>
      isDark(context) ? darkSoftBlue : const Color(0xFFE3F2FD);

  static Color iconButtonBgOf(BuildContext context) =>
      isDark(context) ? darkIconButtonBg : const Color(0xE6FFFFFF);

  static Color shadowOf(BuildContext context) =>
      isDark(context) ? darkShadow : shadow;
}

/// Kích thước, khoảng cách, cỡ chữ dùng chung (không viết cứng số đo rải rác).
class AppSizes {
  AppSizes._();

  // Khoảng cách
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s24 = 24;

  // Bo góc
  static const double radiusSmall = 8;
  static const double radiusMedium = 12;
  static const double radiusPill = 24;

  // Cỡ chữ
  static const double fontCaption = 12;
  static const double fontBody = 14;
  static const double fontSubtitle = 16;
  static const double fontTitle = 20;

  // Kích thước thành phần
  static const double productCardHeight = 310;
  static const double detailImageHeight = 340;
  static const double cartImageSize = 80;
  static const double smallButtonHeight = 34;
  static const double iconButton = 36;
}

/// Quy tắc nghiệp vụ của giỏ hàng.
class AppConfig {
  AppConfig._();

  static const int freeShippingThreshold = 500000; // từ 500.000 ₫ miễn phí vận chuyển
  static const int shippingFee = 30000;
  static const int maxQuantity = 99;
}
