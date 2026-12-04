import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'constants/app_constants.dart';
import 'product_list_page.dart';
import 'services/app_nav.dart';
import 'settings_page.dart';
import 'widgets/cart_badge_icon.dart';

/// Khung chính sau khi đăng nhập: thanh điều hướng dưới với 3 mục
/// (Sản phẩm · Giỏ hàng · Cài đặt). IndexedStack giữ nguyên trạng thái từng tab.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  void initState() {
    super.initState();
    AppNav.tabIndex.value = AppNav.tabShop;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppNav.tabIndex,
      builder: (context, index, _) {
        return Scaffold(
          backgroundColor: AppColors.backgroundOf(context),
          body: IndexedStack(
            index: index,
            children: const [
              ProductListPage(),
              CartPage(),
              SettingsPage(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            onTap: (i) => AppNav.tabIndex.value = i,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.surfaceOf(context),
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textSecondaryOf(context),
            items: const [
              BottomNavigationBarItem(// Nút chuyển tab Sản phẩm
                icon: Icon(Icons.storefront_outlined),
                activeIcon: Icon(Icons.storefront),
                label: 'Sản phẩm',
              ),
              BottomNavigationBarItem(// Nút chuyển tab Giỏ hàng
                icon: CartBadgeIcon(),
                activeIcon: CartBadgeIcon(icon: Icons.shopping_cart),
                label: 'Giỏ hàng',
              ),
              BottomNavigationBarItem(// Nút chuyển tab Cài đặt
                icon: Icon(Icons.settings_outlined),
                activeIcon: Icon(Icons.settings),
                label: 'Cài đặt',
              ),
            ],
          ),
        );
      },
    );
  }
}
