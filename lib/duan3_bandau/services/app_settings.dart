import 'package:flutter/foundation.dart';

/// Quản lý trạng thái cài đặt dùng chung toàn ứng dụng (như Chế độ tối).
class AppSettings {
  AppSettings._();

  static final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);

  static void setDarkMode(bool value) {
    if (isDarkMode.value != value) {
      isDarkMode.value = value;
    }
  }
}
