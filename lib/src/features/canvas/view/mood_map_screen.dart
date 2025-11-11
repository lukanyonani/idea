import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class MoodMapScreen extends ConsumerWidget {
  const MoodMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final moods = [
      _MoodCluster('Calm', theme.colors.accentPrimary),
      _MoodCluster('Euphoric', theme.colors.accentWarm),
      _MoodCluster('Reflective', theme.colors.sparkHighlight),
      _MoodCluster('Curious', theme.colors.accentSecondary),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mood Map')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colors.backgroundCanvas,
              theme.colors.backgroundSurface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SizedBox(
            height: 420,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(360, 360),
                  painter: _MoodMapPainter(moods: moods),
                ),
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: moods
                        .map(
                          (mood) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: mood.color.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: mood.color.withOpacity(0.4)),
                            ),
                            child: Text(
                              mood.name,
                              style: theme.typography.caption.copyWith(
                                color: Colors.white,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MoodCluster {
  const _MoodCluster(this.name, this.color);

  final String name;
  final Color color;
}

class _MoodMapPainter extends CustomPainter {
  _MoodMapPainter({required this.moods});

  final List<_MoodCluster> moods;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = size.width * 0.35;
    final radialPaint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);

    for (var i = 0; i < moods.length; i++) {
      final angle = (math.pi * 2 / moods.length) * i;
      final offset = Offset(
        center.dx + baseRadius * math.cos(angle),
        center.dy + baseRadius * math.sin(angle),
      );
      radialPaint.color = moods[i].color.withOpacity(0.28);
      canvas.drawCircle(offset, 80, radialPaint);

      final ringPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = moods[i].color.withOpacity(0.6);
      canvas.drawCircle(offset, 80, ringPaint);
    }

    final gridPaint = Paint()
      ..color = Colors.white12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, baseRadius, gridPaint);
    canvas.drawCircle(center, baseRadius * 1.2, gridPaint);
    canvas.drawCircle(center, baseRadius * 1.4, gridPaint);
  }

  @override
  bool shouldRepaint(covariant _MoodMapPainter oldDelegate) {
    return false;
  }
}
