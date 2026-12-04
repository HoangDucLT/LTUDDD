import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'data/sample_products.dart';
import 'orders_page.dart';
import 'utils/format.dart';
import 'widgets/status_chip.dart';

class _Stat {
  const _Stat(this.icon, this.value, this.label, this.color);

  final IconData icon;
  final String value;
  final String label;
  final Color color;
}

class _RecentOrder {
  const _RecentOrder(this.code, this.customer, this.total, this.status, this.color);

  final String code;
  final String customer;
  final int total;
  final String status;
  final Color color;
}

const _recentOrders = [
  _RecentOrder('#DH-2026-0150', 'Nguyễn Minh Anh', 29990000, 'Chờ xác nhận', AppColors.accent),
  _RecentOrder('#DH-2026-0149', 'Trần Quốc Bảo', 6490000, 'Đang giao', AppColors.primary),
  _RecentOrder('#DH-2026-0148', 'Lê Thu Hà', 590000, 'Đã giao', AppColors.success),
  _RecentOrder('#DH-2026-0147', 'Phạm Gia Huy', 2290000, 'Đã hủy', AppColors.danger),
  _RecentOrder('#DH-2026-0146', 'Võ Ngọc Lan', 799000, 'Đã giao', AppColors.success),
];

/// GD 11 · Màn hình Tổng quan (dành cho admin)
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  List<_Stat> _buildStats() => [
        const _Stat(Icons.receipt_long_outlined, '1.248', 'Đơn hàng', AppColors.primary),
        const _Stat(Icons.payments_outlined, '86,4 tr', 'Doanh thu', AppColors.success),
        const _Stat(Icons.people_outline, '532', 'Khách hàng', AppColors.accent),
        _Stat(Icons.inventory_2_outlined, '${SampleData.products.length}', 'Sản phẩm', Colors.purple),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Tổng quan',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: CustomScrollView(
        slivers: [
          _StatsGrid(stats: _buildStats()),
          SliverToBoxAdapter(
            child: _RecentHeader(
              onSeeAll: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrdersPage()),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(AppSizes.s16, 0, AppSizes.s16, AppSizes.s24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _RecentOrderTile(order: _recentOrders[index]),
                childCount: _recentOrders.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Lưới tự đổi 2 cột (điện thoại) <-> 4 cột (rộng hơn 600dp), chỉ một đoạn code.
class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final List<_Stat> stats;

  static const double _wideBreakpoint = 600;
  static const double _cardHeight = 124;

  @override
  Widget build(BuildContext context) {
    final textScale =
        MediaQuery.textScalerOf(context).scale(AppSizes.fontBody) / AppSizes.fontBody;
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.crossAxisExtent > _wideBreakpoint ? 4 : 2;
        return SliverPadding(
          padding: const EdgeInsets.all(AppSizes.s16),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSizes.s12,
              crossAxisSpacing: AppSizes.s12,
              mainAxisExtent: _cardHeight * textScale.clamp(1.0, 1.5),
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _StatCard(stat: stats[index]),
              childCount: stats.length,
            ),
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});

  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 1,
      color: AppColors.surfaceOf(context),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: stat.color.withValues(alpha: 0.15),
              child: Icon(stat.icon, size: 20, color: stat.color),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                stat.value,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
            ),
            Text(
              stat.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppSizes.fontBody,
                color: AppColors.textSecondaryOf(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentHeader extends StatelessWidget {
  const _RecentHeader({required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.s16, AppSizes.s8, AppSizes.s8, AppSizes.s8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Đơn hàng gần đây',
              style: TextStyle(
                fontSize: AppSizes.fontSubtitle,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimaryOf(context),
              ),
            ),
          ),
          TextButton(onPressed: onSeeAll, child: const Text('Xem tất cả')),
        ],
      ),
    );
  }
}

class _RecentOrderTile extends StatelessWidget {
  const _RecentOrderTile({required this.order});

  final _RecentOrder order;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.s8),
      child: ListTile(
        tileColor: AppColors.surfaceOf(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        ),
        title: Text(
          order.code,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimaryOf(context),
          ),
        ),
        subtitle: Text(
          '${order.customer} • ${formatVnd(order.total)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: StatusChip(label: order.status, color: order.color),
      ),
    );
  }
}
