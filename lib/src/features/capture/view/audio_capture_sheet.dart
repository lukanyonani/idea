import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class AudioCaptureSheet extends ConsumerStatefulWidget {
  const AudioCaptureSheet({super.key});

  @override
  ConsumerState<AudioCaptureSheet> createState() => _AudioCaptureSheetState();
}

class _AudioCaptureSheetState extends ConsumerState<AudioCaptureSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<double> _waveHeights = List.generate(32, (_) => 0.0);
  bool _isRecording = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..addListener(_animateWaveform);
    _controller.repeat();
  }

  void _animateWaveform() {
    setState(() {
      for (var i = 0; i < _waveHeights.length; i++) {
        final phase = (_controller.value * 2 * math.pi) + (i * 0.45);
        _waveHeights[i] = 30 + 22 * math.sin(phase);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);

    return Container(
      height: 480,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 36),
      decoration: BoxDecoration(
        color: theme.colors.backgroundSurface.withOpacity(0.96),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
        border: Border.all(
          color: theme.colors.accentPrimary.withOpacity(0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _isRecording ? 'Listening…' : 'Paused',
                style: theme.typography.microcopy.copyWith(
                  color: theme.colors.textMuted,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: theme.colors.accentPrimary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '00:42',
                  style: theme.typography.microcopy.copyWith(
                    color: theme.colors.accentPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    theme.colors.backgroundCanvas.withOpacity(0.8),
                    theme.colors.backgroundSurface.withOpacity(0.8),
                  ],
                ),
                border: Border.all(color: Colors.white12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
              child: CustomPaint(
                painter: _WaveformPainter(
                  heights: _waveHeights,
                  accent: theme.colors.accentPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.02),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.graphic_eq_rounded,
                    color: theme.colors.accentSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Live transcription weaving below. Double tap to flag an insight.',
                    style: theme.typography.microcopy.copyWith(
                      color: theme.colors.textMuted,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.auto_fix_high_rounded,
                    color: theme.colors.accentPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: GestureDetector(
              onLongPressStart: (_) => setState(() => _isRecording = true),
              onLongPressEnd: (_) => setState(() => _isRecording = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                width: _isRecording ? 120 : 96,
                height: _isRecording ? 120 : 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      theme.colors.accentPrimary,
                      theme.colors.accentWarm,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colors.accentPrimary.withOpacity(
                        _isRecording ? 0.5 : 0.2,
                      ),
                      blurRadius: _isRecording ? 28 : 12,
                    ),
                  ],
                ),
                child: Icon(
                  _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                  color: Colors.black,
                  size: 36,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({required this.heights, required this.accent});

  final List<double> heights;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4;

    final gap = size.width / heights.length;

    for (var i = 0; i < heights.length; i++) {
      final x = gap * i;
      final y = heights[i].clamp(16, size.height / 2);
      canvas.drawLine(
        Offset(x, size.height / 2 - y / 2),
        Offset(x, size.height / 2 + y / 2),
        paint..color = accent.withOpacity(0.3 + (i / heights.length) * 0.5),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return !listEquals(oldDelegate.heights, heights);
  }
}
