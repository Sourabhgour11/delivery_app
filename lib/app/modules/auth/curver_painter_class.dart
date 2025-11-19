import 'package:flutter/material.dart';

class CurvePainter extends CustomPainter {
  final Color color;
  final bool isTop;

  CurvePainter({required this.color, required this.isTop});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    if (isTop) {
      path.moveTo(0, size.height * 0.9);
      path.quadraticBezierTo(size.width * 0.5, size.height * 0.1, size.width, size.height * 0.3);
      path.lineTo(size.width, 0);
      path.lineTo(0, 0);
    } else {
      path.moveTo(0, size.height * 0.2);
      path.quadraticBezierTo(size.width * 0.5, size.height * 0.9, size.width, size.height * 0.7);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}