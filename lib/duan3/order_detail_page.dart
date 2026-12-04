import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'models/order.dart';
import 'utils/format.dart';
import 'widgets/product_image.dart';
import 'widgets/status_chip.dart';

/// Chi tiết đơn hàng, ảnh bay sang bằng hiệu ứng Hero.
class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key, required this.order});

  final OrderInfo order;

  @override
  Widget build(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(order.code, style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        children: [
          Hero(
            tag: order.heroTag,
            child: SizedBox(
              height: AppSizes.detailImageHeight,
              child: ProductImage(product: order.product),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusChip(label: order.statusLabel, color: order.status.color),
                const SizedBox(height: AppSizes.s12),
                Text(
                  order.product.name,
                  style: TextStyle(
                    fontSize: AppSizes.fontTitle,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: AppSizes.s16),
                _InfoLine(label: 'Đơn giá', value: formatVnd(order.product.price)),
                _InfoLine(label: 'Số lượng', value: 'x${order.quantity}'),
                Divider(height: AppSizes.s24, color: AppColors.dividerOf(context)),
                _InfoLine(label: 'Tổng cộng', value: formatVnd(order.total), bold: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.s4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.textSecondaryOf(context))),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: bold ? AppSizes.fontSubtitle : AppSizes.fontBody,
              color: bold ? AppColors.accent : textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
