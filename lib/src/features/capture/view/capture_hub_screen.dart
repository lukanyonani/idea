import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';
import '../../../app/widgets/spark_orbit_button.dart';
import 'text_capture_sheet.dart';
import 'audio_capture_sheet.dart';
import 'media_capture_overlay.dart';

class CaptureHubScreen extends ConsumerWidget {
  const CaptureHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          _AnimatedBackdrop(colorScheme: theme.colors),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Spark Capture Hub',
                    style: theme.typography.title.copyWith(
                      color: theme.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Hold to vent, tap to jot. Swipe to choose your medium.',
                    style: theme.typography.microcopy.copyWith(
                      color: theme.colors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Center(
                      child: SparkOrbitButton(
                        onTextTap: () => _openTextCapture(context),
                        onAudioTap: () => _openAudioCapture(context),
                        onPhotoTap: () => _openMediaCapture(context, CaptureMode.photo),
                        onVideoTap: () => _openMediaCapture(context, CaptureMode.video),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _OrbitLegend(theme: theme),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openTextCapture(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const TextCaptureSheet(),
    );
  }

  void _openAudioCapture(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AudioCaptureSheet(),
    );
  }

  void _openMediaCapture(BuildContext context, CaptureMode mode) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (context, _, __) {
          return MediaCaptureOverlay(mode: mode);
        },
      ),
    );
  }
}

class _AnimatedBackdrop extends StatefulWidget {
  const _AnimatedBackdrop({required this.colorScheme});

  final AppColorScheme colorScheme;

  @override
  State<_AnimatedBackdrop> createState() => _AnimatedBackdropState();
}

class _AnimatedBackdropState extends State<_AnimatedBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _CaptureBackdropPainter(
            progress: _controller.value,
            colors: widget.colorScheme,
          ),
          child: Container(),
        );
      },
    );
  }
}

class _CaptureBackdropPainter extends CustomPainter {
  _CaptureBackdropPainter({
    required this.progress,
    required this.colors,
  });

  final double progress;
  final AppColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()
      ..shader = LinearGradient(
        colors: [
          colors.backgroundCanvas,
          colors.backgroundSurface.withOpacity(0.6),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, background);

    final ripplePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          colors.accentPrimary.withOpacity(0.24),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size.width / 2, size.height * 0.6),
        radius: size.width * 0.6,
      ));

    final radius = (0.45 + 0.05 * math.sin(progress * 2 * math.pi)) * size.width;
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.6),
      radius,
      ripplePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CaptureBackdropPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _OrbitLegend extends StatelessWidget {
  const _OrbitLegend({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    final items = [
      _LegendItem(
        icon: Icons.edit_rounded,
        label: 'Swipe up to spark a text drift.',
      ),
      _LegendItem(
        icon: Icons.mic_rounded,
        label: 'Swipe down to pour your voice.',
      ),
      _LegendItem(
        icon: Icons.camera_alt_rounded,
        label: 'Swipe left to frame a moment.',
      ),
      _LegendItem(
        icon: Icons.videocam_rounded,
        label: 'Swipe right to capture motion.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(item.icon, color: theme.colors.accentPrimary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.label,
                      style: theme.typography.microcopy.copyWith(
                        color: theme.colors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _LegendItem {
  const _LegendItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

enum CaptureMode { photo, video }
