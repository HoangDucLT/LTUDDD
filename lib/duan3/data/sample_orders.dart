import '../models/order.dart';
import 'sample_products.dart';

/// Đơn hàng giả lập. Tab "Đã giao" cố ý để trống để thấy màn hình rỗng.
class SampleOrders {
  SampleOrders._();

  static final List<OrderInfo> all = _build();

  static List<OrderInfo> byStatus(OrderStatus status) =>
      all.where((o) => o.status == status).toList();

  static String _code(int number) => '#DH-2026-${number.toString().padLeft(4, '0')}';

  static List<OrderInfo> _build() {
    final products = SampleData.products;
    final orders = <OrderInfo>[];
    for (var i = 0; i < 8; i++) {
      orders.add(OrderInfo(
        code: _code(148 - i),
        status: OrderStatus.pending,
        statusLabel: i.isEven ? 'Chờ xác nhận' : 'Chờ lấy hàng',
        product: products[i % products.length],
        quantity: 1 + i % 2,
      ));
    }
    for (var i = 0; i < 3; i++) {
      orders.add(OrderInfo(
        code: _code(130 - i),
        status: OrderStatus.shipping,
        statusLabel: 'Đang giao',
        product: products[(i + 4) % products.length],
      ));
    }
    return orders;
  }
}
