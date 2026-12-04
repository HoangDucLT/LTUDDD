import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'services/app_nav.dart';
import 'services/cart_service.dart';
import 'utils/format.dart';
import 'utils/snackbars.dart';
import 'widgets/empty_state_view.dart';
import 'widgets/product_image.dart';
import 'widgets/quantity_selector.dart';

/// Xóa một dòng khỏi giỏ và cho phép Hoàn tác bằng SnackBar (về đúng vị trí cũ).
void _removeWithUndo(BuildContext context, CartItem item) {
  final cart = CartService.instance;
  final index = cart.indexOf(item.product);
  final removed = cart.remove(item.product);
  if (removed == null) return;
  showAppSnackBar(
    context,
    'Đã xóa "${removed.product.name}" khỏi giỏ hàng',
    actionLabel: 'Hoàn tác',
    onAction: () => cart.insert(removed, index),
  );
}

/// GD 8 · Màn hình Giỏ hàng
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CartService.instance,
      builder: (context, _) {
        final cart = CartService.instance;
        final textPrimary = AppColors.textPrimaryOf(context);
        return Scaffold(
          backgroundColor: AppColors.backgroundOf(context),
          appBar: AppBar(
            title: Text(
              cart.isEmpty ? 'Giỏ hàng' : 'Giỏ hàng (${cart.totalQuantity})',
              style: TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            backgroundColor: AppColors.surfaceOf(context),
            surfaceTintColor: Colors.transparent,
            elevation: 0.5,
            automaticallyImplyLeading: false,
          ),
          body: cart.isEmpty ? const _EmptyCart() : _CartList(cart: cart),
          bottomNavigationBar: cart.isEmpty ? null : _CheckoutBar(cart: cart),
        );
      },
    );
  }
}

/// Giỏ rỗng: dùng lại EmptyStateView, có nút "Tiếp tục mua sắm".
class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      icon: Icons.shopping_cart_outlined,
      title: 'Giỏ hàng của bạn đang trống',
      description: 'Hãy khám phá cửa hàng và thêm những sản phẩm bạn yêu thích vào giỏ nhé.',
      actionLabel: 'Tiếp tục mua sắm',
      onAction: () => AppNav.tabIndex.value = AppNav.tabShop,
    );
  }
}

class _CartList extends StatelessWidget {
  const _CartList({required this.cart});

  final CartService cart;

  @override
  Widget build(BuildContext context) {
    final items = cart.items;
    return ListView.builder(
      padding: const EdgeInsets.all(AppSizes.s16),
      itemCount: items.length + 1, // phần tử cuối là bảng tính tiền
      itemBuilder: (context, index) {
        if (index == items.length) return _SummaryCard(cart: cart);
        return _CartItemTile(item: items[index]);
      },
    );
  }
}

/// Một dòng giỏ hàng, vuốt sang trái để xóa nhanh.
class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.s12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        child: Dismissible(// Vuốt sang trái để xóa
          key: ValueKey('cart-item-${item.product.id}'),
          direction: DismissDirection.endToStart,
          background: const _DeleteBackground(),
          onDismissed: (_) => _removeWithUndo(context, item),
          child: _CartItemCard(item: item),
        ),
      ),
    );
  }
}

class _DeleteBackground extends StatelessWidget {
  const _DeleteBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.danger,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: AppSizes.s24),
      child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final CartItem item;

  void _changeQuantity(BuildContext context, int quantity) {
    if (quantity <= 0) {
      _removeWithUndo(context, item); // về 0 thì xóa khỏi giỏ
    } else {
      CartService.instance.setQuantity(item.product, quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final textPrimary = AppColors.textPrimaryOf(context);
    final textSecondary = AppColors.textSecondaryOf(context);

    return Container(
      color: AppColors.surfaceOf(context),
      padding: const EdgeInsets.all(AppSizes.s12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
            child: SizedBox(
              width: AppSizes.cartImageSize,
              height: AppSizes.cartImageSize,
              child: ProductImage(product: product),
            ),
          ),
          const SizedBox(width: AppSizes.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: AppSizes.fontBody,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: AppSizes.s4),
                Text(// Giá sản phẩm
                  formatVnd(product.price),
                  style: TextStyle(color: textSecondary),
                ),
                const SizedBox(height: AppSizes.s8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    QuantitySelector(// Bộ chọn số lượng, có nút +/-, nhập số, hoặc xóa
                      quantity: item.quantity,
                      onChanged: (q) => _changeQuantity(context, q),
                    ),
                    const SizedBox(width: AppSizes.s8),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          formatVnd(item.lineTotal),
                          style: const TextStyle(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Bảng tính tiền tự cập nhật theo giỏ hàng.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.cart});

  final CartService cart;

  @override
  Widget build(BuildContext context) {
    final isFree = cart.shippingFee == 0;
    final textPrimary = AppColors.textPrimaryOf(context);

    return Container(
      padding: const EdgeInsets.all(AppSizes.s16),
      decoration: BoxDecoration(
        color: AppColors.surfaceOf(context),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Tạm tính', value: formatVnd(cart.subtotal)),
          const SizedBox(height: AppSizes.s8),
          _SummaryRow(
            label: 'Phí vận chuyển',
            value: isFree ? 'Miễn phí' : formatVnd(cart.shippingFee),
            valueColor: isFree ? AppColors.success : textPrimary,
          ),
          const SizedBox(height: AppSizes.s12),
          _ShippingHint(cart: cart),
          Divider(height: AppSizes.s24, color: AppColors.dividerOf(context)),
          _SummaryRow(
            label: 'Tổng cộng',
            value: formatVnd(cart.total),
            valueColor: AppColors.accent,
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final weight = bold ? FontWeight.bold : FontWeight.normal;
    final size = bold ? AppSizes.fontSubtitle : AppSizes.fontBody;
    final textPrimary = AppColors.textPrimaryOf(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: size, fontWeight: weight, color: textPrimary)),
        Text(
          value,
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.bold,
            color: valueColor ?? textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Gợi ý còn thiếu bao nhiêu để được miễn phí vận chuyển.
class _ShippingHint extends StatelessWidget {
  const _ShippingHint({required this.cart});

  final CartService cart;

  @override
  Widget build(BuildContext context) {
    final remaining = cart.amountToFreeShipping;
    if (remaining == 0) {
      return const Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.success, size: 18),
          SizedBox(width: AppSizes.s8),
          Expanded(
            child: Text(
              'Đơn hàng của bạn được miễn phí vận chuyển',
              style: TextStyle(color: AppColors.success, fontSize: AppSizes.fontCaption),
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mua thêm ${formatVnd(remaining)} để được miễn phí vận chuyển',
          style: TextStyle(
            color: AppColors.textSecondaryOf(context),
            fontSize: AppSizes.fontCaption,
          ),
        ),
        const SizedBox(height: AppSizes.s8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: cart.subtotal / AppConfig.freeShippingThreshold,
            minHeight: 6,
            backgroundColor: AppColors.dividerOf(context),
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

/// Thanh thanh toán cố định ở đáy.
class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.cart});

  final CartService cart;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceOf(context),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.s12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text( // Nhãn "Tổng cộng"
                      'Tổng cộng',
                      style: TextStyle(
                        color: AppColors.textSecondaryOf(context),
                        fontSize: AppSizes.fontCaption,
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatVnd(cart.total),
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.bold,
                          fontSize: AppSizes.fontTitle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSizes.s12),
              FilledButton(// Nút thanh toán, hiện tại chưa có chức năng
                onPressed: () => showAppSnackBar(
                  context,
                  'Chức năng thanh toán sẽ được bổ sung sau',
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  ),
                ),
                child: const Text('Thanh toán', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
