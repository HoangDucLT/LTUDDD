import 'package:flutter/material.dart';
import 'constants/app_constants.dart';

class _Notice {
  _Notice({
    required this.title,
    required this.time,
    required this.icon,
    required this.today,
    this.read = false,
  });

  final String title;
  final String time;
  final IconData icon;
  final bool today;
  bool read;
}

/// GD 9 · Màn hình Thông báo
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<_Notice> _items = [
    _Notice(title: 'Đơn hàng #DH-2026-0148 đã được xác nhận', time: '2 giờ trước', icon: Icons.receipt_long, today: true),
    _Notice(title: 'Giảm 25% điện thoại, chỉ áp dụng hôm nay', time: '3 giờ trước', icon: Icons.local_offer, today: true),
    _Notice(title: 'Shipper đang giao đơn #DH-2026-0130', time: '5 giờ trước', icon: Icons.local_shipping, today: true),
    _Notice(title: 'Hãy đánh giá sản phẩm bạn đã mua', time: 'Hôm qua', icon: Icons.star, today: false, read: true),
    _Notice(title: 'Cập nhật chính sách đổi trả', time: '2 ngày trước', icon: Icons.policy, today: false, read: true),
    _Notice(title: 'Chào mừng bạn đến với ShopEasy', time: '1 tuần trước', icon: Icons.waving_hand, today: false, read: true),
  ];

  int get _unread => _items.where((n) => !n.read).length;

  void _markRead(_Notice notice) {
    if (notice.read) return;
    setState(() => notice.read = true);
  }

  void _markAllRead() {
    setState(() {
      for (final notice in _items) {
        notice.read = true;
      }
    });
  }

  Future<void> _refresh() async {
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    setState(() {
      _items.insert(
        0,
        _Notice(
          title: 'Bạn có thông báo mới lúc $hh:$mm',
          time: 'Vừa xong',
          icon: Icons.notifications_active_outlined,
          today: true,
        ),
      );
    });
  }

  List<Widget> _section(String title, List<_Notice> list) {
    if (list.isEmpty) return const <Widget>[];
    return [
      _SectionHeader(title),
      for (var i = 0; i < list.length; i++) ...[
        _NoticeTile(notice: list[i], onTap: () => _markRead(list[i])),
        if (i < list.length - 1)
          Divider(height: 1, indent: 72, color: AppColors.dividerOf(context)),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final today = _items.where((n) => n.today).toList();
    final earlier = _items.where((n) => !n.today).toList();
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Thông báo',
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            if (_unread > 0) ...[
              const SizedBox(width: AppSizes.s8),
              Badge(label: Text('$_unread'), backgroundColor: AppColors.accent),
            ],
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Đánh dấu tất cả đã đọc',
            icon: const Icon(Icons.done_all),
            onPressed: _unread > 0 ? _markAllRead : null,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: AppSizes.s24),
          children: [
            ..._section('HÔM NAY', today),
            ..._section('TRƯỚC ĐÓ', earlier),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.s16, AppSizes.s16, AppSizes.s16, AppSizes.s8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: AppSizes.fontCaption,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondaryOf(context),
        ),
      ),
    );
  }
}

class _NoticeTile extends StatelessWidget {
  const _NoticeTile({required this.notice, required this.onTap});

  final _Notice notice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final unread = !notice.read;
    return ListTile(
      tileColor: AppColors.surfaceOf(context),
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: unread ? AppColors.primary : AppColors.surfaceVariantOf(context),
        child: Icon(
          notice.icon,
          color: unread ? Colors.white : AppColors.textSecondaryOf(context),
        ),
      ),
      title: Text(
        notice.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: AppSizes.fontBody,
          fontWeight: unread ? FontWeight.bold : FontWeight.normal,
          color: AppColors.textPrimaryOf(context),
        ),
      ),
      subtitle: Text(notice.time),
      trailing: unread
          ? const SizedBox.square(
              dimension: 10,
              child: DecoratedBox(
                decoration: BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
              ),
            )
          : null,
    );
  }
}
