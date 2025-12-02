import 'package:flutter/material.dart';

class GradientBoxBorder extends BoxBorder {
  final Gradient gradient;
  final double width;

  const GradientBoxBorder({
    required this.gradient,
    this.width = 2.0,
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  // Required getter implementations
  @override
  BorderSide get top => BorderSide(width: width, color: Colors.transparent);

  @override
  BorderSide get bottom => BorderSide(width: width, color: Colors.transparent);

  @override
  bool get isUniform => true;

  @override
  void paint(Canvas canvas, Rect rect,
      {TextDirection? textDirection, BoxShape shape = BoxShape.rectangle, BorderRadius? borderRadius}) {
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    if (shape == BoxShape.circle) {
      canvas.drawCircle(rect.center, rect.width / 2, paint);
    } else {
      final rrect = borderRadius?.toRRect(rect) ??
          RRect.fromRectAndRadius(rect, Radius.zero);
      canvas.drawRRect(rrect, paint);
    }
  }

  @override
  ShapeBorder scale(double t) {
    return GradientBoxBorder(
      gradient: gradient,
      width: width * t,
    );
  }
}