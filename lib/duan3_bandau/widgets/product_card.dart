import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/product.dart';
import '../utils/format.dart';
import 'discount_badge.dart';
import 'favorite_button.dart';
import 'product_image.dart';
import 'rating_row.dart';

/// Thẻ sản phẩm (GD 5), được tái sử dụng trong lưới ở GD 6.
/// Chiều cao cố định bởi lưới, phần tên luôn chiếm đúng 2 dòng nên bố cục không đổi.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
  });

  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // bo góc ảnh theo góc của thẻ
      margin: EdgeInsets.zero,
      elevation: 1,
      color: AppColors.surfaceOf(context),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _ImageSection(product: product)),
            _InfoSection(product: product, onAddToCart: onAddToCart),
          ],
        ),
      ),
    );
  }
}

class _ImageSection extends StatelessWidget {
  const _ImageSection({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Hero(tag: product.heroTag, child: ProductImage(product: product)),
        if (product.hasDiscount)// Hiển thị nhãn giảm giá nếu có
          Positioned(
            top: AppSizes.s8,
            left: AppSizes.s8,
            child: DiscountBadge(percent: product.discountPercent),
          ),
        Positioned(// Nút yêu thích (trái tim) ở góc trên bên phải
          top: AppSizes.s4,
          right: AppSizes.s4,
          child: FavoriteButton(product: product, size: 30),
        ),
      ],
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.product, required this.onAddToCart});

  final Product product;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(AppSizes.fontBody) / AppSizes.fontBody;
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _NameText(name: product.name, scale: scale),
          const SizedBox(height: AppSizes.s4),
          RatingRow(rating: product.rating, reviewCount: product.reviewCount),
          const SizedBox(height: AppSizes.s4),
          _PriceBlock(product: product, scale: scale),
          const SizedBox(height: AppSizes.s8),
          SizedBox(// Nút thêm vào giỏ hàng, chiều cao cố định theo thiết kế
            height: AppSizes.smallButtonHeight * scale,
            child: FilledButton.icon(
              onPressed: onAddToCart,
              icon: const Icon(Icons.add_shopping_cart, size: 16),
              label: const Text('Thêm vào giỏ'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: EdgeInsets.zero,
                textStyle: const TextStyle(fontSize: AppSizes.fontCaption),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tên tối đa 2 dòng, luôn giữ chỗ đủ 2 dòng để các thẻ cao bằng nhau.
class _NameText extends StatelessWidget {
  const _NameText({required this.name, required this.scale});

  final String name;
  final double scale;

  static const double _lineHeight = 1.25;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.fontBody * _lineHeight * 2 * scale,
      child: Text(
        name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: AppSizes.fontBody,
          fontWeight: FontWeight.w600,
          height: _lineHeight,
          color: AppColors.textPrimaryOf(context),
        ),
      ),
    );
  }
}

/// Giá hiện tại (cam, đậm) và giá gốc (xám, gạch ngang) ở dòng dưới.
class _PriceBlock extends StatelessWidget {
  const _PriceBlock({required this.product, required this.scale});

  final Product product;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            formatVnd(product.price),
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
              fontSize: AppSizes.fontSubtitle,
            ),
          ),
        ),
        SizedBox(
          height: AppSizes.fontCaption * 1.4 * scale,
          child: product.hasDiscount
              ? FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formatVnd(product.originalPrice),
                    style: TextStyle(
                      color: AppColors.textSecondaryOf(context),
                      fontSize: AppSizes.fontCaption,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                )
              : null,
        ),
      ],
    );
  }
}
