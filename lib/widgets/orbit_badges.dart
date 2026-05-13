import 'dart:math' as math;

import 'package:flutter/material.dart';

List<Widget> buildOrbitBadges({
  required BuildContext context,
  required double orbit,
  required double cardWidth,
}) {
  const labels = ['Flutter', 'UI', 'Motion'];
  final cx = cardWidth / 2;
  const cy = 38;
  final r = math.min(102.0, cardWidth * 0.30);
  const badgeHalfW = 38.0;
  final scheme = Theme.of(context).colorScheme;

  return List<Widget>.generate(labels.length, (i) {
    final a = orbit * 2 * math.pi + (i * 2 * math.pi / labels.length);
    final x = cx + r * math.cos(a) - badgeHalfW;
    final y = cy + r * math.sin(a) * 0.5 - 12;
    return Positioned(
      left: x,
      top: y,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                scheme.primary.withOpacity(0.25),
                scheme.tertiary.withOpacity(0.35),
              ],
            ),
            border: Border.all(color: Colors.white.withOpacity(0.35)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text(
              labels[i],
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  });
}
