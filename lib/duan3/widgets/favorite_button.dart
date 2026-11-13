import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/product.dart';
import '../services/favorites_service.dart';
import 'round_icon_button.dart';

/// Nút yêu thích tròn, tự cập nhật theo FavoritesService.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.product, this.size = AppSizes.iconButton});

  final Product product;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: FavoritesService.instance,
      builder: (context, _) {
        final isFavorite = FavoritesService.instance.isFavorite(product);
        return RoundIconButton(
          size: size,
          icon: isFavorite ? Icons.favorite : Icons.favorite_border,
          iconColor: isFavorite ? AppColors.danger : AppColors.textPrimaryOf(context),
          onTap: () => FavoritesService.instance.toggle(product),
        );
      },
    );
  }
}
