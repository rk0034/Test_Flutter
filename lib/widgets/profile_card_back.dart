import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:profile_showcase/widgets/countdown_ring.dart';
import 'package:profile_showcase/widgets/glass_card.dart';

class ProfileCardBack extends StatelessWidget {
  const ProfileCardBack({
    super.key,
    required this.now,
    required this.nextBirth,
    required this.until,
    required this.monthFmt,
  });

  final DateTime now;
  final DateTime nextBirth;
  final Duration until;
  final DateFormat monthFmt;

  @override
  Widget build(BuildContext context) {
    final days = until.inDays;
    final hours = until.inHours.remainder(24);
    final mins = until.inMinutes.remainder(60);
    final line =
        'Следующий день рождения: ${nextBirth.day} ${monthFmt.format(nextBirth)} ${nextBirth.year}';

    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Обратная сторона',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              line,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.35),
            ),
            const SizedBox(height: 16),
            CountdownRing(
              progress: (now.second / 60.0) + (now.millisecond / 60000.0),
              centerPrimary: '$days',
              centerSecondary: 'дн.',
              caption:
                  'Сверх суток: $hours ч $mins мин (кольцо — минутный ритм интерфейса)',
            ),
            const Spacer(),
            Text(
              'Мини-демо: анимация переворота, орбита бейджей, обратный отсчёт и копирование номера.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.72),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
