import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';
import '../models/product.dart';

class CartItem {
  CartItem({required this.product, this.quantity = 1});

  final Product product;
  int quantity;

  int get lineTotal => product.price * quantity;
}

/// Giỏ hàng dùng chung toàn ứng dụng. Mọi màn hình lắng nghe qua ChangeNotifier.
class CartService extends ChangeNotifier {
  CartService._();
  static final CartService instance = CartService._();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;

  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);
  int get subtotal => _items.fold(0, (sum, item) => sum + item.lineTotal);

  /// Đơn từ 500.000 ₫ thì miễn phí vận chuyển.
  int get shippingFee {
    if (_items.isEmpty || subtotal >= AppConfig.freeShippingThreshold) return 0;
    return AppConfig.shippingFee;
  }

  int get total => subtotal + shippingFee;

  /// Số tiền còn thiếu để được miễn phí vận chuyển (0 nếu đã đủ).
  int get amountToFreeShipping {
    final remaining = AppConfig.freeShippingThreshold - subtotal;
    return remaining > 0 ? remaining : 0;
  }

  int indexOf(Product product) => _items.indexWhere((i) => i.product.id == product.id);

  void add(Product product, {int quantity = 1}) {
    final index = indexOf(product);
    if (index >= 0) {
      final next = _items[index].quantity + quantity;
      _items[index].quantity = next > AppConfig.maxQuantity ? AppConfig.maxQuantity : next;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  /// Số lượng <= 0 thì xóa sản phẩm khỏi giỏ.
  void setQuantity(Product product, int quantity) {
    final index = indexOf(product);
    if (index < 0) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].quantity = quantity > AppConfig.maxQuantity ? AppConfig.maxQuantity : quantity;
    }
    notifyListeners();
  }

  CartItem? remove(Product product) {
    final index = indexOf(product);
    if (index < 0) return null;
    final removed = _items.removeAt(index);
    notifyListeners();
    return removed;
  }

  /// Khôi phục một dòng đã xóa về đúng vị trí cũ (dùng cho Hoàn tác).
  void insert(CartItem item, int index) {
    final safeIndex = index.clamp(0, _items.length).toInt();
    _items.insert(safeIndex, item);
    notifyListeners();
  }
}
