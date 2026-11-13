import 'package:flutter/foundation.dart';

/// Chỉ số tab đang chọn của thanh điều hướng dưới (0: Sản phẩm, 1: Giỏ hàng, 2: Cài đặt).
/// Cho phép bất kỳ màn hình nào cũng chuyển tab được.
class AppNav {
  AppNav._();

  static const int tabShop = 0;
  static const int tabCart = 1;
  static const int tabSettings = 2;

  static final ValueNotifier<int> tabIndex = ValueNotifier<int>(tabShop);
}
