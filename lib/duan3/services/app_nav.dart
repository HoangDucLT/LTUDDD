import 'package:flutter/material.dart';

/// Chỉ số tab đang chọn của thanh điều hướng dưới (0: Sản phẩm, 1: Giỏ hàng, 2: Tài khoản).
class AppNav {
  AppNav._();

  static const int tabShop = 0;
  static const int tabCart = 1;
  static const int tabAccount = 2;

  static final ValueNotifier<int> tabIndex = ValueNotifier<int>(tabShop);

  /// Quay về màn hình chính và mở tab Sản phẩm.
  static void openShop(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    tabIndex.value = tabShop;
  }
}
