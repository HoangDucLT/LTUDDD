# Chức năng của từng file `.dart` trong `lib/duan3`

Ký hiệu: là file được thêm trong lần cập nhật này. là file cũ đã được chỉnh. Không ghi gì là file cũ giữ nguyên.

---

## 1. File gốc (màn hình và khung ứng dụng)

| File                         | Chức năng                                                                                                                                                                                   |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `main.dart`                  | Điểm vào của app. Dựng `MaterialApp`, theme sáng/tối, cho phép kéo bằng chuột trên Web/Desktop. Màn hình đầu tiên là Onboarding (sau khi sửa tay).                                          |
| `main_shell.dart`            | Khung chính sau đăng nhập. `NavigationBar` 3 mục (Sản phẩm, Giỏ hàng, Tài khoản), dùng `IndexedStack` để giữ trạng thái từng tab.                                                           |
| `onboarding_page.dart`       | GD 13. Ba trang giới thiệu vuốt ngang (`PageView`), hình minh họa mờ dần (`AnimatedSwitcher`), chấm chỉ trang (`AnimatedContainer`), nút "Bỏ qua" và "Tiếp tục/Bắt đầu".                    |
| `login_page.dart`            | GD 1. Đăng nhập bằng email và mật khẩu, kiểm tra tài khoản trong `UserDatabase`, có link sang Đăng ký và Quên mật khẩu.                                                                     |
| `register_page.dart`         | GD 2. Form đăng ký 4 ô có validator tiếng Việt, checkbox điều khoản (chưa tích thì nút bị khóa), lưu tài khoản vào `UserDatabase`.                                                          |
| `forgot_password_page.dart`  | Nhập email để nhận hướng dẫn đặt lại mật khẩu (giả lập bằng SnackBar).                                                                                                                      |
| `product_list_page.dart`     | GD 6. Thanh tìm kiếm lọc thời gian thực, chip danh mục cuộn ngang, lưới 2 cột `ProductCard`, icon giỏ hàng có huy hiệu.                                                                     |
| `product_detail_page.dart`   | GD 7. `SliverAppBar` co lại khi cuộn, ảnh vuốt ngang có chấm chỉ trang, mô tả có "Xem thêm", chính sách, đánh giá, thanh đáy "Thêm vào giỏ" và "Mua ngay".                                  |
| `cart_page.dart`             | GD 8. Danh sách giỏ hàng, tăng/giảm số lượng, vuốt trái để xóa kèm Hoàn tác, bảng tính tiền (miễn phí ship từ 500.000 ₫), giỏ rỗng có nút "Tiếp tục mua sắm".                               |
| `account_page.dart`          | GD 10. Đầu trang gradient, ảnh đại diện đè ranh giới (bấm mở BottomSheet Chụp ảnh/Chọn thư viện), tên và email, menu 4 mục, nhóm "TIỆN ÍCH" (cổng vào các màn hình còn lại), nút Đăng xuất. |
| `settings_page.dart`         | GD 4. Công tắc Thông báo, Chế độ tối, Nhớ đăng nhập. Chọn Ngôn ngữ và Cỡ chữ bằng BottomSheet, Về ứng dụng, Đăng xuất. Mở từ icon bánh răng ở tab Tài khoản.                                |
| `orders_page.dart`           | GD 16. `TabBar` 3 tab (Chờ xử lý, Đang giao, Đã giao), mỗi tab giữ vị trí cuộn nhờ `AutomaticKeepAliveClientMixin`, tab rỗng hiện `EmptyStateWidget`.                                       |
| `order_detail_page.dart`     | Chi tiết một đơn hàng. Ảnh sản phẩm bay sang bằng hiệu ứng `Hero`.                                                                                                                          |
| `notifications_page.dart`    | GD 9. Thông báo chia nhóm "HÔM NAY" và "TRƯỚC ĐÓ", chạm để đánh dấu đã đọc, nút đánh dấu tất cả, kéo xuống để làm mới (`RefreshIndicator`).                                                 |
| `chat_page.dart`             | GD 12. Danh sách tin nhắn `reverse: true`, bong bóng tối đa 75% chiều rộng, tự cuộn xuống khi gửi, ô nhập cố định dưới đáy, bot tự trả lời.                                                 |
| `dashboard_page.dart`        | GD 11. Dành cho admin. `CustomScrollView` với lưới 4 thẻ thống kê (2 cột trên điện thoại, 4 cột khi rộng hơn 600dp) và danh sách đơn hàng gần đây có nhãn màu.                              |
| `profile_page.dart`          | Màn hình hiển thị thẻ hồ sơ cá nhân, lấy tên và quyền từ `UserDatabase`.                                                                                                                    |
| `weather_page.dart`          | Danh sách 3 thẻ thời tiết với dữ liệu và màu khác nhau.                                                                                                                                     |
| `favorites_page.dart`        | Danh sách sản phẩm yêu thích, rỗng thì hiện `EmptyStateWidget`.                                                                                                                             |
| `empty_state_demo_page.dart` | Demo GD 14: chuyển giữa 3 trạng thái rỗng (giỏ hàng, đơn hàng, tìm kiếm) bằng cùng một widget.                                                                                              |
| `user_database.dart`         | "Cơ sở dữ liệu" tài khoản trong bộ nhớ. Đăng ký, đăng nhập, lưu lần đăng nhập gần nhất, có sẵn tài khoản admin, hàm `isAdmin` và `currentUserName`.                                         |

---

## 2. `constants/`

| File                 | Chức năng                                                                                                                                                               |
| -------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `app_constants.dart` | `AppColors` (màu sáng/tối và các hàm `...Of(context)`), `AppSizes` (khoảng cách, bo góc, cỡ chữ, kích thước), `AppConfig` (phí ship, ngưỡng miễn phí, số lượng tối đa). |

## 3. `models/`

| File           | Chức năng                                                                                                         |
| -------------- | ----------------------------------------------------------------------------------------------------------------- |
| `product.dart` | Lớp `Product` (tên, giá, giá gốc, đánh giá, mô tả...). Có `hasDiscount`, `discountPercent`, `heroTag`.            |
| `order.dart`   | `enum OrderStatus` (3 trạng thái kèm nhãn tab và màu) và lớp `OrderInfo` (mã đơn, sản phẩm, số lượng, tổng tiền). |

## 4. `data/`

| File                   | Chức năng                                                                          |
| ---------------------- | ---------------------------------------------------------------------------------- |
| `sample_products.dart` | Danh mục và 12 sản phẩm giả lập.                                                   |
| `sample_orders.dart`   | Đơn hàng giả lập (8 chờ xử lý, 3 đang giao, 0 đã giao) và hàm lọc theo trạng thái. |

## 5. `services/` (trạng thái dùng chung toàn app)

| File                     | Chức năng                                                                         |
| ------------------------ | --------------------------------------------------------------------------------- |
| `app_nav.dart`           | Lưu tab đang chọn. Hàm `openShop(context)` quay về tab Sản phẩm.                  |
| `app_settings.dart`      | Lưu trạng thái Chế độ tối (`ValueNotifier`).                                      |
| `cart_service.dart`      | Giỏ hàng: thêm, sửa số lượng, xóa, khôi phục, tính tạm tính, phí ship, tổng tiền. |
| `favorites_service.dart` | Lưu và đổi trạng thái yêu thích của từng sản phẩm.                                |

## 6. `utils/`

| File                 | Chức năng                                                                                            |
| -------------------- | ---------------------------------------------------------------------------------------------------- |
| `format.dart`        | `formatVnd` (29.990.000 ₫), `formatCount` (1,3k), `removeDiacritics` (tìm kiếm không dấu).           |
| `snackbars.dart`     | `showAppSnackBar`: SnackBar nổi, có nút hành động (ví dụ Hoàn tác).                                  |
| `logout_dialog.dart` | `confirmLogout`: hộp thoại xác nhận đăng xuất, đồng ý thì về trang đăng nhập và xóa các màn hình cũ. |

## 7. `widgets/` (thành phần dùng lại)

| File                      | Chức năng                                                                                |
| ------------------------- | ---------------------------------------------------------------------------------------- |
| `product_card.dart`       | GD 5. Thẻ sản phẩm: ảnh, nhãn giảm giá, nút tim, tên 2 dòng, sao, giá, nút Thêm vào giỏ. |
| `product_image.dart`      | Ảnh minh họa sản phẩm (nền gradient và icon), chạy được khi không có mạng.               |
| `discount_badge.dart`     | Nhãn phần trăm giảm giá, ví dụ `-25%`.                                                   |
| `rating_row.dart`         | Hàng 5 sao, điểm và số lượt đánh giá.                                                    |
| `favorite_button.dart`    | Nút trái tim tròn, tự cập nhật theo `FavoritesService`.                                  |
| `round_icon_button.dart`  | Nút tròn nhỏ có nền, dùng cho nút quay lại và yêu thích nổi trên ảnh.                    |
| `cart_badge_icon.dart`    | Icon giỏ hàng kèm huy hiệu số lượng.                                                     |
| `quantity_selector.dart`  | Bộ chọn số lượng `- 1 +`.                                                                |
| `expandable_text.dart`    | Đoạn văn dài có nút "Xem thêm" / "Thu gọn".                                              |
| `page_dots.dart`          | Chấm chỉ trang cho thư viện ảnh ở màn chi tiết sản phẩm.                                 |
| `empty_state_widget.dart` | GD 14. Widget trạng thái rỗng tái sử dụng (icon, tiêu đề, mô tả, nút).                   |
| `empty_state_view.dart`   | Tên cũ của widget rỗng, bên trong gọi `EmptyStateWidget` để code cũ không phải sửa.      |
| `status_chip.dart`        | Nhãn trạng thái bo tròn đổi màu (dùng ở Đơn hàng và Dashboard).                          |
| `circle_icon.dart`        | Icon tròn nền nhạt ở đầu mỗi dòng menu/cài đặt.                                          |
| `profile_card.dart`       | GD 3. Thẻ hồ sơ: ảnh bìa, avatar đè ranh giới, 3 cột số liệu, 2 nút theo tỉ lệ 3:2.      |
| `weather_card.dart`       | GD 15. Thẻ thời tiết gradient chéo, nhiệt độ lớn, đường kẻ mờ, 4 cột dự báo chia đều.    |

---

## 8. Các project nhỏ khác trong `lib/`

| File                                      | Chức năng                                                                                |
| ----------------------------------------- | ---------------------------------------------------------------------------------------- |
| `duan1/main.dart`, `duan1/home_page.dart` | Trang giới thiệu địa điểm "Đại Nội Huế" (ảnh, tiêu đề, nút CALL/ROUTE/SHARE, mô tả).     |
| `duan2/main.dart`, `duan2/slider.dart`    | Slider ảnh tự chạy mỗi 3 giây, vuốt bằng cả chuột, chấm chỉ trang `SmoothPageIndicator`. |
| `duan2/indicator.dart`                    | Demo chấm chỉ trang tự đổi mỗi 5 giây, có nút Lùi/Tới.                                   |
