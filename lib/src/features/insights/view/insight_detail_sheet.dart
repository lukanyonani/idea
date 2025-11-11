import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class InsightDetailSheet extends ConsumerWidget {
  const InsightDetailSheet({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    final details = [
      (
        title: 'Thread Bridge Suggestion',
        description:
            'Tie your Tuesday audio vent to the Studio Thread with a poetic summary to maintain emotional context.',
      ),
      (
        title: 'Momentum Sprint',
        description:
            'Tomorrow morning holds high energy. Set a 25-minute sprint to capture fresh sparks before noon.',
      ),
      (
        title: 'Collaboration Reflection',
        description:
            'Ava’s commentary brought a warm hue to your latest thread. Ask for a mood board reaction.',
      ),
    ];

    final detail = details[index];

    return Container(
      decoration: BoxDecoration(
        color: theme.colors.backgroundSurface.withOpacity(0.95),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(color: Colors.white12),
      ),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            detail.title,
            style: theme.typography.body.copyWith(
              color: theme.colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            detail.description,
            style: theme.typography.microcopy.copyWith(
              color: theme.colors.textMuted,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white.withOpacity(0.04),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_awesome_rounded,
                    color: theme.colors.accentPrimary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Compare to last week',
                    style: theme.typography.microcopy.copyWith(
                      color: theme.colors.textPrimary,
                    ),
                  ),
                ),
                Switch(
                  value: true,
                  onChanged: (_) {},
                  activeColor: theme.colors.accentPrimary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              backgroundColor: theme.colors.accentPrimary,
              foregroundColor: Colors.black,
            ),
            child: const Text('Add to ritual'),
          ),
        ],
      ),
    );
  }
}
