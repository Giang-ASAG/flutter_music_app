import 'package:flutter/material.dart';

class LocaleValue {
  // Thêm một ngôn ngữ mới thêm vào đây nữa
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('vi', 'VN'),
    Locale('th', 'TH'),
  ];

  // Thư mục lưu ngôn ngữ file json
  static const String pathLocale = 'assets/locales';

  // Ngôn ngữ khởi tạo đâu tiên
  static Locale fallbackLocale = Locale('vi', 'VN');
}
