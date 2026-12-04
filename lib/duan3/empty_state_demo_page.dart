import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'services/app_nav.dart';
import 'utils/snackbars.dart';
import 'widgets/empty_state_widget.dart';

class _EmptyCase {
  const _EmptyCase(this.tab, this.icon, this.title, this.description, this.buttonText);

  final String tab;
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;
}

/// GD 14 · Demo: một widget, ba trạng thái, chỉ đổi tham số.
class EmptyStateDemoPage extends StatefulWidget {
  const EmptyStateDemoPage({super.key});

  @override
  State<EmptyStateDemoPage> createState() => _EmptyStateDemoPageState();
}

class _EmptyStateDemoPageState extends State<EmptyStateDemoPage> {
  static const _cases = [
    _EmptyCase('Giỏ hàng', Icons.shopping_cart_outlined, 'Giỏ hàng của bạn đang trống',
        'Hãy thêm vài sản phẩm bạn thích vào giỏ để bắt đầu mua sắm.', 'Mua sắm ngay'),
    _EmptyCase('Đơn hàng', Icons.receipt_long_outlined, 'Bạn chưa có đơn hàng nào',
        'Khi đặt hàng, đơn của bạn sẽ hiện ở đây để dễ theo dõi.', 'Mua sắm ngay'),
    _EmptyCase('Tìm kiếm', Icons.search_off, 'Không tìm thấy kết quả',
        'Thử đổi từ khóa hoặc bỏ bớt bộ lọc để xem thêm sản phẩm.', 'Xóa bộ lọc'),
  ];

  int _index = 0;

  void _onAction() {
    if (_index == 2) {
      showAppSnackBar(context, 'Đã xóa bộ lọc');
    } else {
      AppNav.openShop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _cases[_index];
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Trạng thái rỗng',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.s16),
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: [
                for (var i = 0; i < _cases.length; i++)
                  ButtonSegment(value: i, label: Text(_cases[i].tab)),
              ],
              selected: {_index},
              onSelectionChanged: (value) => setState(() => _index = value.first),
            ),
          ),
          Expanded(
            child: EmptyStateWidget(
              icon: current.icon,
              title: current.title,
              description: current.description,
              buttonText: current.buttonText,
              onPressed: _onAction,
            ),
          ),
        ],
      ),
    );
  }
}
