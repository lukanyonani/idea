import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class PrivacyCenterScreen extends ConsumerWidget {
  const PrivacyCenterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    final timeline = [
      ('Today', 'Synced 4 sparks to encrypted vault.'),
      ('Nov 10', 'Shared thread “Pitch Deck” with Ava.'),
      ('Nov 07', 'Exported PDF summary to your email.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Center')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: [
                  theme.colors.accentPrimary.withOpacity(0.2),
                  theme.colors.backgroundSurface.withOpacity(0.8),
                ],
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.lock_rounded, color: theme.colors.accentPrimary),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'We encrypt every spark with AES-256. Tap “watch encryption” to see the shimmer.',
                    style: theme.typography.microcopy.copyWith(
                      color: theme.colors.textPrimary,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.visibility_rounded, color: Colors.white54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Activity timeline',
            style: theme.typography.microcopy.copyWith(
              color: theme.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...timeline.map(
            (item) => ListTile(
              leading: Icon(Icons.check_circle_rounded,
                  color: theme.colors.accentPrimary),
              title: Text(
                item.$1,
                style: theme.typography.body.copyWith(
                  color: theme.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                item.$2,
                style: theme.typography.caption.copyWith(
                  color: theme.colors.textMuted,
                ),
              ),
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
            child: const Text('Request data export'),
          ),
        ],
      ),
    );
  }
}
