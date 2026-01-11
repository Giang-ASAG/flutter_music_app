/// 1. Sử dụng lấy ra:
/// ```
/// AppLocale.<key>.tr() // Kiểu đơn giản sử dụng ở đâu cũng được
/// context.tr(<key>) // Kiểu này phải sử dụng trong môi trường có BuildContext
/// Text(<key>).tr() // Kiểu này sử dụng trong một số trường hợp không nhận event
/// ```
/// 2. Set qua một ngôn ngữ khác:
/// ```
/// context.setLocale(Locale('en', 'US')); // Set qua ngôn ngữ khác
/// print(context.locale.toString()); // In ra hiện tại đang ở ngôn ngữ nào
/// ```
/// 3. `@key` có thể thêm ở đây sau đó gọi ở ngoài để sử dụng
/// ```
/// static const String <screen>_<Component|Widget><Title|Content|...> = "<key>";
/// ```
/// 4. Đặt đúng tên thư mục mới chạy được:
/// - `{languageCode}-{countryCode}.{ext}` - VD: `en-US.json`
/// - Đặt trong file json trong đúng thư mục hoặc có thể xem thêm về đường dẫn, khởi tạo hỗ trợ ở thư mục `lib\Config\Locales\locale_value.dart`
/// 5. Chi tiết về một số cách sử dụng khác xem ở link sau:
/// - https://pub.dev/packages/easy_localization
class AppLocale {
  //name language
  static const String name_language_vi = "name_language_vi";
  static const String name_language_en = "name_language_en";
  static const String text_login = "text_login";
  static const String bottom_nav_home = "bottom_nav_home";
  static const String bottom_nav_search = "bottom_nav_search";
  static const String bottom_nav_libary = "bottom_nav_libary";
  static const String bottom_nav_profile = "bottom_nav_profile";
  static const String text_email = "text_email";
}
