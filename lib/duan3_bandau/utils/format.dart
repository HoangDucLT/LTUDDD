/// 29990000 -> "29.990.000 ₫"
String formatVnd(int value) {// Định dạng số tiền Việt Nam
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return '${value < 0 ? '-' : ''}$buffer ₫';
}

/// 1280 -> "1,3k"
String formatCount(int n) {
  if (n < 1000) return '$n';
  final k = (n / 1000).toStringAsFixed(1).replaceAll('.', ',');
  return '${k.replaceAll(RegExp(r',0$'), '')}k';
}

const Map<String, String> _vietnameseGroups = {
  'a': 'àáạảãâầấậẩẫăằắặẳẵ',
  'e': 'èéẹẻẽêềếệểễ',
  'i': 'ìíịỉĩ',
  'o': 'òóọỏõôồốộổỗơờớợởỡ',
  'u': 'ùúụủũưừứựửữ',
  'y': 'ỳýỵỷỹ',
  'd': 'đ',
};

/// Bỏ dấu tiếng Việt để tìm kiếm "dien thoai" ra "Điện thoại".
String removeDiacritics(String input) {
  var result = input.toLowerCase();
  _vietnameseGroups.forEach((base, chars) {
    for (final c in chars.split('')) {
      result = result.replaceAll(c, base);
    }
  });
  return result;
}
