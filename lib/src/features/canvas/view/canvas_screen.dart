import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';
import '../../capture/view/thread_builder_screen.dart';
import 'canvas_focus_mode_screen.dart';
import 'mood_map_screen.dart';

class CanvasScreen extends ConsumerStatefulWidget {
  const CanvasScreen({super.key});

  @override
  ConsumerState<CanvasScreen> createState() => _CanvasScreenState();
}

class _CanvasScreenState extends ConsumerState<CanvasScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Canvas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome_motion),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const CanvasFocusModeScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.map_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const MoodMapScreen(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ThreadBuilderScreen(),
            ),
          );
        },
        icon: const Icon(Icons.timeline_rounded),
        label: const Text('Thread builder'),
      ),
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _CanvasBackdropPainter(
                  progress: _controller.value,
                  theme: theme,
                ),
                child: Container(),
              );
            },
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final nodes = _generateNodes(theme, constraints.biggest);
                  return Stack(children: nodes);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _generateNodes(AppThemeBundle theme, Size size) {
    final positions = [
      const Offset(0.1, 0.2),
      const Offset(0.4, 0.35),
      const Offset(0.7, 0.25),
      const Offset(0.25, 0.6),
      const Offset(0.6, 0.7),
      const Offset(0.8, 0.5),
    ];

    final connections = [
      {0, 1},
      {1, 2},
      {1, 3},
      {3, 4},
      {4, 5},
    ];

    final nodeWidgets = <Widget>[];
    for (var i = 0; i < positions.length; i++) {
      final pos = positions[i];
      nodeWidgets.add(
        Positioned(
          left: pos.dx * size.width,
          top: pos.dy * size.height,
          child: _SparkNode(
            label: 'Spark ${i + 1}',
            theme: theme,
            accent: i.isEven ? theme.colors.accentPrimary : theme.colors.sparkHighlight,
          ),
        ),
      );
    }

    nodeWidgets.add(
      Positioned.fill(
        child: IgnorePointer(
          child: CustomPaint(
            painter: _ConnectionPainter(
              positions: positions,
              size: size,
              connections: connections,
              color: theme.colors.accentPrimary.withOpacity(0.4),
            ),
          ),
        ),
      ),
    );

    return nodeWidgets;
  }
}

class _SparkNode extends StatelessWidget {
  const _SparkNode({
    required this.label,
    required this.theme,
    required this.accent,
  });

  final String label;
  final AppThemeBundle theme;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              accent.withOpacity(0.25),
              theme.colors.backgroundSurface.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withOpacity(0.3),
              blurRadius: 28,
              spreadRadius: -16,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bolt_rounded, color: accent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,
                    style: theme.typography.microcopy.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Tap to view captures',
              style: theme.typography.caption.copyWith(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConnectionPainter extends CustomPainter {
  _ConnectionPainter({
    required this.positions,
    required this.size,
    required this.connections,
    required this.color,
  });

  final List<Offset> positions;
  final Size size;
  final List<Set<int>> connections;
  final Color color;

  @override
  void paint(Canvas canvas, Size _) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (final pair in connections) {
      final indices = pair.toList();
      final start = Offset(
        positions[indices[0]].dx * size.width,
        positions[indices[0]].dy * size.height,
      );
      final end = Offset(
        positions[indices[1]].dx * size.width,
        positions[indices[1]].dy * size.height,
      );
      final control1 = Offset(start.dx, (start.dy + end.dy) / 2);
      final control2 = Offset(end.dx, (start.dy + end.dy) / 2);
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(
          control1.dx,
          control1.dy,
          control2.dx,
          control2.dy,
          end.dx,
          end.dy,
        );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConnectionPainter oldDelegate) {
    return oldDelegate.positions != positions;
  }
}

class _CanvasBackdropPainter extends CustomPainter {
  const _CanvasBackdropPainter({
    required this.progress,
    required this.theme,
  });

  final double progress;
  final AppThemeBundle theme;

  @override
  void paint(Canvas canvas, Size size) {
    final starPaint = Paint()..color = Colors.white.withOpacity(0.12);

    for (var i = 0; i < 60; i++) {
      final angle = progress * 2 * math.pi + (i / 60) * 2 * math.pi;
      final radius = (size.width / 2) * (0.3 + (i % 5) * 0.08);
      final offset = Offset(
        size.width / 2 + radius * math.cos(angle),
        size.height / 2 + radius * math.sin(angle),
      );
      canvas.drawCircle(offset, (i % 3).toDouble() + 1.5, starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CanvasBackdropPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
