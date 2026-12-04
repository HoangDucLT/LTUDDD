import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'models/product.dart';
import 'services/app_nav.dart';
import 'services/cart_service.dart';
import 'utils/format.dart';
import 'utils/snackbars.dart';
import 'widgets/discount_badge.dart';
import 'widgets/expandable_text.dart';
import 'widgets/favorite_button.dart';
import 'widgets/page_dots.dart';
import 'widgets/product_image.dart';
import 'widgets/rating_row.dart';
import 'widgets/round_icon_button.dart';

/// GD 7 · Màn hình Chi tiết sản phẩm
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  void _addToCart(BuildContext context) {
    CartService.instance.add(product);
    showAppSnackBar(
      context,
      'Đã thêm "${product.name}" vào giỏ hàng',
      color: AppColors.success,
      actionLabel: 'Xem giỏ',
      onAction: () => _openCart(context),
    );
  }

  void _buyNow(BuildContext context) {
    CartService.instance.add(product);
    _openCart(context);
  }

  void _openCart(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    AppNav.tabIndex.value = AppNav.tabCart;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      body: CustomScrollView(
        slivers: [
          _DetailAppBar(product: product),
          SliverToBoxAdapter(child: _ProductInfo(product: product)),
          SliverToBoxAdapter(child: _DescriptionSection(text: product.description)),
          const SliverToBoxAdapter(child: _PolicySection()),
          const SliverToBoxAdapter(child: _ReviewSection()),
          const SliverToBoxAdapter(child: SizedBox(height: AppSizes.s24)),
        ],
      ),
      // Thanh hành động cố định ở đáy, không cuộn theo nội dung
      bottomNavigationBar: _BottomActionBar(
        onAddToCart: () => _addToCart(context),
        onBuyNow: () => _buyNow(context),
      ),
    );
  }
}

/// SliverAppBar: ảnh co lại thành thanh tiêu đề khi cuộn xuống.
class _DetailAppBar extends StatelessWidget {
  const _DetailAppBar({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: AppSizes.detailImageHeight,
      backgroundColor: AppColors.surfaceOf(context),
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leadingWidth: AppSizes.iconButton + AppSizes.s16,
      // Nút quay lại và yêu thích nổi trên ảnh, nền tròn mờ
      leading: Padding(
        padding: const EdgeInsets.only(left: AppSizes.s12),
        child: Center(
          child: RoundIconButton(// Nút quay lại, nền tròn mờ
            icon: Icons.arrow_back,
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      actions: [// Nút yêu thích nổi trên ảnh, nền tròn mờ
        Center(child: FavoriteButton(product: product)),
        const SizedBox(width: AppSizes.s12),
      ],
      flexibleSpace: _CollapsingHeader(product: product),
    );
  }
}

class _CollapsingHeader extends StatelessWidget {
  const _CollapsingHeader({required this.product});

  final Product product;

  /// 1.0 khi mở hết, 0.0 khi đã thu thành thanh tiêu đề.
  double _expandedFraction(BuildContext context) {
    final settings = context.dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    if (settings == null) return 1.0;
    final range = settings.maxExtent - settings.minExtent;
    if (range <= 0) return 1.0;
    return ((settings.currentExtent - settings.minExtent) / range).clamp(0.0, 1.0).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final collapsed = 1.0 - _expandedFraction(context);
    final titleOpacity = ((collapsed - 0.6) / 0.4).clamp(0.0, 1.0).toDouble();
    final surfaceColor = AppColors.surfaceOf(context);
    final textPrimary = AppColors.textPrimaryOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        _ImageGallery(product: product),
        // Lớp nền hiện dần khi ảnh thu lại
        IgnorePointer(
          child: ColoredBox(
            color: surfaceColor.withAlpha((collapsed * 255).round()),
          ),
        ),
        Positioned(
          left: AppSizes.iconButton + AppSizes.s24 + AppSizes.s8,
          right: AppSizes.iconButton + AppSizes.s24 + AppSizes.s8,
          bottom: 0,
          height: kToolbarHeight,
          child: IgnorePointer(
            child: Opacity(
              opacity: titleOpacity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: AppSizes.fontSubtitle,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Ảnh vuốt ngang được (cả cảm ứng, chuột, nút mũi tên và chấm tròn),
/// có dấu chấm và bộ đếm chỉ vị trí ảnh đang xem.
class _ImageGallery extends StatefulWidget {
  const _ImageGallery({required this.product});

  final Product product;

  @override
  State<_ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<_ImageGallery> {
  static const int _imageCount = 3;

  late final PageController _controller;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (index < 0 || index >= _imageCount) return;
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildPage(int index) {
    final image = ProductImage(product: widget.product, variant: index);
    return index == 0 ? Hero(tag: widget.product.heroTag, child: image) : image;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          controller: _controller,
          physics: const BouncingScrollPhysics(),
          itemCount: _imageCount,
          onPageChanged: (index) => setState(() => _current = index),
          itemBuilder: (context, index) => _buildPage(index),
        ),
        if (_current > 0)
          Positioned(
            left: AppSizes.s12,
            top: 0,
            bottom: 0,
            child: Center(
              child: RoundIconButton(
                icon: Icons.chevron_left,
                size: 32,
                onTap: () => _goToPage(_current - 1),
              ),
            ),
          ),
        if (_current < _imageCount - 1)
          Positioned(
            right: AppSizes.s12,
            top: 0,
            bottom: 0,
            child: Center(
              child: RoundIconButton(
                icon: Icons.chevron_right,
                size: 32,
                onTap: () => _goToPage(_current + 1),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: AppSizes.s8,
          child: PageDots(
            count: _imageCount,
            current: _current,
            onDotTap: _goToPage,
          ),
        ),
        Positioned(
          right: AppSizes.s12,
          bottom: AppSizes.s12,
          child: IgnorePointer(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_current + 1}/$_imageCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: AppSizes.fontCaption,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProductInfo extends StatelessWidget {
  const _ProductInfo({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    final textSecondary = AppColors.textSecondaryOf(context);

    return Container(
      color: AppColors.surfaceOf(context),
      padding: const EdgeInsets.all(AppSizes.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style: TextStyle(
              fontSize: AppSizes.fontTitle,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.s8),
          RatingRow(
            rating: product.rating,
            reviewCount: product.reviewCount,
            starSize: 16,
            fontSize: AppSizes.fontBody,
          ),
          const SizedBox(height: AppSizes.s12),
          Wrap(// Giá và nhãn giảm giá
            spacing: AppSizes.s8,
            runSpacing: AppSizes.s4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                formatVnd(product.price),
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              if (product.hasDiscount) ...[
                Text(
                  formatVnd(product.originalPrice),
                  style: TextStyle(
                    color: textSecondary,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                DiscountBadge(percent: product.discountPercent),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surfaceOf(context),
      margin: const EdgeInsets.only(top: AppSizes.s8),
      padding: const EdgeInsets.all(AppSizes.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppSizes.fontSubtitle,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          const SizedBox(height: AppSizes.s8),
          child,
        ],
      ),
    );
  }
}

/// Mô tả dài, có nút "Xem thêm" để mở rộng.
class _DescriptionSection extends StatelessWidget {
  const _DescriptionSection({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Mô tả sản phẩm',
      child: ExpandableText(
        text: text,
        trimLines: 3,
        style: TextStyle(
          fontSize: AppSizes.fontBody,
          height: 1.5,
          color: AppColors.textPrimaryOf(context),
        ),
      ),
    );
  }
}

class _Policy {
  const _Policy(this.icon, this.text);

  final IconData icon;
  final String text;
}

class _PolicySection extends StatelessWidget {
  const _PolicySection();

  static const _policies = [
    _Policy(Icons.local_shipping_outlined, 'Giao hàng nhanh trong 2 giờ nội thành'),
    _Policy(Icons.verified_user_outlined, 'Bảo hành chính hãng 12 tháng'),
    _Policy(Icons.autorenew, 'Đổi trả miễn phí trong 7 ngày'),
  ];

  @override
  Widget build(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    return _SectionCard(
      title: 'Chính sách',
      child: Column(
        children: [
          for (final policy in _policies)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.s8),
              child: Row(
                children: [
                  Icon(policy.icon, color: AppColors.primary),
                  const SizedBox(width: AppSizes.s12),
                  Expanded(
                    child: Text(
                      policy.text,
                      style: TextStyle(color: textPrimary),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Review {
  const _Review(this.name, this.stars, this.comment);

  final String name;
  final int stars;
  final String comment;
}

class _ReviewSection extends StatelessWidget {
  const _ReviewSection();

  static const _reviews = [
    _Review('Minh Anh', 5, 'Sản phẩm đúng như mô tả, đóng gói cẩn thận, giao hàng nhanh. Rất hài lòng!'),
    _Review('Quốc Bảo', 4, 'Chất lượng tốt so với tầm giá, dùng ổn định mấy tuần nay chưa thấy vấn đề gì.'),
    _Review('Thu Hà', 5, 'Shop tư vấn nhiệt tình, mua lần hai vẫn ưng ý. Sẽ ủng hộ tiếp.'),
  ];

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Đánh giá từ khách hàng',
      child: Column(
        children: [
          for (final review in _reviews)
            _ReviewTile(name: review.name, stars: review.stars, comment: review.comment),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.name, required this.stars, required this.comment});

  final String name;
  final int stars;
  final String comment;

  @override
  Widget build(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.s8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.softBlueBgOf(context),
            child: Text(name[0], style: const TextStyle(color: AppColors.primary)),
          ),
          const SizedBox(width: AppSizes.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontWeight: FontWeight.bold, color: textPrimary),
                ),
                RatingRow(rating: stars.toDouble(), reviewCount: 0, starSize: 14),
                const SizedBox(height: AppSizes.s4),
                Text(
                  comment,
                  style: TextStyle(height: 1.4, color: textPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Thanh hành động cố định đáy, có SafeArea để không bị thanh cử chỉ che.
class _BottomActionBar extends StatelessWidget {
  const _BottomActionBar({required this.onAddToCart, required this.onBuyNow});

  final VoidCallback onAddToCart;
  final VoidCallback onBuyNow;

  RoundedRectangleBorder get _shape => RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      );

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
              Expanded(// Nút thêm vào giỏ hàng, chiếm 5/9 chiều ngang
                flex: 5,
                child: OutlinedButton.icon(
                  onPressed: onAddToCart,
                  icon: const Icon(Icons.add_shopping_cart, size: 18),
                  label: const Text('Thêm vào giỏ'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: _shape,
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.s12),
              Expanded(// Nút mua ngay, chiếm 4/9 chiều ngang
                flex: 4,
                child: FilledButton(
                  onPressed: onBuyNow,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: AppColors.accent,
                    shape: _shape,
                  ),
                  child: const Text(
                    'Mua ngay',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
