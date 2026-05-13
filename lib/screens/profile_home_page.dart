import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:profile_showcase/config/profile_env.dart';
import 'package:profile_showcase/models/profile_owner.dart';
import 'package:profile_showcase/painters/sparkle_field_painter.dart';
import 'package:profile_showcase/widgets/aurora_background.dart';
import 'package:profile_showcase/widgets/profile_card_back.dart';
import 'package:profile_showcase/widgets/profile_card_front.dart';

class ProfileHomePage extends StatefulWidget {
  const ProfileHomePage({super.key});

  @override
  State<ProfileHomePage> createState() => _ProfileHomePageState();
}

class _ProfileHomePageState extends State<ProfileHomePage>
    with TickerProviderStateMixin {
  late final AnimationController _bg;
  late final AnimationController _flip;
  late final AnimationController _orbit;
  late final CurvedAnimation _flipCurve;
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _bg = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
    _flip = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _flipCurve = CurvedAnimation(
      parent: _flip,
      curve: Curves.easeInOutCubic,
    );
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _flipCurve.dispose();
    _bg.dispose();
    _flip.dispose();
    _orbit.dispose();
    super.dispose();
  }

  void _toggleCard() {
    if (_flip.isAnimating) return;
    if (_flip.value < 0.5) {
      _flip.forward();
    } else {
      _flip.reverse();
    }
  }

  Future<void> _copyPhone() async {
    await Clipboard.setData(ClipboardData(text: '+${kOwner.phoneDigits}'));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Номер скопирован в буфер обмена'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final age = kOwner.ageOn(now);
    final nextBirth = kOwner.nextBirthdayFrom(now);
    final until = nextBirth.difference(now);
    final monthFmt = DateFormat.MMMM('ru');

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: AuroraBackground(controller: _bg)),
          Positioned.fill(child: CustomPaint(painter: SparkleFieldPainter(tick: _bg))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Интерактивная визитка',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white.withOpacity(0.92),
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: AspectRatio(
                          aspectRatio: 3 / 4.1,
                          child: GestureDetector(
                            onTap: _toggleCard,
                            child: AnimatedBuilder(
                              animation: Listenable.merge([_flip, _orbit]),
                              builder: (context, _) {
                                final angle = math.pi * _flipCurve.value;
                                final isFront = angle < math.pi / 2;
                                return Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.0012)
                                    ..rotateY(angle),
                                  child: isFront
                                      ? ProfileCardFront(
                                          owner: kOwner,
                                          age: age,
                                          orbit: _orbit.value,
                                        )
                                      : Transform(
                                          alignment: Alignment.center,
                                          transform: Matrix4.identity()..rotateY(math.pi),
                                          child: ProfileCardBack(
                                            now: now,
                                            nextBirth: nextBirth,
                                            until: until,
                                            monthFmt: monthFmt,
                                          ),
                                        ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Нажмите на карточку, чтобы перевернуть',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.85),
                        ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: _copyPhone,
                    icon: const Icon(Icons.copy_rounded, size: 20),
                    label: Text('Скопировать ${kOwner.phoneDisplay}'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
