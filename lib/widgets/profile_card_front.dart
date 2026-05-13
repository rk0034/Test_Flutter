import 'package:flutter/material.dart';
import 'package:profile_showcase/models/profile_owner.dart';
import 'package:profile_showcase/widgets/glass_card.dart';
import 'package:profile_showcase/widgets/orbit_badges.dart';
import 'package:profile_showcase/widgets/profile_info_chip.dart';

/// Лицевая сторона визитки: ФИО, ключевые факты, телефон, орбита бейджей.
class ProfileCardFront extends StatelessWidget {
  const ProfileCardFront({
    super.key,
    required this.owner,
    required this.age,
    required this.orbit,
  });

  final OwnerProfile owner;
  final int age;
  final double orbit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    owner.fullName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ProfileInfoChip(icon: Icons.person_outline_rounded, label: owner.genderLabel),
                      ProfileInfoChip(icon: Icons.cake_outlined, label: '$age лет'),
                      const ProfileInfoChip(
                        icon: Icons.event_rounded,
                        label: '23 марта 1992',
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(Icons.phone_in_talk_rounded, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SelectableText(
                          owner.phoneDisplay,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
              ...buildOrbitBadges(
                context: context,
                orbit: orbit,
                cardWidth: constraints.maxWidth,
              ),
            ],
          );
        },
      ),
    );
  }
}
