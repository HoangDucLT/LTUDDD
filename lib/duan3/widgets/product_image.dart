import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/product.dart';

/// Ảnh minh họa sản phẩm (nền chuyển sắc + biểu tượng), chạy được khi không có mạng.
/// Khi có ảnh thật, chỉ cần thay thân widget này bằng Image.asset / Image.network.
/// [variant] dùng để tạo các "ảnh" khác nhau cho thư viện ảnh ở màn chi tiết.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.variant = 0});

  final Product product;
  final int variant;

  static const _begins = [Alignment.topLeft, Alignment.topRight, Alignment.bottomLeft];
  static const _ends = [Alignment.bottomRight, Alignment.bottomLeft, Alignment.topRight];

  @override
  Widget build(BuildContext context) {
    final hsl = HSLColor.fromColor(product.color);
    final shifted = hsl.withHue((hsl.hue + variant * 25) % 360);
    final light = shifted.withLightness(0.68).toColor();
    final dark = shifted.withLightness(0.42).toColor();
    final index = variant % _begins.length;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: _begins[index],
          end: _ends[index],
          colors: [light, dark],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortest = math.min(constraints.maxWidth, constraints.maxHeight);
          final size = shortest.isFinite ? shortest * 0.4 : 48.0;
          return Center(
            child: Icon(product.icon, size: size, color: const Color(0xE6FFFFFF)),
          );
        },
      ),
    );
  }
}
