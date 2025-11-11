import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class SettingsFocusModeScreen extends ConsumerWidget {
  const SettingsFocusModeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final modes = [
      _FocusModeData(
        name: 'Zen',
        description: 'Minimal UI, gentle glow, no notifications.',
        icon: Icons.self_improvement_rounded,
      ),
      _FocusModeData(
        name: 'Studio',
        description: 'Full controls, access to all capture modalities.',
        icon: Icons.widgets_rounded,
      ),
      _FocusModeData(
        name: 'Sprint',
        description: 'Time-boxed sessions with action nudges.',
        icon: Icons.flash_on_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Focus Modes')),
      body: ListView.builder(
        itemCount: modes.length,
        padding: const EdgeInsets.all(24),
        itemBuilder: (context, index) {
          final mode = modes[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: theme.colors.backgroundSurface.withOpacity(0.85),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                Icon(mode.icon, color: theme.colors.accentPrimary),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mode.name,
                        style: theme.typography.body.copyWith(
                          color: theme.colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        mode.description,
                        style: theme.typography.caption.copyWith(
                          color: theme.colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: index == 1,
                  onChanged: (_) {},
                  activeColor: theme.colors.accentPrimary,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FocusModeData {
  const _FocusModeData({
    required this.name,
    required this.description,
    required this.icon,
  });

  final String name;
  final String description;
  final IconData icon;
}
