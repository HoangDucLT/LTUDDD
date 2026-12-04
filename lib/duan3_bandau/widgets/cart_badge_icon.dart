import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../services/cart_service.dart';

/// Icon giỏ hàng có huy hiệu số lượng, tự cập nhật theo CartService.
class CartBadgeIcon extends StatelessWidget {
  const CartBadgeIcon({super.key, this.icon = Icons.shopping_cart_outlined});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CartService.instance,
      builder: (context, _) {
        final count = CartService.instance.totalQuantity;
        return Badge(
          label: Text('$count'),
          isLabelVisible: count > 0,
          backgroundColor: AppColors.accent,
          child: Icon(icon),
        );
      },
    );
  }
}
