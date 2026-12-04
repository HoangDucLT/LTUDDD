import 'package:flutter/material.dart';
import 'chat_page.dart';
import 'constants/app_constants.dart';
import 'dashboard_page.dart';
import 'empty_state_demo_page.dart';
import 'favorites_page.dart';
import 'notifications_page.dart';
import 'orders_page.dart';
import 'profile_page.dart';
import 'settings_page.dart';
import 'user_database.dart';
import 'utils/logout_dialog.dart';
import 'utils/snackbars.dart';
import 'weather_page.dart';
import 'widgets/circle_icon.dart';
import 'widgets/status_chip.dart';

class _MenuEntry {
  const _MenuEntry(this.icon, this.title, this.onTap);

  final IconData icon;
  final String title;
  final VoidCallback onTap;
}

/// GD 10 · Màn hình Tài khoản (kiêm cổng vào các màn hình còn lại)
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void _comingSoon(BuildContext context) {
    showAppSnackBar(context, 'Chức năng này sẽ được bổ sung sau');
  }

  List<_MenuEntry> _mainEntries(BuildContext context) => [
        _MenuEntry(Icons.receipt_long_outlined, 'Đơn hàng của tôi',
            () => _open(context, const OrdersPage())),
        _MenuEntry(Icons.location_on_outlined, 'Địa chỉ giao hàng', () => _comingSoon(context)),
        _MenuEntry(Icons.credit_card, 'Phương thức thanh toán', () => _comingSoon(context)),
        _MenuEntry(Icons.favorite_border, 'Sản phẩm yêu thích',
            () => _open(context, const FavoritesPage())),
      ];

  List<_MenuEntry> _utilityEntries(BuildContext context) => [
        if (UserDatabase.isAdmin)
          _MenuEntry(Icons.dashboard_outlined, 'Bảng điều khiển (Admin)',
              () => _open(context, const DashboardPage())),
        _MenuEntry(Icons.notifications_none, 'Thông báo',
            () => _open(context, const NotificationsPage())),
        _MenuEntry(Icons.support_agent, 'Chat hỗ trợ', () => _open(context, const ChatPage())),
        _MenuEntry(Icons.badge_outlined, 'Hồ sơ cá nhân',
            () => _open(context, const ProfilePage())),
        _MenuEntry(Icons.wb_sunny_outlined, 'Thời tiết', () => _open(context, const WeatherPage())),
        _MenuEntry(Icons.inbox_outlined, 'Trạng thái rỗng (demo)',
            () => _open(context, const EmptyStateDemoPage())),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Tài khoản',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: 'Cài đặt',
            icon: Icon(Icons.settings_outlined, color: AppColors.textPrimaryOf(context)),
            onPressed: () => _open(context, const SettingsPage()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSizes.s24),
        children: [
          _AccountHeader(onAvatarTap: () => _showAvatarSheet(context)),
          const _UserInfo(),
          const SizedBox(height: AppSizes.s16),
          _MenuCard(entries: _mainEntries(context)),
          const _SectionTitle('TIỆN ÍCH'),
          _MenuCard(entries: _utilityEntries(context)),
          const SizedBox(height: AppSizes.s24),
          const _LogoutButton(),
        ],
      ),
    );
  }

  void _showAvatarSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceOf(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSizes.radiusMedium + AppSizes.s4)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSizes.s8),
            ListTile(
              leading: const CircleIcon(Icons.photo_camera_outlined),
              title: const Text('Chụp ảnh'),
              onTap: () {
                Navigator.pop(sheetContext);
                showAppSnackBar(context, 'Chức năng chụp ảnh sẽ được bổ sung sau');
              },
            ),
            ListTile(
              leading: const CircleIcon(Icons.photo_library_outlined),
              title: const Text('Chọn từ thư viện'),
              onTap: () {
                Navigator.pop(sheetContext);
                showAppSnackBar(context, 'Chức năng chọn ảnh sẽ được bổ sung sau');
              },
            ),
            const SizedBox(height: AppSizes.s8),
          ],
        ),
      ),
    );
  }
}

/// Khối gradient + ảnh đại diện đè lên ranh giới.
/// Stack cao đủ chứa cả ảnh nên không bị cắt, chạm vào ảnh vẫn nhận được.
class _AccountHeader extends StatelessWidget {
  const _AccountHeader({required this.onAvatarTap});

  final VoidCallback onAvatarTap;

  static const double _gradientHeight = 140;
  static const double _avatarRadius = 44;
  static const double _avatarBorder = 4;
  static const double _outerRadius = _avatarRadius + _avatarBorder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _gradientHeight + _outerRadius,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: _gradientHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue.shade900, Colors.blue.shade500],
                ),
              ),
            ),
          ),
          Positioned(
            top: _gradientHeight - _outerRadius,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: onAvatarTap,
                child: CircleAvatar(
                  radius: _outerRadius,
                  backgroundColor: AppColors.backgroundOf(context),
                  child: CircleAvatar(
                    radius: _avatarRadius,
                    backgroundColor: AppColors.softBlueBgOf(context),
                    child: const Icon(Icons.person, size: _avatarRadius, color: AppColors.primary),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserInfo extends StatelessWidget {
  const _UserInfo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
      child: Column(
        children: [
          const SizedBox(height: AppSizes.s8),
          Text(
            UserDatabase.currentUserName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppSizes.fontTitle,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          Text(
            UserDatabase.currentUserEmail ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: AppColors.textSecondaryOf(context)),
          ),
          if (UserDatabase.isAdmin) ...[
            const SizedBox(height: AppSizes.s8),
            const StatusChip(label: 'Quản trị viên', color: AppColors.primary),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.s16, AppSizes.s24, AppSizes.s16, AppSizes.s8),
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

/// Nhóm menu: icon tròn bên trái, mũi tên bên phải, Divider giữa các mục (không có ở mục cuối).
class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.entries});

  final List<_MenuEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < entries.length; i++) ...[
          ListTile(
            tileColor: AppColors.surfaceOf(context),
            leading: CircleIcon(entries[i].icon),
            title: Text(
              entries[i].title,
              style: TextStyle(color: AppColors.textPrimaryOf(context)),
            ),
            trailing: Icon(Icons.chevron_right, color: AppColors.textSecondaryOf(context)),
            onTap: entries[i].onTap,
          ),
          if (i < entries.length - 1)
            Divider(height: 1, indent: 72, color: AppColors.dividerOf(context)),
        ],
      ],
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
      child: OutlinedButton(
        onPressed: () => confirmLogout(context),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: AppColors.danger),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
          ),
        ),
        child: const Text(
          'Đăng xuất',
          style: TextStyle(
            color: AppColors.danger,
            fontSize: AppSizes.fontSubtitle,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
