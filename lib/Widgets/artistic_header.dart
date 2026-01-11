import 'package:flutter/material.dart';

class ArtisticHeader extends StatelessWidget {
  const ArtisticHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gridHeight = size.height * 0.35;
    final width = size.width;

    return SizedBox(
      height: gridHeight,
      width: double.infinity,
      child: Stack(
        children: [
          _CircleItem(left: width * 0.12, top: gridHeight * 0.05, size: width * 0.15, color: Colors.blue),
          _CircleItem(left: width * 0.38, top: gridHeight * 0.1, size: width * 0.2, color: Colors.purple),
          _CircleItem(left: width * 0.7, top: gridHeight * 0.02, size: width * 0.17, color: Colors.orange),
          _CircleItem(left: width * 0.07, top: gridHeight * 0.35, size: width * 0.17, color: Colors.cyan),
          _CircleItem(left: width * 0.45, top: gridHeight * 0.32, size: width * 0.22, color: Colors.green),
          _CircleItem(left: width * 0.05, top: gridHeight * 0.62, size: width * 0.16, color: Colors.pink),
          _CircleItem(left: width * 0.3, top: gridHeight * 0.6, size: width * 0.18, color: Colors.red),
          _CircleItem(left: width * 0.6, top: gridHeight * 0.57, size: width * 0.21, color: Colors.deepOrange),
        ],
      ),
    );
  }
}

class _CircleItem extends StatelessWidget {
  final double left;
  final double top;
  final double size;
  final Color color;

  const _CircleItem({
    required this.left,
    required this.top,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [color.withOpacity(0.6), color.withOpacity(0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          Icons.person,
          size: size * 0.5,
          color: Colors.white.withOpacity(0.7),
        ),
      ),
    );
  }
}