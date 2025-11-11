import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.4),
            radius: 1.2,
            colors: [
              theme.colors.backgroundCanvas,
              theme.colors.backgroundSurface,
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 64),
                Text(
                  'Welcome to',
                  style: theme.typography.microcopy.copyWith(
                    color: theme.colors.textMuted,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 8),
                ShaderMask(
                  shaderCallback: (rect) {
                    return const LinearGradient(
                      colors: [Color(0xFF35F0D0), Color(0xFFFF4F9E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(rect);
                  },
                  child: Text(
                    'I D E A',
                    style: theme.typography.display.copyWith(
                      color: Colors.white,
                      fontSize: 56,
                      letterSpacing: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'Capture sparks, weave threads, reflect in technicolor. Your creative mind-scape, fully awake.',
                  style: theme.typography.body.copyWith(
                    color: theme.colors.textPrimary,
                  ),
                ),
                const Spacer(),
                _ConstellationAnimation(accent: theme.colors.accentPrimary),
                const Spacer(),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(36),
                    ),
                    backgroundColor: theme.colors.accentPrimary.withOpacity(0.9),
                  ),
                  child: Text(
                    'Begin Your Spark Ritual',
                    style: theme.typography.microcopy.copyWith(
                      color: Colors.black,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConstellationAnimation extends StatefulWidget {
  const _ConstellationAnimation({required this.accent});

  final Color accent;

  @override
  State<_ConstellationAnimation> createState() => _ConstellationAnimationState();
}

class _ConstellationAnimationState extends State<_ConstellationAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ConstellationPainter(
              progress: _controller.value,
              accent: widget.accent,
            ),
          );
        },
      ),
    );
  }
}

class _ConstellationPainter extends CustomPainter {
  _ConstellationPainter({required this.progress, required this.accent});

  final double progress;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = accent.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final glowPaint = Paint()
      ..color = accent.withOpacity(0.12)
      ..style = PaintingStyle.fill;

    final nodes = List.generate(6, (index) {
      final angle = (progress * 2 * math.pi) + (index * math.pi / 3);
      final radius = 68 + 16 * index;
      return Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
    });

    for (final node in nodes) {
      canvas.drawCircle(node, 12, glowPaint);
      canvas.drawCircle(node, 3, paint);
    }

    for (var i = 0; i < nodes.length; i++) {
      final next = nodes[(i + 1) % nodes.length];
      canvas.drawLine(nodes[i], next, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConstellationPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
