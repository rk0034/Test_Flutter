import 'package:flutter/material.dart';
import 'package:profile_showcase/painters/ring_progress_painter.dart';

class CountdownRing extends StatelessWidget {
  const CountdownRing({
    super.key,
    required this.progress,
    required this.centerPrimary,
    required this.centerSecondary,
    required this.caption,
  });

  final double progress;
  final String centerPrimary;
  final String centerSecondary;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 168,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 168,
            height: 168,
            child: CustomPaint(
              painter: RingProgressPainter(
                progress: progress.clamp(0.0, 1.0),
                track: scheme.surfaceContainerHighest.withOpacity(0.55),
                thumb: scheme.primary,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerPrimary,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
              ),
              Text(
                centerSecondary,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          Positioned(
            bottom: 6,
            left: 12,
            right: 12,
            child: Text(
              caption,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurface.withOpacity(0.65),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
