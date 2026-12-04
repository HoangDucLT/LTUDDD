# TÀI LIỆU TỔNG HỢP & ÔN TẬP PHỎNG VẤN DỰ ÁN 3 (FLUTTER)

Tài liệu này phân tích chi tiết kiến trúc thư mục, vai trò của từng file `.dart` và chức năng của từng class/hàm trong dự án bán hàng (E-commerce) của bạn.

---

## 1. TỔNG QUAN KIẾN TRÚC DỰ ÁN

Dự án được tổ chức theo mô hình phân lớp (Layered Architecture) rõ ràng, giúp dễ bảo trì và mở rộng:
* **Root (`duan3/`)**: Chứa file khởi chạy (`main.dart`), khung điều hướng chính (`main_shell.dart`), cơ sở dữ liệu cục bộ (`user_database.dart`) và các màn hình chính (Pages/Screens).
* **`models/`**: Định nghĩa cấu trúc dữ liệu (Data Models).
* **`data/`**: Chứa dữ liệu mẫu (Mock Data) để hiển thị khi chưa kết nối API thật.
* **`constants/`**: Chứa các hằng số dùng chung (màu sắc, kích thước, chuỗi ký tự).
* **`services/`**: Quản lý trạng thái (State Management) và logic nghiệp vụ xuyên suốt ứng dụng (sử dụng `ChangeNotifier` / `ValueNotifier` và Singleton Pattern).
* **`utils/`**: Các hàm tiện ích dùng chung (định dạng tiền tệ, hiển thị thông báo SnackBar).
* **`widgets/`**: Các thành phần giao diện (UI Components) nhỏ được tách ra để tái sử dụng ở nhiều màn hình.

---

## 2. CHI TIẾT TỪNG FILE VÀ CÁC HÀM BÊN TRONG

### A. Nhóm Khởi Chạy, Điều Hướng & Dữ Liệu Người Dùng

#### 1. `duan3/main.dart`
* **Tác dụng:** Điểm khởi đầu (Entry point) của toàn bộ ứng dụng Flutter. Cấu hình Theme (Sáng/Tối), quản lý trạng thái đăng nhập ban đầu và điều hướng gốc.
* **Các thành phần & hàm chính:**
  * `main()`: Hàm khởi chạy đầu tiên của ứng dụng, gọi `runApp(const MyApp())`.
  * `MyApp` (StatelessWidget): Widget gốc của ứng dụng. Sử dụng `AnimatedBuilder` (hoặc `ValueListenableBuilder`) lắng nghe `AppSettings` để tự động đổi giao diện Sáng/Tối (`ThemeMode.light` / `ThemeMode.dark`), thiết lập `MaterialApp` và trỏ màn hình đầu tiên (`home`) về `LoginPage` hoặc `MainShell`.

#### 2. `duan3/main_shell.dart`
* **Tác dụng:** Khung giao diện chính sau khi người dùng đăng nhập thành công. Chứa thanh điều hướng dưới cùng (`NavigationBar` / `BottomNavigationBar`) để chuyển đổi qua lại giữa các tab chính.
* **Các thành phần & hàm chính:**
  * `MainShell` (StatefulWidget): Quản lý trạng thái tab đang chọn.
  * `_MainShellState`:
    * `initState()`: Khởi tạo listener lắng nghe sự thay đổi tab từ `AppNav.currentIndex` (ví dụ: khi bấm vào icon giỏ hàng ở trang khác thì tự chuyển sang tab Giỏ hàng).
    * `dispose()`: Hủy lắng nghe `AppNav` để tránh rò rỉ bộ nhớ (memory leak).
    * `build()`: Dựng `Scaffold` với `IndexedStack` (giúp giữ nguyên trạng thái cuộn của các trang khi chuyển tab) gồm 3 màn hình: `ProductListPage`, `CartPage`, và `SettingsPage`, kèm thanh điều hướng dưới đáy có hiển thị badge số lượng giỏ hàng (`CartBadgeIcon`).

#### 3. `duan3/user_database.dart`
* **Tác dụng:** Đóng vai trò như một cơ sở dữ liệu giả lập (In-memory Database) lưu trữ danh sách tài khoản người dùng và thông tin người dùng hiện tại đang đăng nhập.
* **Các thành phần & hàm chính:**
  * `User` (Class): Model lưu `email`, `password`, `name`, `phone`, v.v.
  * `UserDatabase` (Class - dùng biến `static` để truy cập toàn cục):
    * `register(User user)`: Kiểm tra xem email đã tồn tại chưa; nếu chưa thì thêm user mới vào danh sách và trả về `true`, ngược lại trả về `false`.
    * `login(String email, String password)`: Tìm kiếm user khớp email và mật khẩu. Nếu đúng thì lưu vào biến `currentUser` và trả về `true`.
    * `logout()`: Xóa thông tin `currentUser` (gán về `null`).
    * `resetPassword(String email, String newPassword)`: Tìm user theo email và cập nhật lại mật khẩu mới.
    * `updateProfile(...)`: Cập nhật tên, số điện thoại cho `currentUser`.

---

### B. Nhóm Màn Hình Xác Thực (Authentication Pages)

#### 4. `duan3/login_page.dart`
* **Tác dụng:** Màn hình đăng nhập vào ứng dụng.
* **Các thành phần & hàm chính:**
  * `LoginPage` (StatefulWidget) & `_LoginPageState`:
    * `dispose()`: Giải phóng các `TextEditingController` (email, password).
    * `_handleLogin()`: Kiểm tra tính hợp lệ của Form (`_formKey.currentState!.validate()`), gọi `UserDatabase.login()`. Nếu thành công thì dùng `Navigator.pushReplacement` chuyển sang `MainShell`; nếu thất bại thì hiện thông báo lỗi.
    * `build()`: Dựng giao diện form nhập Email, Mật khẩu (có nút ẩn/hiện mật khẩu `_obscurePassword`), nút "Quên mật khẩu" (chuyển sang `ForgotPasswordPage`), nút "Đăng nhập", và nút chuyển sang trang "Đăng ký" (`RegisterPage`).

#### 5. `duan3/register_page.dart`
* **Tác dụng:** Màn hình đăng ký tài khoản mới.
* **Các thành phần & hàm chính:**
  * `RegisterPage` (StatefulWidget) & `_RegisterPageState`:
    * `dispose()`: Giải phóng các controller (họ tên, email, số điện thoại, mật khẩu, xác nhận mật khẩu).
    * `_handleRegister()`: Validate dữ liệu nhập vào (kiểm tra định dạng email, độ dài mật khẩu, mật khẩu nhập lại có khớp không). Gọi `UserDatabase.register()`. Nếu thành công thì báo SnackBar và quay lại trang đăng nhập (`Navigator.pop`).
    * `build()`: Dựng giao diện form đăng ký.

#### 6. `duan3/forgot_password_page.dart`
* **Tác dụng:** Màn hình khôi phục / đặt lại mật khẩu khi người dùng quên mật khẩu.
* **Các thành phần & hàm chính:**
  * `ForgotPasswordPage` (StatefulWidget) & `_ForgotPasswordPageState`:
    * `dispose()`: Giải phóng các controller.
    * `_handleResetPassword()`: Validate form, gọi `UserDatabase.resetPassword()` để đổi mật khẩu mới cho email tương ứng. Thông báo thành công hoặc báo lỗi nếu email không tồn tại.
    * `build()`: Dựng giao diện nhập email và mật khẩu mới.

---

### C. Nhóm Màn Hình Chức Năng Chính (Core Pages)

#### 7. `duan3/product_list_page.dart`
* **Tác dụng:** Màn hình trang chủ hiển thị danh sách sản phẩm, hỗ trợ tìm kiếm, lọc theo danh mục và sắp xếp.
* **Các thành phần & hàm chính:**
  * `ProductListPage` (StatefulWidget) & `_ProductListPageState`:
    * `_filteredProducts` (Getter): Hàm logic quan trọng nhất của trang. Thực hiện lọc danh sách `sampleProducts` theo từ khóa tìm kiếm (`_searchQuery`), theo danh mục đang chọn (`_selectedCategory`, ví dụ: Tất cả, Điện thoại, Laptop, Phụ kiện...), và sắp xếp theo giá (tăng dần / giảm dần) hoặc đánh giá.
    * `dispose()`: Giải phóng `_searchController`.
    * `build()`: Dựng `Scaffold` gồm `AppBar` (tiêu đề + nút giỏ hàng), thanh tìm kiếm `TextField`, danh sách chip chọn danh mục nằm ngang (`ChoiceChip`), nút sắp xếp và lưới hiển thị sản phẩm (`GridView.builder` sử dụng widget `ProductCard`).

#### 8. `duan3/product_detail_page.dart`
* **Tác dụng:** Màn hình xem thông tin chi tiết của một sản phẩm cụ thể.
* **Các thành phần & hàm chính:**
  * `ProductDetailPage` (StatefulWidget) & `_ProductDetailPageState`:
    * `_addToCart()`: Gọi `CartService.instance.addItem(...)` với số lượng đang chọn (`_quantity`), sau đó hiển thị SnackBar thông báo đã thêm vào giỏ.
    * `_buyNow()`: Thêm sản phẩm vào giỏ hàng và chuyển thẳng đến trang Giỏ hàng (`CartPage` hoặc đổi tab qua `AppNav`).
    * `build()`: Dựng giao diện chi tiết gồm:
      * Thanh trượt xem nhiều ảnh sản phẩm (`PageView.builder`) kết hợp dấu chấm chỉ báo trang (`PageDots`).
      * Nút yêu thích (`FavoriteButton`) và nhãn giảm giá (`DiscountBadge`).
      * Tên, giá gốc, giá khuyến mãi, điểm đánh giá (`RatingRow`).
      * Mô tả sản phẩm có thể thu gọn/mở rộng (`ExpandableText`).
      * Bộ chọn số lượng (`QuantitySelector`) và thanh nút bấm dưới đáy ("Thêm vào giỏ", "Mua ngay").

#### 9. `duan3/cart_page.dart`
* **Tác dụng:** Màn hình quản lý giỏ hàng, tính tổng tiền, áp dụng mã giảm giá (nếu có) và thực hiện thanh toán (Checkout).
* **Các thành phần & hàm chính:**
  * `CartPage` (StatefulWidget) & `_CartPageState`:
    * `_showCheckoutDialog()` / `_handleCheckout()`: Hiển thị hộp thoại xác nhận đặt hàng, nhập địa chỉ giao hàng. Khi xác nhận sẽ gọi `CartService.instance.clear()` để làm trống giỏ và thông báo đặt hàng thành công.
    * `_confirmDeleteItem()`: Hiển thị hộp thoại xác nhận trước khi xóa một sản phẩm khỏi giỏ.
    * `build()`: Lắng nghe thay đổi từ `CartService`. Nếu giỏ trống thì hiển thị widget `EmptyStateView`. Nếu có hàng thì hiển thị danh sách sản phẩm trong giỏ (cho phép tăng/giảm số lượng, vuốt để xóa `Dismissible`), bảng tính tạm tính, phí vận chuyển, tổng cộng và nút "Thanh toán".

#### 10. `duan3/settings_page.dart`
* **Tác dụng:** Màn hình cá nhân & cài đặt ứng dụng.
* **Các thành phần & hàm chính:**
  * `SettingsPage` (StatefulWidget) & `_SettingsPageState`:
    * `_showEditProfileDialog()`: Mở hộp thoại cho phép người dùng sửa tên hiển thị và số điện thoại, lưu vào `UserDatabase`.
    * `_showFavoritesSheet()` / danh sách yêu thích: Hiển thị các sản phẩm người dùng đã bấm thả tim (lấy từ `FavoritesService`).
    * `_handleLogout()`: Gọi `UserDatabase.logout()` và điều hướng quay về `LoginPage` (xóa sạch lịch sử điều hướng bằng `pushAndRemoveUntil`).
    * `build()`: Hiển thị thẻ thông tin tài khoản (Avatar, Tên, Email), công tắc bật/tắt Chế độ tối (`SwitchListTile` kết nối với `AppSettings`), mục sản phẩm yêu thích, thông tin ứng dụng và nút Đăng xuất.

---

### D. Nhóm Models & Data

#### 11. `duan3/models/product.dart`
* **Tác dụng:** Định nghĩa khuôn mẫu đối tượng Sản phẩm (`Product`).
* **Các thành phần & hàm chính:**
  * `Product` (Class): Chứa các thuộc tính `id`, `name`, `brand`, `category`, `price`, `originalPrice`, `rating`, `reviewCount`, `images` (`List<String>`), `description`, `specs` (thông số kỹ thuật).
  * `discountPercent` (Getter): Hàm tính toán tự động phần trăm giảm giá dựa trên `originalPrice` và `price`. Công thức: `((originalPrice - price) / originalPrice * 100).round()`.
  * `hasDiscount` (Getter): Trả về `true` nếu sản phẩm có giá gốc lớn hơn giá bán hiện tại.

#### 12. `duan3/data/sample_products.dart`
* **Tác dụng:** Chứa danh sách dữ liệu tĩnh (`final List<Product> sampleProducts = [...]`) bao gồm các sản phẩm mẫu (điện thoại, laptop, tai nghe...) với đầy đủ hình ảnh, giá cả và mô tả để ứng dụng hiển thị.

---

### E. Nhóm Services (Quản lý trạng thái & Logic nghiệp vụ)

Các service trong thư mục này đều áp dụng **Singleton Pattern** (`static final instance = ...`) kết hợp với `ChangeNotifier` hoặc `ValueNotifier` để cập nhật giao diện theo thời gian thực (Reactive UI) mà không cần thư viện bên ngoài phức tạp.

#### 13. `duan3/services/cart_service.dart`
* **Tác dụng:** Quản lý toàn bộ dữ liệu và logic của Giỏ hàng. Kế thừa `ChangeNotifier`.
* **Các thành phần & hàm chính:**
  * `CartItem` (Class): Đại diện cho 1 dòng trong giỏ hàng, gồm `Product product` và `int quantity`, kèm getter `subtotal` (`product.price * quantity`).
  * `CartService` (Class):
    * `items` (Getter): Trả về danh sách các `CartItem` hiện có.
    * `totalQuantity` (Getter): Tính tổng số lượng tất cả sản phẩm trong giỏ (hiển thị lên badge đỏ trên icon giỏ hàng).
    * `totalPrice` (Getter): Tính tổng tiền toàn bộ giỏ hàng.
    * `addItem(Product product, {int quantity = 1})`: Nếu sản phẩm đã có trong giỏ thì cộng dồn số lượng; nếu chưa có thì thêm mới vào danh sách. Gọi `notifyListeners()`.
    * `updateQuantity(String productId, int newQuantity)`: Cập nhật số lượng mới. Nếu `newQuantity <= 0` thì tự động xóa sản phẩm đó khỏi giỏ. Gọi `notifyListeners()`.
    * `removeItem(String productId)`: Xóa hẳn một sản phẩm khỏi giỏ hàng. Gọi `notifyListeners()`.
    * `clear()`: Xóa sạch toàn bộ giỏ hàng (dùng sau khi thanh toán thành công). Gọi `notifyListeners()`.

#### 14. `duan3/services/favorites_service.dart`
* **Tác dụng:** Quản lý danh sách ID các sản phẩm được người dùng yêu thích (thả tim). Kế thừa `ChangeNotifier`.
* **Các thành phần & hàm chính:**
  * `_favoriteIds` (`Set<String>`): Dùng `Set` để đảm bảo mỗi ID sản phẩm chỉ lưu 1 lần và tìm kiếm cực nhanh ($O(1)$).
  * `isFavorite(String productId)`: Kiểm tra xem một sản phẩm có đang được yêu thích hay không.
  * `toggleFavorite(String productId)`: Nếu đã thích thì bỏ thích (`remove`), nếu chưa thích thì thêm vào (`add`), sau đó gọi `notifyListeners()` để tất cả nút tim trên app tự đổi màu.

#### 15. `duan3/services/app_settings.dart`
* **Tác dụng:** Quản lý các cài đặt toàn cục của ứng dụng (như Chế độ Sáng/Tối - Dark Mode). Kế thừa `ChangeNotifier`.
* **Các thành phần & hàm chính:**
  * `isDarkMode` (Getter): Trả về trạng thái Dark Mode hiện tại.
  * `toggleDarkMode(bool value)` / `setDarkMode(bool value)`: Cập nhật biến `_isDarkMode` và gọi `notifyListeners()` để `MyApp` ở `main.dart` vẽ lại toàn bộ theme ứng dụng.

#### 16. `duan3/services/app_nav.dart`
* **Tác dụng:** Điều khiển việc chuyển tab trên thanh điều hướng dưới cùng từ bất kỳ đâu trong ứng dụng.
* **Các thành phần & hàm chính:**
  * `currentIndex` (`ValueNotifier<int>`): Lưu chỉ số tab hiện tại (0: Trang chủ, 1: Giỏ hàng, 2: Cài đặt).
  * `goToTab(int index)` / `goToCart()` / `goToHome()`: Các hàm tiện ích thay đổi giá trị `currentIndex.value`, kích hoạt `MainShell` chuyển sang tab tương ứng.

---

### F. Nhóm Constants & Utils (Hằng số & Tiện ích)

#### 17. `duan3/constants/app_constants.dart`
* **Tác dụng:** Tập trung các giá trị cấu hình cố định để tránh hardcode rải rác trong code, giúp đồng bộ thiết kế.
* **Các thành phần chính:** Chứa class `AppConstants` (hoặc `AppColors`, `AppSizes`) định nghĩa bảng màu chủ đạo, bán kính bo góc (`borderRadius`), khoảng cách chuẩn (`padding`), danh sách các danh mục sản phẩm (`categories`), và các chuỗi thông báo mặc định.

#### 18. `duan3/utils/format.dart`
* **Tác dụng:** Chứa các hàm định dạng dữ liệu hiển thị cho thân thiện với người dùng Việt Nam.
* **Các thành phần & hàm chính:**
  * `formatCurrency(double/int price)` (hoặc `formatVnd`): Định dạng số thành chuỗi tiền tệ Việt Nam có dấu chấm phân cách hàng nghìn và ký hiệu `₫` hoặc `VNĐ` (ví dụ: `25000000` $\rightarrow$ `"25.000.000 ₫"`).

#### 19. `duan3/utils/snackbars.dart`
* **Tác dụng:** Chuẩn hóa việc hiển thị thông báo nổi (SnackBar) ở cuối màn hình.
* **Các thành phần & hàm chính:**
  * `showAppSnackBar(BuildContext context, String message, {bool isError = false})`: Ẩn SnackBar cũ nếu đang hiện (`hideCurrentSnackBar`), sau đó hiển thị SnackBar mới với màu sắc phân biệt thông báo thành công (xanh/mặc định) và thông báo lỗi (đỏ).

---

### G. Nhóm Widgets Tái Sử Dụng (`duan3/widgets/`)

Việc tách nhỏ UI thành 11 widget riêng biệt giúp code ở các trang chính ngắn gọn, sạch sẽ và tái sử dụng được nhiều nơi:

1. **`cart_badge_icon.dart` (`CartBadgeIcon`)**: Hiển thị biểu tượng giỏ hàng kèm chấm tròn đỏ (Badge) đếm tổng số lượng sản phẩm đang có trong giỏ. Tự động cập nhật nhờ lắng nghe `CartService`.
2. **`discount_badge.dart` (`DiscountBadge`)**: Nhãn nhỏ hiển thị phần trăm giảm giá (ví dụ: `-15%`) với nền màu nổi bật, gắn ở góc ảnh sản phẩm.
3. **`empty_state_view.dart` (`EmptyStateView`)**: Giao diện hiển thị khi danh sách trống (ví dụ: giỏ hàng trống, hoặc tìm kiếm không thấy sản phẩm), gồm 1 icon lớn, dòng tiêu đề, mô tả và nút hành động (như "Tiếp tục mua sắm").
4. **`expandable_text.dart` (`ExpandableText`)**: Widget hiển thị đoạn văn bản dài (mô tả sản phẩm). Mặc định chỉ hiện tối đa vài dòng (`maxLines`) kèm nút *"Xem thêm"*; khi bấm vào sẽ bung toàn bộ nội dung và đổi nút thành *"Thu gọn"*.
5. **`favorite_button.dart` (`FavoriteButton`)**: Nút bấm hình trái tim. Tự động lắng nghe `FavoritesService` để đổi trạng thái tim rỗng (viền xám) sang tim đặc (màu đỏ) khi sản phẩm nằm trong danh sách yêu thích.
6. **`page_dots.dart` (`PageDots`)**: Thanh hiển thị các dấu chấm tròn nhỏ bên dưới `PageView` ảnh sản phẩm, giúp người dùng biết đang xem ảnh thứ mấy trên tổng số ảnh (chấm đang chọn sẽ dài ra hoặc đổi màu).
7. **`product_card.dart` (`ProductCard`)**: Thẻ hiển thị tóm tắt 1 sản phẩm trên lưới trang chủ (gồm ảnh, nhãn giảm giá, nút yêu thích, tên sản phẩm, đánh giá sao, giá bán và nút thêm nhanh vào giỏ hàng). Khi bấm vào thẻ sẽ mở `ProductDetailPage`.
8. **`product_image.dart` (`ProductImage`)**: Widget bọc việc tải hình ảnh sản phẩm (hỗ trợ cả ảnh mạng `Image.network` và ảnh nội bộ `Image.asset`), có xử lý khung chờ khi đang tải (`loadingBuilder`) và hiển thị icon ảnh lỗi (`errorBuilder`) nếu link ảnh hỏng.
9. **`quantity_selector.dart` (`QuantitySelector`)**: Cụm nút tăng/giảm số lượng gồm nút dấu trừ (`-`), con số ở giữa và nút dấu cộng (`+`), có giới hạn không cho giảm dưới 1 (hoặc xử lý xóa khi ở giỏ hàng).
10. **`rating_row.dart` (`RatingRow`)**: Hàng hiển thị ngôi sao màu vàng, điểm đánh giá trung bình (ví dụ `4.8`) và tổng số lượt đánh giá bên cạnh (ví dụ `(120)`).
11. **`round_icon_button.dart` (`RoundIconButton`)**: Nút bấm chứa icon được bo tròn nền, dùng cho các nút chức năng nhỏ như nút Back, nút tăng/giảm số lượng hoặc nút yêu thích.

---

## 3. GỢI Ý CÂU HỎI PHỎNG VẤN THẦY CÔ HAY HỎI

1. **Câu hỏi: Em quản lý trạng thái (State Management) trong dự án này bằng cách nào?**
   * *Trả lời:* Em sử dụng giải pháp có sẵn của Flutter là **`ChangeNotifier` và `ValueNotifier`** kết hợp với **Singleton Pattern** (trong thư mục `services/` như `CartService`, `FavoritesService`, `AppSettings`). Khi dữ liệu thay đổi (ví dụ thêm hàng vào giỏ), hàm `notifyListeners()` sẽ được gọi để các widget đang lắng nghe (qua `ListenableBuilder` hoặc `AnimatedBuilder`) tự động cập nhật giao diện mà không cần tải lại toàn bộ trang.
2. **Câu hỏi: Làm sao để khi đang ở trang Giỏ hàng hoặc Cài đặt mà chuyển tab qua lại, trang Danh sách sản phẩm không bị mất vị trí cuộn hoặc mất từ khóa đang tìm kiếm?**
   * *Trả lời:* Trong file `main_shell.dart`, em sử dụng widget **`IndexedStack`** thay vì chỉ thay thế widget thông thường. `IndexedStack` giữ tất cả các trang con trong bộ nhớ (Widget Tree) và chỉ hiển thị trang tương ứng với `currentIndex`, nên trạng thái của các trang được bảo toàn nguyên vẹn.
3. **Câu hỏi: Dữ liệu người dùng và giỏ hàng hiện tại lưu ở đâu? Tắt app mở lại có còn không?**
   * *Trả lời:* Hiện tại dự án lưu dữ liệu trên bộ nhớ tạm (RAM - In-memory) thông qua các biến `static` trong `UserDatabase` và các Singleton Service để phục vụ việc demo logic. Nếu muốn tắt app mở lại vẫn còn, hướng phát triển tiếp theo của em là tích hợp `SharedPreferences` (lưu cài đặt, token) hoặc `SQLite` / `Hive` / `Firebase` (lưu user và giỏ hàng).
4. **Câu hỏi: Tại sao em lại tách thư mục `widgets/` riêng ra nhiều file nhỏ như `ProductCard`, `QuantitySelector`?**
   * *Trả lời:* Để tuân thủ nguyên tắc **tái sử dụng code (DRY - Don't Repeat Yourself)** và giúp code dễ đọc, dễ bảo trì. Ví dụ `QuantitySelector` được dùng ở cả trang Chi tiết sản phẩm lẫn trang Giỏ hàng; nếu cần sửa giao diện nút tăng/giảm, em chỉ cần sửa ở 1 file duy nhất.