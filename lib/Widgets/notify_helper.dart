import 'package:flutter/material.dart';

class NotificationOverlay {
  static OverlayEntry? _overlayEntry;

  static void show(BuildContext context, {
    required String message,
    required VoidCallback onConfirm,
    required VoidCallback onCancel
  }) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Scaffold( // Sử dụng Scaffold để tránh lỗi layout trên một số thiết bị
        backgroundColor: Colors.transparent,
        body: Center( // Căn giữa toàn bộ thông báo
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40.0), // Tạo khoảng cách với 2 mép màn hình
            padding: const EdgeInsets.all(25.0),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.75), // Nền trong suốt
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(color: Colors.white24, width: 0.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Để container co lại theo nội dung
              children: [
                // 1. GIF chính giữa
                Image.asset(
                  'assets/images/notify.gif',
                  width: 80,
                  height: 80,
                ),
                const SizedBox(height: 20),

                // 2. Nội dung text ở dưới GIF
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none, // Xóa gạch chân mặc định của Material
                  ),
                ),
                const SizedBox(height: 30),

                // 3. Hai nút bấm 2 bên trái/phải
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        hide();
                        onCancel();
                      },
                      child: const Text(
                        'Hủy bỏ',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        hide();
                        onConfirm();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Xác nhận', style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}