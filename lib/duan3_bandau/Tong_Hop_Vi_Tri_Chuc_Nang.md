# Tổng hợp vị trí các nút và chức năng UI trong `lib/duan3_bandau`

Tài liệu này tổng hợp chính xác file, class/hàm và số dòng của các nút bấm, màn hình và logic hiển thị (Đăng nhập, Đăng ký, Cài đặt, Chế độ tối, Ngôn ngữ, Giá tiền, Giỏ hàng, v.v.) trong thư mục `lib/duan3_bandau`.

---

## 1. Tài khoản mặc định & Xác thực (Đăng nhập, Đăng ký, Quên mật khẩu)

### Tài khoản mặc định (`admin@gmail.com` / `12345678`)

- **File:** `lib/duan3_bandau/user_database.dart`
- **Vị trí:**
  - Dòng `3–8`: Map `_registeredUsers` khởi tạo sẵn tài khoản `'admin@gmail.com'` với mật khẩu `'12345678'`.
  - Dòng `10–11`: Biến `currentUserEmail` và `rememberLogin` (mặc định `true`).
  - Dòng `14–24`: `UserDatabase.register(email, password)` — đăng ký tài khoản mới.
  - Dòng `32–43`: `UserDatabase.login(email, password)` — kiểm tra đăng nhập và lưu `lastLogin`.
  - Dòng `46–64`: `UserDatabase.getLastLoginFormatted()` — định dạng thời gian đăng nhập gần nhất.

### Màn hình Đăng nhập (`LoginPage`)

- **File:** `lib/duan3_bandau/login_page.dart`
- **Vị trí các thành phần:**
  - Dòng `22–28`: `initState()` — tự động điền email nếu bật `UserDatabase.rememberLogin`.
  - Dòng `37–77`: `_submitLogin()` — kiểm tra form, gọi `UserDatabase.isEmailRegistered` & `UserDatabase.login`, sau đó `Navigator.pushReplacement` sang `MainShell`.
  - Dòng `122–139`: Ô nhập **Email** (`TextFormField`).
  - Dòng `142–167`: Ô nhập **Mật khẩu** + nút ẩn/hiện mật khẩu (`IconButton` tại dòng `149–156`).
  - Dòng `173–181`: Nút **Đăng ký** (`TextButton`) → mở `RegisterPage`.
  - Dòng `182–190`: Nút **Quên mật khẩu?** (`TextButton`) → mở `ForgotPasswordPage`.
  - Dòng `195–209`: Nút **Đăng nhập** (`ElevatedButton`) → gọi `_submitLogin`.
  - Dòng `227–251`: Nút **Tiếp tục với Google** (`OutlinedButton`, hiện đang để `onPressed: () {}`).

### Màn hình Đăng ký (`RegisterPage`)

- **File:** `lib/duan3_bandau/register_page.dart`
- **Vị trí các thành phần:**
  - Dòng `33–63`: `_submitRegister()` — gọi `UserDatabase.register(email, password)` và `Navigator.pop` về màn hình đăng nhập.
  - Dòng `94–107`: Ô nhập **Họ tên**.
  - Dòng `111–128`: Ô nhập **Email**.
  - Dòng `132–157`: Ô nhập **Mật khẩu** (yêu cầu tối thiểu 8 ký tự) + nút ẩn/hiện.
  - Dòng `161–186`: Ô **Nhập lại mật khẩu** + nút ẩn/hiện.
  - Dòng `190–208`: `Checkbox` **Tôi đồng ý với các Điều khoản & Dịch vụ** (`_isAgreed`).
  - Dòng `212–227`: Nút **Đăng ký** (`ElevatedButton`, chỉ bật khi `_isAgreed == true`).
  - Dòng `235–243`: Nút **Đăng nhập ngay** (`TextButton`) → quay lại `LoginPage`.

### Màn hình Quên mật khẩu (`ForgotPasswordPage`)

- **File:** `lib/duan3_bandau/forgot_password_page.dart`
- **Vị trí các thành phần:**
  - Dòng `23–37`: `_submitResetPassword()` — kiểm tra email và hiện SnackBar thông báo.
  - Dòng `98–115`: Ô nhập **Địa chỉ Email**.
  - Dòng `119–133`: Nút **Gửi yêu cầu** (`ElevatedButton`).
  - Dòng `141–147`: Nút **Đăng nhập ngay** (`TextButton`).

---

## 2. Thanh điều hướng chính sau khi đăng nhập (`MainShell`)

- **File:** `lib/duan3_bandau/main_shell.dart`
- **Vị trí:**
  - Dòng `32–39`: `IndexedStack` chứa 3 màn hình: `ProductListPage()` (tab 0), `CartPage()` (tab 1), `SettingsPage()` (tab 2).
  - Dòng `40–64`: `BottomNavigationBar` với 3 nút:
    - Dòng `48–52`: Tab **Sản phẩm** (`Icons.storefront_outlined` / `Icons.storefront`).
    - Dòng `53–57`: Tab **Giỏ hàng** (dùng widget `CartBadgeIcon` hiển thị số lượng).
    - Dòng `58–62`: Tab **Cài đặt** (`Icons.settings_outlined` / `Icons.settings`).

---

## 3. Cài đặt, Chế độ tối, Ngôn ngữ, Cỡ chữ & Đăng xuất

### Logic Chế độ tối toàn app

- **Service:** `lib/duan3_bandau/services/app_settings.dart` (dòng `4–14`): `AppSettings.isDarkMode` (`ValueNotifier<bool>`) và `AppSettings.setDarkMode(bool)`.
- **Áp dụng theme:** `lib/duan3_bandau/main.dart`:
  - Dòng `28–70`: `_buildLightTheme()`.
  - Dòng `72–118`: `_buildDarkTheme()`.
  - Dòng `122–135`: `ValueListenableBuilder<bool>` lắng nghe `AppSettings.isDarkMode` để đổi `themeMode` giữa `ThemeMode.dark` và `ThemeMode.light`.
- **Bảng màu Sáng/Tối:** `lib/duan3_bandau/constants/app_constants.dart` (dòng `4–61`): `AppColors` với các hàm `backgroundOf(context)`, `surfaceOf(context)`, `textPrimaryOf(context)`, `textSecondaryOf(context)`, v.v.

### Màn hình Cài đặt (`SettingsPage`)

- **File:** `lib/duan3_bandau/settings_page.dart`
- **Vị trí các nút & chức năng:**
  - **Cỡ chữ (`_fontScale`):** dòng `27–43` (tính hệ số `0.85`, `1.0`, `1.15`, `1.3`).
  - **Đa ngôn ngữ (`_localizedTexts` & `_getText`):** dòng `45–126` (hỗ trợ 4 ngôn ngữ: `Tiếng Việt`, `English`, `Français`, `日本語`).
  - **Nhận thông báo:** dòng `305–317` (`SwitchListTile` cập nhật `_receiveNotifications`).
  - **Chế độ tối:** dòng `320–330` (`SwitchListTile` gọi `AppSettings.setDarkMode(value)`).
  - **Nhớ đăng nhập & Lần đăng nhập gần nhất:** dòng `334–353` (`SwitchListTile` cập nhật `UserDatabase.rememberLogin` và hiển thị `UserDatabase.getLastLoginFormatted()`).
  - **Ngôn ngữ:** dòng `376–403` (`ListTile` mở bottom sheet `_showSelectionBottomSheet` tại dòng `135–201` để chọn ngôn ngữ).
  - **Cỡ chữ:** dòng `406–424` (`ListTile` mở bottom sheet chọn `Nhỏ` / `Vừa` / `Lớn` / `Rất lớn`).
  - **Về ứng dụng:** dòng `427–444` (`ListTile` gọi `showAboutDialog`, phiên bản `1.0.0`).
  - **Đăng xuất:** dòng `453–470` (`OutlinedButton` màu đỏ) → mở hộp thoại xác nhận `_showLogoutDialog()` (dòng `203–258`), bấm xác nhận sẽ điều hướng về `LoginPage`.

---

## 4. Giá tiền & Định dạng tiền tệ

- **Hàm định dạng tiền Việt (`formatVnd`):** `lib/duan3_bandau/utils/format.dart` (dòng `2–10`) — chuyển số nguyên sang dạng `29.990.000 ₫`.
- **Màu giá & cấu hình phí ship:** `lib/duan3_bandau/constants/app_constants.dart`:
  - Dòng `8`: `AppColors.accent = Color(0xFFFF6D00)` (màu cam hiển thị giá).
  - Dòng `94–100`: `AppConfig.freeShippingThreshold = 500000` (500.000 ₫) và `AppConfig.shippingFee = 30000` (30.000 ₫).
- **Hiển thị giá trên Thẻ sản phẩm (`ProductCard`):** `lib/duan3_bandau/widgets/product_card.dart`
  - Dòng `60–65`: `DiscountBadge` (nhãn phần trăm giảm giá).
  - Dòng `148–189`: `_PriceBlock` — hiển thị `formatVnd(product.price)` (giá hiện tại) và `formatVnd(product.originalPrice)` (giá gốc gạch ngang nếu có giảm giá).
- **Hiển thị giá trên Chi tiết sản phẩm (`ProductDetailPage`):** `lib/duan3_bandau/product_detail_page.dart`
  - Dòng `309–333`: Trong `_ProductInfo` — hiển thị giá bán, giá gốc gạch ngang và `DiscountBadge`.
- **Hiển thị giá & tính tiền trong Giỏ hàng (`CartPage`):** `lib/duan3_bandau/cart_page.dart`
  - Dòng `182–206`: Đơn giá sản phẩm (`formatVnd(product.price)`) và thành tiền từng dòng (`formatVnd(item.lineTotal)`).
  - Dòng `219–257`: `_SummaryCard` — hiển thị **Tạm tính**, **Phí vận chuyển** (`Miễn phí` hoặc `30.000 ₫`), và **Tổng cộng**.
  - Dòng `295–340`: `_ShippingHint` — thanh tiến độ gợi ý mua thêm bao nhiêu để được miễn phí vận chuyển.
  - Dòng `372–391`: Hiển thị **Tổng cộng** trên thanh `_CheckoutBar` ở đáy màn hình.

---

## 5. Giỏ hàng & Các nút tương tác sản phẩm

### Quản lý trạng thái Giỏ hàng (`CartService`)

- **File:** `lib/duan3_bandau/services/cart_service.dart`
  - Dòng `15–80`: `CartService.instance` (`ChangeNotifier`) quản lý danh sách `_items`, `totalQuantity`, `subtotal`, `shippingFee`, `total`, `amountToFreeShipping`, cùng các hàm `add`, `setQuantity`, `remove`, `insert` (hoàn tác).
- **Icon Giỏ hàng có huy hiệu số lượng (`CartBadgeIcon`):** `lib/duan3_bandau/widgets/cart_badge_icon.dart` (dòng `6–26`).

### Màn hình Danh sách sản phẩm (`ProductListPage`)

- **File:** `lib/duan3_bandau/product_list_page.dart`
  - Dòng `130–134`: Nút **Tìm kiếm** trên AppBar (focus vào ô tìm kiếm).
  - Dòng `135–140`: Nút **Giỏ hàng** (`CartBadgeIcon`) trên AppBar → chuyển sang tab Giỏ hàng.
  - Dòng `148–202`: Ô tìm kiếm `_SearchField` + nút xóa từ khóa (`Icons.close` ở dòng `188–193`).
  - Dòng `205–245`: Hàng chip lọc danh mục `_CategoryChips` (`ChoiceChip`).
  - Dòng `96–102`: Nút **Xóa bộ lọc** khi không tìm thấy sản phẩm.
- **Nút trên mỗi thẻ sản phẩm (`ProductCard`):** `lib/duan3_bandau/widgets/product_card.dart`
  - Dòng `66–70`: Nút yêu thích (`FavoriteButton`).
  - Dòng `97–112`: Nút **Thêm vào giỏ** (`FilledButton.icon`).

### Màn hình Chi tiết sản phẩm (`ProductDetailPage`)

- **File:** `lib/duan3_bandau/product_detail_page.dart`
  - Dòng `85–88`: Nút **Quay lại** (`RoundIconButton`).
  - Dòng `91–94`: Nút **Yêu thích** (`FavoriteButton`).
  - Dòng `545–558`: Nút **Thêm vào giỏ** (`OutlinedButton.icon`) ở thanh đáy `_BottomActionBar`.
  - Dòng `560–574`: Nút **Mua ngay** (`FilledButton` màu cam) ở thanh đáy — thêm vào giỏ và chuyển thẳng sang tab Giỏ hàng.

### Màn hình Giỏ hàng (`CartPage`)

- **File:** `lib/duan3_bandau/cart_page.dart`
  - Dòng `61–74`: Nút **Tiếp tục mua sắm** khi giỏ hàng trống (`_EmptyCart`) → quay về tab Sản phẩm.
  - Dòng `107–113` & `12–23`: Vuốt sang trái (`Dismissible`) để xóa sản phẩm khỏi giỏ + nút **Hoàn tác** trên SnackBar.
  - Dòng `190–193`: Bộ chọn số lượng `QuantitySelector` (định nghĩa tại `lib/duan3_bandau/widgets/quantity_selector.dart`, dòng `5–68`, gồm nút `-` và `+`).
  - Dòng `394–407`: Nút **Thanh toán** (`FilledButton`) trên `_CheckoutBar` (hiện đang hiển thị SnackBar `"Chức năng thanh toán sẽ được bổ sung sau"`).
