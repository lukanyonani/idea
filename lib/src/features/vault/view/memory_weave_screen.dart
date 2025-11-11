import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class MemoryWeaveScreen extends ConsumerWidget {
  const MemoryWeaveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Weave'),
      ),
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
        child: PageView.builder(
          itemCount: 3,
          controller: PageController(viewportFraction: 0.85),
          itemBuilder: (context, index) {
            return _MemoryCard(theme: theme, index: index);
          },
        ),
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  const _MemoryCard({required this.theme, required this.index});

  final AppThemeBundle theme;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = [
      [theme.colors.accentPrimary, theme.colors.accentSecondary],
      [theme.colors.accentWarm, theme.colors.sparkHighlight],
      [theme.colors.sparkHighlight, theme.colors.accentPrimary],
    ][index % 3];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(
            colors: [
              colors.first.withOpacity(0.25),
              colors.last.withOpacity(0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [
                            colors.first.withOpacity(0.6),
                            Colors.black.withOpacity(0.6),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(color: Colors.white.withOpacity(0.08)),
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Highlight ${index + 1}',
                            style: theme.typography.title.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '“Your curiosity peaked on Tuesday — revisit the voice spark to deepen the insight.”',
                    style: theme.typography.body.copyWith(
                      color: theme.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.auto_fix_high_rounded,
                          color: theme.colors.accentPrimary),
                      const SizedBox(width: 8),
                      Text(
                        'AI Summary',
                        style: theme.typography.caption.copyWith(
                          color: theme.colors.textMuted,
                        ),
                      ),
                      const Spacer(),
                      FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: theme.colors.accentPrimary,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('Open Thread'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
