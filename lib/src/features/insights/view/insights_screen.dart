import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';
import 'insight_detail_sheet.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
        children: [
          _WeeklyPulseCard(theme: theme),
          const SizedBox(height: 24),
          _InsightSection(
            theme: theme,
            title: 'Idea Evolution',
            child: _TimelineChart(theme: theme),
          ),
          const SizedBox(height: 24),
          _InsightSection(
            theme: theme,
            title: 'Sentiment Stream',
            child: _SentimentGradient(theme: theme),
          ),
          const SizedBox(height: 24),
          _InsightSection(
            theme: theme,
            title: 'Actionable Nudges',
            child: Column(
              children: List.generate(
                3,
                (index) => _NudgeTile(
                  theme: theme,
                  index: index,
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (_) => InsightDetailSheet(index: index),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeeklyPulseCard extends StatelessWidget {
  const _WeeklyPulseCard({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          colors: [
            theme.colors.accentPrimary.withOpacity(0.3),
            theme.colors.backgroundSurface.withOpacity(0.7),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _RadialPulsePainter(color: theme.colors.accentPrimary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weekly Pulse',
                  style: theme.typography.microcopy.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '87%',
                      style: theme.typography.display.copyWith(
                        color: Colors.white,
                        fontSize: 64,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'creative vitality',
                      style: theme.typography.microcopy.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Your curiosity peaked on Tuesday. Momentum is strongest when rituals happen before noon.',
                  style: theme.typography.caption.copyWith(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RadialPulsePainter extends CustomPainter {
  _RadialPulsePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.7, size.height * 0.45);
    final maxRadius = math.min(size.width, size.height) * 0.9;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = color.withOpacity(0.2)
      ..strokeWidth = 2;

    for (var i = 1; i <= 4; i++) {
      canvas.drawCircle(center, maxRadius * (i / 4), paint);
    }

    final gradientPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.3),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: maxRadius / 2));

    canvas.drawCircle(center, maxRadius / 2, gradientPaint);
  }

  @override
  bool shouldRepaint(covariant _RadialPulsePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _InsightSection extends StatelessWidget {
  const _InsightSection({
    required this.theme,
    required this.title,
    required this.child,
  });

  final AppThemeBundle theme;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: theme.colors.backgroundSurface.withOpacity(0.85),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.typography.body.copyWith(
              color: theme.colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _TimelineChart extends StatelessWidget {
  const _TimelineChart({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (index) {
          final value = [40, 52, 66, 90, 70, 62, 80][index];
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Container(
                height: value.toDouble(),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                      theme.colors.accentPrimary,
                      theme.colors.accentPrimary.withOpacity(0.2),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SentimentGradient extends StatelessWidget {
  const _SentimentGradient({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            theme.colors.accentWarm.withOpacity(0.4),
            theme.colors.sparkHighlight.withOpacity(0.4),
            theme.colors.accentPrimary.withOpacity(0.4),
          ],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _SentimentLabel(label: 'Mon', value: 'Soft build'),
          _SentimentLabel(label: 'Thu', value: 'Peak energy'),
          _SentimentLabel(label: 'Sat', value: 'Reflective'),
        ],
      ),
    );
  }
}

class _SentimentLabel extends StatelessWidget {
  const _SentimentLabel({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _NudgeTile extends StatelessWidget {
  const _NudgeTile({
    required this.theme,
    required this.index,
    required this.onTap,
  });

  final AppThemeBundle theme;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Link Tuesday’s audio vent to the Studio Thread.',
      'Set a sprint session for the Momentum Mode tomorrow.',
      'Reflect on collaboration energy shared by Ava.',
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.04),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(Icons.auto_fix_high_rounded,
            color: theme.colors.accentPrimary),
        title: Text(
          titles[index],
          style: theme.typography.microcopy.copyWith(
            color: theme.colors.textPrimary,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.white54),
      ),
    );
  }
}
