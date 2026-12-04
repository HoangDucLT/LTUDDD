import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'login_page.dart';

class _OnboardingData {
  const _OnboardingData(this.icon, this.title, this.description, this.color);

  final IconData icon;
  final String title;
  final String description;
  final Color color;
}

/// GD 13 · Màn hình Giới thiệu
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _pages = [
    _OnboardingData(
      Icons.storefront,
      'Mua sắm dễ dàng',
      'Hàng nghìn sản phẩm chính hãng, tìm nhanh bằng thanh tìm kiếm và danh mục.',
      Colors.blue,
    ),
    _OnboardingData(
      Icons.local_shipping,
      'Giao hàng thần tốc',
      'Theo dõi đơn hàng mọi lúc, nhận hàng nhanh chóng ngay tại nhà.',
      Colors.deepOrange,
    ),
    _OnboardingData(
      Icons.verified_user,
      'An tâm thanh toán',
      'Bảo hành chính hãng, đổi trả miễn phí trong 7 ngày nếu có lỗi.',
      Colors.green,
    ),
  ];

  final _controller = PageController();
  int _page = 0;

  bool get _isLast => _page == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  void _next() {
    if (_isLast) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: _finish, child: const Text('Bỏ qua')),
            ),
            Expanded(
              flex: 5,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _Illustration(key: ValueKey(_page), data: _pages[_page]),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _page = index),
                itemBuilder: (context, index) => _PageText(data: _pages[index]),
              ),
            ),
            _Dots(count: _pages.length, current: _page),
            Padding(
              padding: const EdgeInsets.all(AppSizes.s24),
              child: FilledButton(
                onPressed: _next,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                  ),
                ),
                child: Text(
                  _isLast ? 'Bắt đầu' : 'Tiếp tục',
                  style: const TextStyle(fontSize: AppSizes.fontSubtitle, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  const _Illustration({super.key, required this.data});

  final _OnboardingData data;

  static const double _size = 200;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: SizedBox.square(
        dimension: _size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [data.color.withValues(alpha: 0.6), data.color],
            ),
          ),
          child: Center(child: Icon(data.icon, size: 96, color: Colors.white)),
        ),
      ),
    );
  }
}

class _PageText extends StatelessWidget {
  const _PageText({required this.data});

  final _OnboardingData data;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.s24),
      child: Column(
        children: [
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          const SizedBox(height: AppSizes.s12),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: AppSizes.fontSubtitle,
              height: 1.4,
              color: AppColors.textSecondaryOf(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == current ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current ? AppColors.primary : AppColors.borderOf(context),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
