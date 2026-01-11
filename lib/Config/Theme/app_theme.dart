import 'package:flutter/material.dart';

class AppTheme {
  // --- Bảng màu Spotify ---
  static const Color spotifyGreen = Color(0xFF1DB954);
  static const Color spotifyBlack = Color(0xFF121212);
  static const Color spotifyGray = Color(0xFFB3B3B3);
  static const Color spotifyLightGray = Color(0xFFF5F5F5);

  // 🌞 1. Light Theme (Giao diện sáng)
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: spotifyGreen,

    // Thay đổi: Màu nền dịu hơn (Xám cực nhạt, hơi xanh hoặc kem)
    // Màu F5F5F5 (White Smoke) hoặc F9F9F9 là lựa chọn tuyệt vời
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF5F5F5), // Phải trùng với màu nền scaffold
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Color(0xFF121212), // Đen than (dịu hơn đen tuyền)
        letterSpacing: -1.0,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.black87,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      // Thay đổi: Ô nhập liệu trắng hẳn trên nền xám nhạt để tạo chiều sâu
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: spotifyGreen, width: 2),
      ),
      hintStyle: const TextStyle(color: Colors.grey),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: spotifyGreen,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        elevation: 2, // Thêm một chút bóng đổ cho nút nổi lên trên nền xám
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    // Các thành phần khác giữ nguyên...
  );

  // 🌙 2. Dark Theme (Giao diện tối)
  // 🌙 2. Dark Theme (Giao diện tối) - Đã tinh chỉnh
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: spotifyGreen,
    scaffoldBackgroundColor: spotifyBlack, // Màu đen đặc trưng của Spotify

    // 1. Cấu hình AppBar tối
    appBarTheme: const AppBarTheme(
      backgroundColor: spotifyBlack,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),

    // 2. TextTheme cho chế độ tối
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: -1.0,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
    ),

    // 3. Cấu hình Input cho Form (Rất quan trọng để khớp với code của bạn)
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.05), // Nền đen xám nhẹ
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: spotifyGreen, width: 2), // Viền xanh khi gõ
      ),
      hintStyle: const TextStyle(color: Colors.white54),
      errorStyle: const TextStyle(color: Colors.redAccent),
    ),

    // 4. Nút bấm bản Dark
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: spotifyGreen,
        foregroundColor: Colors.black, // Chữ đen trên nền xanh (đúng style Spotify)
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white24),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );
}
