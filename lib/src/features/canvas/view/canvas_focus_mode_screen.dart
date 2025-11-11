import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class CanvasFocusModeScreen extends ConsumerWidget {
  const CanvasFocusModeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus Mode'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.2),
            radius: 1.2,
            colors: [
              theme.colors.backgroundCanvas,
              theme.colors.backgroundSurface,
            ],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 48),
            Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    theme.colors.accentPrimary.withOpacity(0.6),
                    theme.colors.accentPrimary.withOpacity(0.1),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colors.accentPrimary.withOpacity(0.3),
                    blurRadius: 36,
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.4),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_fix_high,
                            color: theme.colors.accentPrimary, size: 36),
                        const SizedBox(height: 12),
                        Text(
                          'Pitch Deck Spark',
                          style: theme.typography.body.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Linked to 5 moments',
                          style: theme.typography.caption.copyWith(
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _FocusAction(icon: Icons.link_rounded, label: 'Link'),
                  _FocusAction(icon: Icons.auto_awesome, label: 'Reflect'),
                  _FocusAction(icon: Icons.alarm_rounded, label: 'Remind'),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Expanded(
              child: Container(
                margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  color: theme.colors.backgroundSurface.withOpacity(0.85),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Captured Threads',
                      style: theme.typography.microcopy.copyWith(
                        color: theme.colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView(
                        children: [
                          _ThreadSnippet(
                            theme: theme,
                            title: 'Voice memo highlight',
                            subtitle: '“Investors respond to momentum. Anchor it.”',
                          ),
                          _ThreadSnippet(
                            theme: theme,
                            title: 'Mood snapshot',
                            subtitle: 'Photo from the co-working lab — annotate energy.',
                          ),
                          _ThreadSnippet(
                            theme: theme,
                            title: 'Text reflection',
                            subtitle: 'Summarize Tuesday’s breakthrough.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FocusAction extends StatelessWidget {
  const _FocusAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DecoratedBox(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white12,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Icon(icon, color: Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

class _ThreadSnippet extends StatelessWidget {
  const _ThreadSnippet({
    required this.theme,
    required this.title,
    required this.subtitle,
  });

  final AppThemeBundle theme;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.03),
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
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: theme.typography.caption.copyWith(
              color: theme.colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
