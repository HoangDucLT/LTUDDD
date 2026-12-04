# ShopEasy – Ứng dụng thương mại điện tử (Flutter)

Bài thực hành **Lập trình ứng dụng cho thiết bị di động** – dựng lại 16 giao diện (GD 1 – GD 16) theo tài liệu thực hành. Mã nguồn nằm trong thư mục `lib/duan3`.

## Chạy thử

```bash
flutter pub get
flutter run -t lib/duan3/main.dart
```

> Cần có thư mục `assets/images/` (đã khai báo trong `pubspec.yaml`) và gói `smooth_page_indicator` (dùng cho `duan2`).

## Tài khoản thử (không cần đăng ký)

| Email | Mật khẩu | Quyền |
| --- | --- | --- |
| `admin@gmail.com` | `12345678` | Admin |

- Trang đăng nhập điền sẵn tài khoản này, chỉ cần bấm **Đăng nhập**.
- Admin có thêm mục **Bảng điều khiển (Admin)** trong tab Tài khoản.
- Dữ liệu người dùng lưu trong bộ nhớ (`user_database.dart`), tắt app là mất tài khoản đã đăng ký mới. Tài khoản admin luôn có sẵn.

## Luồng màn hình

```
Onboarding (GD 13) → Đăng nhập (GD 1) → MainShell
                       ├─ Đăng ký (GD 2) / Quên mật khẩu
                       └─ NavigationBar 3 tab
                            ├─ Sản phẩm (GD 6) → Chi tiết (GD 7)
                            ├─ Giỏ hàng (GD 8)
                            └─ Tài khoản (GD 10)
                                 ├─ Đơn hàng của tôi (GD 16) → Chi tiết đơn (Hero)
                                 ├─ Sản phẩm yêu thích
                                 ├─ Thông báo (GD 9)
                                 ├─ Chat hỗ trợ (GD 12)
                                 ├─ Hồ sơ cá nhân (GD 3)
                                 ├─ Thời tiết (GD 15)
                                 ├─ Trạng thái rỗng – demo (GD 14)
                                 ├─ Bảng điều khiển – chỉ admin (GD 11)
                                 └─ Cài đặt (GD 4, icon bánh răng)
```

## Đối chiếu với yêu cầu

| GD | Nội dung | File chính |
| --- | --- | --- |
| 1 | Đăng nhập | `login_page.dart` |
| 2 | Đăng ký (validator, checkbox điều khoản) | `register_page.dart` |
| 3 | Thẻ hồ sơ cá nhân | `widgets/profile_card.dart`, `profile_page.dart` |
| 4 | Cài đặt | `settings_page.dart` |
| 5 | Thẻ sản phẩm | `widgets/product_card.dart` |
| 6 | Danh sách sản phẩm | `product_list_page.dart` |
| 7 | Chi tiết sản phẩm | `product_detail_page.dart` |
| 8 | Giỏ hàng | `cart_page.dart` |
| 9 | Thông báo | `notifications_page.dart` |
| 10 | Tài khoản | `account_page.dart` |
| 11 | Dashboard | `dashboard_page.dart` |
| 12 | Chat | `chat_page.dart` |
| 13 | Onboarding | `onboarding_page.dart` |
| 14 | Trạng thái rỗng | `widgets/empty_state_widget.dart`, `empty_state_demo_page.dart` |
| 15 | Thẻ thời tiết | `widgets/weather_card.dart`, `weather_page.dart` |
| 16 | Đơn hàng có tab | `orders_page.dart`, `order_detail_page.dart` |

## Cấu trúc thư mục

```
lib/duan3/
├─ main.dart, main_shell.dart
├─ *_page.dart              # các màn hình
├─ constants/app_constants.dart   # AppColors, AppSizes, AppConfig
├─ models/                  # product.dart, order.dart
├─ data/                    # sample_products.dart, sample_orders.dart
├─ services/                # app_nav, app_settings, cart_service, favorites_service
├─ utils/                   # format.dart, snackbars.dart, logout_dialog.dart
├─ widgets/                 # widget dùng lại (product_card, status_chip, circle_icon, ...)
└─ user_database.dart       # tài khoản giả lập (có admin)
```

## Ghi chú kỹ thuật

- **Hằng số dùng chung:** màu và kích thước lấy từ `AppColors`, `AppSizes`, không viết cứng trong giao diện.
- **Chế độ tối:** bật trong Cài đặt, áp dụng toàn app qua `AppSettings.isDarkMode`.
- **Điều hướng tab:** `AppNav.tabIndex` cho phép mọi màn hình chuyển tab. `AppNav.openShop(context)` quay về tab Sản phẩm.
- **GD 16:** mỗi tab dùng `AutomaticKeepAliveClientMixin` để giữ vị trí cuộn. Tab "Đã giao" cố ý để trống để thấy `EmptyStateWidget`.
- **GD 11:** lưới thống kê tự đổi 2 cột ↔ 4 cột khi màn hình rộng hơn 600dp bằng `SliverLayoutBuilder`.
- **GD 3 và GD 10:** ảnh đại diện đè ranh giới bằng `Stack` có chiều cao đủ chứa ảnh, nên không bị cắt và vẫn bấm được.
- **Đăng xuất:** dùng chung `confirmLogout()` ở `utils/logout_dialog.dart`, chọn Hủy thì không làm gì.

## Việc còn lại

- GD 5: giá gốc nên nằm cùng hàng, bên phải giá bán.
- GD 7: đổi nhãn đánh giá thành `4.8 • 1.2k đánh giá`.
- Thay các số đo viết cứng trong `login_page.dart`, `register_page.dart` bằng `AppSizes`.
- Địa chỉ giao hàng, Phương thức thanh toán, Thanh toán: hiện mới báo "sẽ được bổ sung sau".