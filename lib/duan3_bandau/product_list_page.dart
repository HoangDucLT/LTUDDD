import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'data/sample_products.dart';
import 'models/product.dart';
import 'product_detail_page.dart';
import 'services/app_nav.dart';
import 'services/cart_service.dart';
import 'utils/format.dart';
import 'utils/snackbars.dart';
import 'widgets/cart_badge_icon.dart';
import 'widgets/empty_state_view.dart';
import 'widgets/product_card.dart';

/// GD 6 · Màn hình Danh sách sản phẩm
class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  String _query = '';
  String _selectedCategory = SampleData.allCategory;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  /// Lọc theo danh mục VÀ theo tên cùng lúc (không phân biệt hoa thường, dấu).
  List<Product> get _filteredProducts {
    final keyword = removeDiacritics(_query.trim());
    return SampleData.products.where((p) {
      final matchCategory =
          _selectedCategory == SampleData.allCategory || p.category == _selectedCategory;
      final matchName = keyword.isEmpty || removeDiacritics(p.name).contains(keyword);
      return matchCategory && matchName;
    }).toList();
  }

  void _openDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
    );
  }

  void _addToCart(Product product) {
    CartService.instance.add(product);
    showAppSnackBar(
      context,
      'Đã thêm vào giỏ hàng',
      color: AppColors.success,
      actionLabel: 'Xem giỏ',
      onAction: () => AppNav.tabIndex.value = AppNav.tabCart,
    );
  }

  void _resetFilters() {
    setState(() {
      _query = '';
      _selectedCategory = SampleData.allCategory;
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          _SearchField(
            controller: _searchController,
            focusNode: _searchFocus,
            onChanged: (value) => setState(() => _query = value),
            onClear: () => setState(() {
              _query = '';
              _searchController.clear();
            }),
            showClear: _query.isNotEmpty,
          ),
          _CategoryChips(
            selected: _selectedCategory,
            onSelected: (c) => setState(() => _selectedCategory = c),
          ),
          Expanded(
            child: products.isEmpty
                ? EmptyStateView(// Xóa bộ lọc khi không tìm thấy sản phẩm
                    icon: Icons.search_off,
                    title: 'Không tìm thấy sản phẩm',
                    description: 'Thử đổi từ khóa hoặc chọn danh mục khác nhé.',
                    actionLabel: 'Xóa bộ lọc',
                    onAction: _resetFilters,
                  )
                : _ProductGrid(
                    products: products,
                    onTap: _openDetail,
                    onAddToCart: _addToCart,
                  ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final textPrimary = AppColors.textPrimaryOf(context);
    return AppBar(
      title: Text(
        'Cửa hàng',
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
      actions: [
        IconButton(// Nút tìm kiếm, focus vào ô tìm kiếm
          tooltip: 'Tìm kiếm',
          icon: Icon(Icons.search, color: textPrimary),
          onPressed: () => _searchFocus.requestFocus(),
        ),
        IconButton(
          tooltip: 'Giỏ hàng',
          icon: const CartBadgeIcon(),
          color: textPrimary,
          onPressed: () => AppNav.tabIndex.value = AppNav.tabCart,
        ),
        const SizedBox(width: AppSizes.s4),
      ],
    );
  }
}

/// Ô tìm kiếm bo tròn.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClear,
    required this.showClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final bool showClear;

  OutlineInputBorder _border(Color color, {double width = 1}) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    final borderColor = AppColors.borderOf(context);
    final textPrimary = AppColors.textPrimaryOf(context);
    final textSecondary = AppColors.textSecondaryOf(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSizes.s16, AppSizes.s12, AppSizes.s16, AppSizes.s8),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: TextStyle(color: textPrimary),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.surfaceOf(context),
          hintText: 'Tìm kiếm sản phẩm...',
          hintStyle: TextStyle(color: textSecondary),
          prefixIcon: Icon(Icons.search, color: textSecondary),
          suffixIcon: showClear
              ? IconButton(
                  icon: Icon(Icons.close, color: textSecondary),
                  onPressed: onClear,
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: AppSizes.s16),
          border: _border(borderColor),
          enabledBorder: _border(borderColor),
          focusedBorder: _border(AppColors.primary, width: 2),
        ),
      ),
    );
  }
}

/// Hàng chip danh mục cuộn ngang, chip đang chọn đổi màu nền.
class _CategoryChips extends StatelessWidget {
  const _CategoryChips({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final categories = SampleData.categories;
    final surfaceColor = AppColors.surfaceOf(context);
    final borderColor = AppColors.borderOf(context);
    final textPrimary = AppColors.textPrimaryOf(context);

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16, vertical: AppSizes.s4),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSizes.s8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selected;
          return ChoiceChip(
            label: Text(category),
            selected: isSelected,
            showCheckmark: false,
            selectedColor: AppColors.primary,
            backgroundColor: surfaceColor,
            side: BorderSide(color: isSelected ? AppColors.primary : borderColor),
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : textPrimary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
            onSelected: (_) => onSelected(category),
          );
        },
      ),
    );
  }
}

/// Lưới 2 cột. Dùng chiều cao cố định (mainAxisExtent) thay vì tỉ lệ,
/// nên xoay ngang màn hình thẻ không bị kéo giãn và không tràn.
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.products,
    required this.onTap,
    required this.onAddToCart,
  });

  final List<Product> products;
  final ValueChanged<Product> onTap;
  final ValueChanged<Product> onAddToCart;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(AppSizes.fontBody) / AppSizes.fontBody;
    final cardHeight = AppSizes.productCardHeight * textScale.clamp(1.0, 1.5);

    return GridView.builder(
      padding: const EdgeInsets.all(AppSizes.s16),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSizes.s12,
        crossAxisSpacing: AppSizes.s12,
        mainAxisExtent: cardHeight,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onTap: () => onTap(product),
          onAddToCart: () => onAddToCart(product),
        );
      },
    );
  }
}
