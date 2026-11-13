import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/product.dart';

/// Ảnh sản phẩm. Ưu tiên ảnh thật (mạng hoặc asset); đang tải hoặc lỗi thì
/// hiện ảnh minh họa nền chuyển sắc. [variant] chọn ảnh thứ mấy trong danh sách
/// (dùng cho thư viện ảnh vuốt ngang ở màn chi tiết).
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.variant = 0});

  final Product product;
  final int variant;

  String? get _source {
    if (product.images.isEmpty) return null;
    return product.images[variant % product.images.length];
  }

  @override
  Widget build(BuildContext context) {
    final source = _source;
    final placeholder = _GradientPlaceholder(product: product, variant: variant);
    if (source == null) return placeholder;

    Widget errorBuilder(BuildContext _, Object __, StackTrace? ___) => placeholder;

    return SizedBox.expand(
      child: source.startsWith('assets/')
          ? Image.asset(source, fit: BoxFit.cover, errorBuilder: errorBuilder)
          : Image.network(
              source,
              fit: BoxFit.cover,
              errorBuilder: errorBuilder,
              loadingBuilder: (context, child, progress) =>
                  progress == null ? child : placeholder,
            ),
    );
  }
}

/// Ảnh minh họa (nền chuyển sắc + biểu tượng) khi chưa có ảnh thật.
class _GradientPlaceholder extends StatelessWidget {
  const _GradientPlaceholder({required this.product, required this.variant});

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