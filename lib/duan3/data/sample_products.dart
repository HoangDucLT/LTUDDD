import 'package:flutter/material.dart';
import '../models/product.dart';

const String _commonDesc =
    ' Sản phẩm chính hãng, nguyên seal, đầy đủ phụ kiện trong hộp. Thiết kế tinh tế, '
    'chất lượng hoàn thiện cao, mang lại trải nghiệm sử dụng ổn định và bền bỉ theo thời gian. '
    'Được bảo hành chính hãng, hỗ trợ đổi trả trong 7 ngày nếu có lỗi từ nhà sản xuất. '
    'Giao hàng nhanh toàn quốc, được kiểm tra hàng trước khi thanh toán.';

class SampleData {
  SampleData._();

  static const String allCategory = 'Tất cả';

  static const List<String> categories = [
    allCategory,
    'Điện thoại',
    'Laptop',
    'Phụ kiện',
    'Thời trang',
    'Gia dụng',
  ];

  static final List<Product> _baseProducts = [
    const Product(
      id: 1,
      name: 'iPhone 15 Pro Max 256GB Titan Tự Nhiên',
      category: 'Điện thoại',
      price: 29990000,
      originalPrice: 34990000,
      rating: 4.9,
      reviewCount: 1280,
      description: 'Khung titan siêu nhẹ, chip A17 Pro mạnh mẽ, camera tele 5x cho ảnh chụp xa sắc nét.$_commonDesc',
      color: Colors.blueGrey,
      icon: Icons.smartphone,
    ),
    const Product(
      id: 2,
      name: 'Samsung Galaxy S24 Ultra 12GB/256GB Bản Quốc Tế Chính Hãng',
      category: 'Điện thoại',
      price: 26490000,
      originalPrice: 33990000,
      rating: 4.8,
      reviewCount: 940,
      description: 'Màn hình Dynamic AMOLED 6.8 inch, bút S Pen tiện lợi, camera 200MP và nhiều tính năng AI.$_commonDesc',
      color: Colors.indigo,
      icon: Icons.phone_android,
    ),
    const Product(
      id: 3,
      name: 'Xiaomi Redmi Note 13 Pro 8GB/256GB',
      category: 'Điện thoại',
      price: 6990000,
      originalPrice: 7990000,
      rating: 4.6,
      reviewCount: 2100,
      description: 'Camera 200MP, sạc nhanh 67W, màn hình AMOLED 120Hz mượt mà trong tầm giá.$_commonDesc',
      color: Colors.deepOrange,
      icon: Icons.stay_current_portrait,
    ),
    const Product(
      id: 4,
      name: 'MacBook Air M3 13 inch 16GB/512GB',
      category: 'Laptop',
      price: 31990000,
      originalPrice: 36990000,
      rating: 4.9,
      reviewCount: 560,
      description: 'Chip M3 hiệu năng cao, thiết kế mỏng nhẹ không quạt, thời lượng pin lên đến 18 giờ.$_commonDesc',
      color: Colors.teal,
      icon: Icons.laptop_mac,
    ),
    const Product(
      id: 5,
      name: 'Laptop Gaming ASUS TUF F15 RTX 4050 16GB 512GB',
      category: 'Laptop',
      price: 23990000,
      originalPrice: 27990000,
      rating: 4.7,
      reviewCount: 410,
      description: 'Card đồ họa RTX 4050, màn hình 144Hz, khung máy bền chuẩn quân đội, tản nhiệt hiệu quả.$_commonDesc',
      color: Colors.red,
      icon: Icons.laptop,
    ),
    const Product(
      id: 6,
      name: 'Tai nghe Bluetooth chống ồn Sony WH-1000XM5',
      category: 'Phụ kiện',
      price: 6490000,
      originalPrice: 8490000,
      rating: 4.8,
      reviewCount: 870,
      description: 'Chống ồn chủ động hàng đầu, âm thanh Hi-Res, pin 30 giờ và đàm thoại rảnh tay rõ ràng.$_commonDesc',
      color: Colors.purple,
      icon: Icons.headphones,
    ),
    const Product(
      id: 7,
      name: 'Đồng hồ thông minh Apple Watch SE 2 GPS 40mm',
      category: 'Phụ kiện',
      price: 5990000,
      originalPrice: 6990000,
      rating: 4.7,
      reviewCount: 650,
      description: 'Theo dõi sức khỏe, phát hiện té ngã, chống nước, đồng bộ liền mạch với iPhone.$_commonDesc',
      color: Colors.pink,
      icon: Icons.watch,
    ),
    const Product(
      id: 8,
      name: 'Sạc dự phòng Anker 20.000mAh 22.5W',
      category: 'Phụ kiện',
      price: 590000,
      originalPrice: 790000,
      rating: 4.5,
      reviewCount: 3400,
      description: 'Dung lượng lớn 20.000mAh, sạc nhanh 22.5W, hai cổng ra tiện lợi cho cả chuyến đi dài.$_commonDesc',
      color: Colors.green,
      icon: Icons.battery_charging_full,
    ),
    const Product(
      id: 9,
      name: 'Áo khoác gió nam chống nước cao cấp',
      category: 'Thời trang',
      price: 389000,
      originalPrice: 559000,
      rating: 4.4,
      reviewCount: 760,
      description: 'Vải gió chống nước nhẹ, có mũ trùm, nhiều túi tiện dụng, phù hợp đi làm và du lịch.$_commonDesc',
      color: Colors.brown,
      icon: Icons.checkroom,
    ),
    const Product(
      id: 10,
      name: 'Giày chạy bộ nam nữ siêu nhẹ êm chân',
      category: 'Thời trang',
      price: 799000,
      originalPrice: 799000,
      rating: 4.3,
      reviewCount: 320,
      description: 'Đế đệm êm, thân giày thoáng khí, trọng lượng nhẹ giúp bạn chạy bộ thoải mái cả ngày.$_commonDesc',
      color: Colors.cyan,
      icon: Icons.directions_run,
    ),
    const Product(
      id: 11,
      name: 'Nồi chiên không dầu Philips 6.5L',
      category: 'Gia dụng',
      price: 2290000,
      originalPrice: 3190000,
      rating: 4.8,
      reviewCount: 1900,
      description: 'Công nghệ Rapid Air giảm đến 90% dầu mỡ, dung tích 6.5L phù hợp gia đình 4 người.$_commonDesc',
      color: Colors.orange,
      icon: Icons.kitchen,
    ),
    const Product(
      id: 12,
      name: 'Máy xay sinh tố đa năng 1.5L công suất 1000W',
      category: 'Gia dụng',
      price: 690000,
      originalPrice: 990000,
      rating: 4.6,
      reviewCount: 1250,
      description: 'Động cơ mạnh mẽ, lưỡi dao thép không gỉ, cối thủy tinh 1.5L xay đá và rau củ dễ dàng.$_commonDesc',
      color: Colors.lightGreen,
      icon: Icons.local_cafe,
    ),
  ];

  /// Ảnh theo id sản phẩm: đường dẫn asset (assets/images/...) hoặc link https://...
  static const Map<int, List<String>> _images = {
    1: ['assets/images/p1_1.jpg', 'assets/images/p1_2.jpg', 'assets/images/p1_3.jpg'],
    2: ['assets/images/p2_1.jpg', 'assets/images/p2_2.jpg', 'assets/images/p2_3.jpg'],
    3: ['assets/images/p3_1.jpg', 'assets/images/p3_2.jpg', 'assets/images/p3_3.jpg'],
    4: ['assets/images/p4_1.jpg', 'assets/images/p4_2.jpg', 'assets/images/p4_3.jpg'],
    5: ['assets/images/p5_1.jpg', 'assets/images/p5_2.jpg', 'assets/images/p5_3.jpg'],
    6: ['assets/images/p6_1.jpg', 'assets/images/p6_2.jpg', 'assets/images/p6_3.jpg'],
    7: ['assets/images/p7_1.jpg', 'assets/images/p7_2.jpg', 'assets/images/p7_3.jpg'],
    8: ['assets/images/p8_1.jpg', 'assets/images/p8_2.jpg', 'assets/images/p8_3.jpg'],
    9: ['assets/images/p9_1.jpg', 'assets/images/p9_2.jpg', 'assets/images/p9_3.jpg'],
    10: ['assets/images/p10_1.jpg', 'assets/images/p10_2.jpg', 'assets/images/p10_3.jpg'],
    11: ['assets/images/p11_1.jpg', 'assets/images/p11_2.jpg', 'assets/images/p11_3.jpg'],
    12: ['assets/images/p12_1.jpg', 'assets/images/p12_2.jpg', 'assets/images/p12_3.jpg'],
  };

  /// Sản phẩm nào chưa khai báo ảnh thì dùng ảnh mẫu từ mạng (dự phòng).
  static List<String> _imagesFor(int id) =>
      _images[id] ??
      List.generate(3, (i) => 'https://picsum.photos/seed/shop$id-$i/600/600');

  /// Danh sách sản phẩm dùng trong ứng dụng (đã gắn ảnh).
  static final List<Product> products =
      _baseProducts.map((p) => p.withImages(_imagesFor(p.id))).toList();
}