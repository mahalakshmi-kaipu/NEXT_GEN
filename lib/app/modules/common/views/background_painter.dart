import 'dart:math';
import 'package:flutter/material.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';

class BackgroundPainter extends CustomPainter {
  final double t;
  BackgroundPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    _drawGradient(canvas, size);

    _drawLiquidBlob(canvas, size, 0.20, 0.3, 140, blue, 0.7);
    _drawLiquidBlob(canvas, size, 0.50, 0.25, 160,blueLight, 2.0);
    _drawLiquidBlob(canvas, size, 0.5, 0.75, 160, Colors.blueAccent, 0.6);

    _drawVerticalLines(canvas, size);
  }

  //  Gradient background
  void _drawGradient(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final gradient = LinearGradient(
      colors: [
        Colors.white,
        Colors.blue.shade50,
        Colors.white,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomCenter,
    );

    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
  }

  //  Liquid Blob
  void _drawLiquidBlob(
    Canvas canvas,
    Size size,
    double dx,
    double dy,
    double radius,
    Color color,
    double speed,
  ) {
    final eased = Curves.easeInOut.transform(t);
    final angle = eased * 2 * pi * speed;

    final x = dx * size.width + cos(angle) * 40;
    final y = dy * size.height + sin(angle) * 40;

    final center = Offset(x, y);

    final path = _createBlob(center, radius, t * speed);

    final opacity = (sin(t * 2 * pi * speed) + 1) / 2;

    final paint = Paint()
      ..color = color.withOpacity(0.15 + opacity * 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

    canvas.drawPath(path, paint);
  }

  //  Blob Shape Generator
  Path _createBlob(Offset center, double radius, double t) {
    final path = Path();
    final points = <Offset>[];

    const count = 8;

    for (int i = 0; i < count; i++) {
      final angle = (i / count) * 2 * pi;

      final noise = sin(t * 2 * pi + i) * 10;
      final r = radius + noise;

      final x = center.dx + r * cos(angle);
      final y = center.dy + r * sin(angle);

      points.add(Offset(x, y));
    }

    path.moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];

      final mid = Offset(
        (prev.dx + curr.dx) / 2,
        (prev.dy + curr.dy) / 2,
      );

      path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
    }

    final last = points.last;
    final first = points.first;

    final mid = Offset(
      (last.dx + first.dx) / 2,
      (last.dy + first.dy) / 2,
    );

    path.quadraticBezierTo(last.dx, last.dy, mid.dx, mid.dy);

    return path;
  }

  void _drawVerticalLines(Canvas canvas, Size size) {
    const spacing = 8.0;

    for (double x = 0; x < size.width; x += spacing) {
      final progress = x / size.width;
      final wave = sin((t * 4 * pi) + (progress * 6 * pi));
      final drift = (t * 90) % spacing;
      final dx = x + drift + (wave * 8);
      final opacity = 0.05 + (0.07 * wave.abs());

      final paint = Paint()
        ..strokeWidth = 1
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5)
        ..shader = LinearGradient(
          colors: [
            Colors.transparent,
            Colors.blue.withOpacity(opacity),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(dx, 0, 1, size.height));

      canvas.drawLine(
        Offset(dx, 0),
        Offset(dx, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant BackgroundPainter oldDelegate) => true;
}
