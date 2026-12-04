import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'data/sample_products.dart';
import 'models/product.dart';
import 'product_detail_page.dart';
import 'services/app_nav.dart';
import 'services/favorites_service.dart';
import 'utils/format.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/favorite_button.dart';
import 'widgets/product_image.dart';

/// Danh sách sản phẩm yêu thích (từ menu Tài khoản).
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Sản phẩm yêu thích',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: AnimatedBuilder(
        animation: FavoritesService.instance,
        builder: (context, _) {
          final items = SampleData.products.where(FavoritesService.instance.isFavorite).toList();
          if (items.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.favorite_border,
              title: 'Chưa có sản phẩm yêu thích',
              description: 'Chạm vào biểu tượng trái tim ở mỗi sản phẩm để lưu lại xem sau.',
              buttonText: 'Khám phá sản phẩm',
              onPressed: () => AppNav.openShop(context),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSizes.s16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSizes.s8),
            itemBuilder: (context, index) => _FavoriteTile(product: items[index]),
          );
        },
      ),
    );
  }
}

class _FavoriteTile extends StatelessWidget {
  const _FavoriteTile({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: AppColors.surfaceOf(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
      ),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        child: SizedBox.square(dimension: 56, child: ProductImage(product: product)),
      ),
      title: Text(
        product.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: AppSizes.fontBody,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimaryOf(context),
        ),
      ),
      subtitle: Text(
        formatVnd(product.price),
        style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold),
      ),
      trailing: FavoriteButton(product: product, size: 32),
    );
  }
}
