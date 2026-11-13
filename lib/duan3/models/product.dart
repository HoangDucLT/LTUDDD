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
    this.images = const [],
  });

  final int id;
  final String name;
  final String category;
  final int price;
  final int originalPrice;
  final double rating;
  final int reviewCount;
  final String description;
  final Color color; // màu nền ảnh minh họa (dùng khi chưa có ảnh)
  final IconData icon; // biểu tượng ảnh minh họa
  final List<String> images; // link https://... hoặc đường dẫn assets/...

  bool get hasDiscount => originalPrice > price;

  int get discountPercent =>
      hasDiscount ? (((originalPrice - price) * 100) / originalPrice).round() : 0;

  /// Tag Hero dùng chung giữa thẻ sản phẩm và màn chi tiết.
  String get heroTag => 'product-image-$id';

  /// Trả về bản sao của sản phẩm với danh sách ảnh mới.
  Product withImages(List<String> images) => Product(
        id: id,
        name: name,
        category: category,
        price: price,
        originalPrice: originalPrice,
        rating: rating,
        reviewCount: reviewCount,
        description: description,
        color: color,
        icon: icon,
        images: images,
      );
}