import 'package:flutter/material.dart';

class FeatureUnionPainter extends CustomPainter {
  const FeatureUnionPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x10FFFFFF), Color(0x03FFFFFF)],
    ).createShader(Offset.zero & size);
    final paint = Paint()..shader = shader;

    final path = Path()
      ..moveTo(0, size.height * 0.12)
      ..cubicTo(
        size.width * 0.26,
        -4,
        size.width * 0.48,
        size.height * 0.31,
        size.width * 0.73,
        size.height * 0.2,
      )
      ..cubicTo(
        size.width * 0.9,
        size.height * 0.13,
        size.width,
        size.height * 0.21,
        size.width,
        size.height * 0.36,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant FeatureUnionPainter oldDelegate) => false;
}
