import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../theme/theme.dart';

class SparkOrbitButton extends ConsumerStatefulWidget {
  const SparkOrbitButton({
    super.key,
    this.onTextTap,
    this.onAudioTap,
    this.onPhotoTap,
    this.onVideoTap,
  });

  final VoidCallback? onTextTap;
  final VoidCallback? onAudioTap;
  final VoidCallback? onPhotoTap;
  final VoidCallback? onVideoTap;

  @override
  ConsumerState<SparkOrbitButton> createState() => _SparkOrbitButtonState();
}

class _SparkOrbitButtonState extends ConsumerState<SparkOrbitButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);
    return SizedBox(
      width: 280,
      height: 280,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              _buildHalo(theme, _controller.value),
              _buildOrbitIcon(
                icon: Icons.edit_rounded,
                angle: math.pi / 2,
                color: theme.colors.accentSecondary,
                onTap: widget.onTextTap,
              ),
              _buildOrbitIcon(
                icon: Icons.mic_rounded,
                angle: 3 * math.pi / 2,
                color: theme.colors.accentPrimary,
                onTap: widget.onAudioTap,
              ),
              _buildOrbitIcon(
                icon: Icons.camera_alt_rounded,
                angle: 0,
                color: theme.colors.sparkHighlight,
                onTap: widget.onPhotoTap,
              ),
              _buildOrbitIcon(
                icon: Icons.videocam_rounded,
                angle: math.pi,
                color: theme.colors.accentWarm,
                onTap: widget.onVideoTap,
              ),
              _buildCentralButton(theme),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHalo(AppThemeBundle theme, double progress) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            theme.colors.accentPrimary.withOpacity(0.16),
            Colors.transparent,
          ],
        ),
      ),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: theme.colors.accentPrimary.withOpacity(0.3),
          width: 1.5 + math.sin(progress * 2 * math.pi),
        ),
      ),
    );
  }

  Widget _buildOrbitIcon({
    required IconData icon,
    required double angle,
    required Color color,
    VoidCallback? onTap,
  }) {
    final radius = 120.0;
    return Transform.translate(
      offset: Offset(
        radius * math.cos(angle + _controller.value * 2 * math.pi),
        radius * math.sin(angle + _controller.value * 2 * math.pi),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color.withOpacity(0.18),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Icon(icon, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildCentralButton(AppThemeBundle theme) {
    return GestureDetector(
      onTap: widget.onTextTap,
      child: Container(
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              theme.colors.accentPrimary,
              theme.colors.accentWarm.withOpacity(0.9),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: theme.colors.accentPrimary.withOpacity(0.5),
              blurRadius: 48,
              spreadRadius: -12,
            ),
          ],
        ),
        child: Center(
          child: Text(
            'Spark',
            style: theme.typography.title.copyWith(
              color: Colors.black,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    );
  }
}
