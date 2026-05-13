import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

class AuroraBackground extends StatelessWidget {
  const AuroraBackground({super.key, required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = controller.value;
        final c1 = Color.lerp(const Color(0xFF0B1020), const Color(0xFF132A5C), t)!;
        final c2 = Color.lerp(
          const Color(0xFF1E6BFF),
          const Color(0xFF6B4BFF),
          math.sin(t * math.pi),
        )!;
        final c3 = Color.lerp(
          const Color(0xFF2EC4B6),
          const Color(0xFF1B2A4A),
          math.cos(t * math.pi),
        )!;
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(lerpDouble(-1, 1, t)!, -1),
              end: Alignment(1, lerpDouble(0.2, 1.2, t)!),
              colors: [c1, c2, c3],
            ),
          ),
        );
      },
    );
  }
}
