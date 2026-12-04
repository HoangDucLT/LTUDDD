import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'product.dart';

/// Ba nhóm đơn hàng ứng với ba tab ở GD 16.
enum OrderStatus {
  pending('Chờ xử lý', AppColors.accent),
  shipping('Đang giao', AppColors.primary),
  delivered('Đã giao', AppColors.success);

  const OrderStatus(this.tabLabel, this.color);

  final String tabLabel;
  final Color color;
}

class OrderInfo {
  const OrderInfo({
    required this.code,
    required this.status,
    required this.statusLabel,
    required this.product,
    this.quantity = 1,
  });

  final String code;
  final OrderStatus status;
  final String statusLabel; // VD: "Chờ xác nhận", "Chờ lấy hàng"
  final Product product;
  final int quantity;

  int get total => product.price * quantity;

  /// Tag Hero dùng chung giữa thẻ đơn hàng và màn chi tiết.
  String get heroTag => 'order-image-$code';
}
