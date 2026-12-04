import 'package:flutter/material.dart';
import 'account_page.dart';
import 'cart_page.dart';
import 'constants/app_constants.dart';
import 'product_list_page.dart';
import 'services/app_nav.dart';
import 'widgets/cart_badge_icon.dart';

/// Khung chính sau khi đăng nhập: NavigationBar 3 mục
/// (Sản phẩm · Giỏ hàng · Tài khoản). IndexedStack giữ nguyên trạng thái từng tab.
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
              AccountPage(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: index,
            onDestinationSelected: (i) => AppNav.tabIndex.value = i,
            backgroundColor: AppColors.surfaceOf(context),
            surfaceTintColor: Colors.transparent,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.storefront_outlined),
                selectedIcon: Icon(Icons.storefront),
                label: 'Sản phẩm',
              ),
              NavigationDestination(
                icon: CartBadgeIcon(),
                selectedIcon: CartBadgeIcon(icon: Icons.shopping_cart),
                label: 'Giỏ hàng',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Tài khoản',
              ),
            ],
          ),
        );
      },
    );
  }
}
