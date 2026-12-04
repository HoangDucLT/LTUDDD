import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'data/sample_orders.dart';
import 'models/order.dart';
import 'order_detail_page.dart';
import 'services/app_nav.dart';
import 'utils/format.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/product_image.dart';
import 'widgets/status_chip.dart';

/// GD 16 · Màn hình Đơn hàng có Tab
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  static const _tabs = OrderStatus.values;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        backgroundColor: AppColors.backgroundOf(context),
        appBar: AppBar(
          title: Text(
            'Đơn hàng của tôi',
            style: TextStyle(
              color: AppColors.textPrimaryOf(context),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          backgroundColor: AppColors.surfaceOf(context),
          surfaceTintColor: Colors.transparent,
          bottom: TabBar(
            labelColor: AppColors.primary,
            indicatorColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondaryOf(context),
            tabs: [for (final status in _tabs) Tab(text: status.tabLabel)],
          ),
        ),
        body: TabBarView(
          children: [for (final status in _tabs) _OrderList(status: status)],
        ),
      ),
    );
  }
}

/// Mỗi tab một danh sách, giữ nguyên vị trí cuộn khi chuyển tab.
class _OrderList extends StatefulWidget {
  const _OrderList({required this.status});

  final OrderStatus status;

  @override
  State<_OrderList> createState() => _OrderListState();
}

class _OrderListState extends State<_OrderList> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // bắt buộc khi dùng AutomaticKeepAliveClientMixin
    final orders = SampleOrders.byStatus(widget.status);

    if (orders.isEmpty) {
      return EmptyStateWidget(
        icon: Icons.inventory_2_outlined,
        title: 'Chưa có đơn hàng "${widget.status.tabLabel}"',
        description: 'Các đơn bạn đặt sẽ hiện ở đây. Chọn sản phẩm ưng ý và đặt hàng nhé.',
        buttonText: 'Mua sắm ngay',
        onPressed: () => AppNav.openShop(context),
      );
    }

    return ListView.separated(
      key: PageStorageKey('orders-${widget.status.name}'),
      padding: const EdgeInsets.all(AppSizes.s16),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSizes.s12),
      itemBuilder: (context, index) => _OrderCard(order: orders[index]),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final OrderInfo order;

  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrderDetailPage(order: order)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      elevation: 1,
      color: AppColors.surfaceOf(context),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: InkWell(
        onTap: () => _openDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.s12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: order.heroTag,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  child: SizedBox.square(
                    dimension: AppSizes.cartImageSize,
                    child: ProductImage(product: order.product),
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.s12),
              Expanded(child: _OrderInfoColumn(order: order)),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderInfoColumn extends StatelessWidget {
  const _OrderInfoColumn({required this.order});

  final OrderInfo order;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                order.code,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.s8),
            StatusChip(label: order.statusLabel, color: order.status.color),
          ],
        ),
        const SizedBox(height: AppSizes.s4),
        Text(
          order.product.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: AppSizes.fontBody,
            color: AppColors.textPrimaryOf(context),
          ),
        ),
        const SizedBox(height: AppSizes.s8),
        Text(
          formatVnd(order.total),
          style: const TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
