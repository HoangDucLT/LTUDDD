import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.color,
    required this.icon,
  });

  final int id;
  final String name;
  final String category;
  final int price;
  final int originalPrice;
  final double rating;
  final int reviewCount;
  final String description;
  final Color color; // màu nền ảnh minh họa
  final IconData icon; // biểu tượng ảnh minh họa

  bool get hasDiscount => originalPrice > price;

  int get discountPercent =>
      hasDiscount ? (((originalPrice - price) * 100) / originalPrice).round() : 0;

  /// Tag Hero dùng chung giữa thẻ sản phẩm và màn chi tiết.
  String get heroTag => 'product-image-$id';
}
