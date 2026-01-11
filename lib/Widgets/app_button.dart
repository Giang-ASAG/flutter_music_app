import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool isFilled;
  final VoidCallback? onPressed;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isFilled = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final primaryColor = Theme.of(context).primaryColor;

    return SizedBox(
      width: double.infinity,
      height: size.height * 0.065,
      child: isFilled
          ? _buildElevatedButton(size, primaryColor)
          : _buildOutlinedButton(size),
    );
  }

  // Nút dạng đầy (Filled)
  Widget _buildElevatedButton(Size size, Color color) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: const StadiumBorder(), // Dùng StadiumBorder cho chuyên nghiệp
        elevation: 0,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: size.width * 0.04,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  // Nút dạng viền (Outlined)
  Widget _buildOutlinedButton(Size size) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.white24),
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white, size: size.width * 0.06),
            const SizedBox(width: 12),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: size.width * 0.038,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
