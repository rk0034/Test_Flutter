import 'dart:math' as math;

import 'package:flutter/material.dart';

class SparkleFieldPainter extends CustomPainter {
  SparkleFieldPainter({required this.tick});

  final Animation<double> tick;

  static double _t(int salt) {
    final v = math.sin(salt * 12.9898) * 43758.5453;
    return v - v.floor();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    const n = 48;
    for (var i = 0; i < n; i++) {
      final nx = _t(i * 17 + 3);
      final ny = _t(i * 31 + 5);
      final w = 0.6 + _t(i * 13 + 7) * 1.6;
      final phase = (tick.value + i / n) % 1.0;
      paint.color = Colors.white.withOpacity(0.08 + 0.22 * phase);
      canvas.drawCircle(Offset(nx * size.width, ny * size.height), w, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SparkleFieldPainter oldDelegate) =>
      oldDelegate.tick.value != tick.value;
}
