class UserDatabase {
  /// Tài khoản admin có sẵn để chạy thử, không cần đăng ký.
  static const String adminEmail = 'admin@gmail.com';
  static const String adminPassword = '12345678';

  // Cấu trúc lưu trữ: email -> {'password', 'name', 'role', 'lastLogin'}
  static final Map<String, Map<String, dynamic>> _registeredUsers = {
    adminEmail: {
      'password': adminPassword,
      'name': 'Quản trị viên',
      'role': 'admin',
      'lastLogin': null,
    },
  };

  static String? currentUserEmail;
  static bool rememberLogin = true;

  // Đăng ký tài khoản mới
  static bool register(String email, String password, {String name = ''}) {
    String cleanEmail = email.trim().toLowerCase();
    if (_registeredUsers.containsKey(cleanEmail)) {
      return false;
    }
    _registeredUsers[cleanEmail] = {
      'password': password,
      'name': name.trim(),
      'role': 'user',
      'lastLogin': null,
    };
    return true;
  }

  // Kiểm tra email đã được đăng ký chưa
  static bool isEmailRegistered(String email) {
    return _registeredUsers.containsKey(email.trim().toLowerCase());
  }

  // Xác thực đăng nhập và ghi lại thời điểm đăng nhập gần nhất
  static bool login(String email, String password) {
    String cleanEmail = email.trim().toLowerCase();
    if (_registeredUsers.containsKey(cleanEmail) &&
        _registeredUsers[cleanEmail]!['password'] == password) {
      _registeredUsers[cleanEmail]!['lastLogin'] = DateTime.now();
      currentUserEmail = cleanEmail;
      return true;
    }
    return false;
  }

  /// Tên hiển thị của người đang đăng nhập (nếu trống thì lấy phần trước dấu @).
  static String get currentUserName {
    final email = currentUserEmail;
    if (email == null || !_registeredUsers.containsKey(email)) return 'Khách';
    final name = (_registeredUsers[email]!['name'] as String?) ?? '';
    return name.isNotEmpty ? name : email.split('@').first;
  }

  /// Người đang đăng nhập có quyền admin không.
  static bool get isAdmin {
    final email = currentUserEmail;
    if (email == null || !_registeredUsers.containsKey(email)) return false;
    return _registeredUsers[email]!['role'] == 'admin';
  }

  // Lấy chuỗi định dạng thời gian đăng nhập gần nhất (VD: 14:35 - 20/05/2026)
  static String getLastLoginFormatted() {
    if (currentUserEmail == null ||
        !_registeredUsers.containsKey(currentUserEmail)) {
      return 'Chưa có thông tin';
    }

    DateTime? lastLogin = _registeredUsers[currentUserEmail]!['lastLogin'];
    if (lastLogin == null) {
      return 'Lần đầu đăng nhập';
    }

    String hour = lastLogin.hour.toString().padLeft(2, '0');
    String minute = lastLogin.minute.toString().padLeft(2, '0');
    String day = lastLogin.day.toString().padLeft(2, '0');
    String month = lastLogin.month.toString().padLeft(2, '0');
    String year = lastLogin.year.toString();

    return '$hour:$minute - $day/$month/$year';
  }
}
