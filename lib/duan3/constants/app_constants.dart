import 'package:flutter/material.dart';

/// Màu sắc dùng chung toàn ứng dụng.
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
