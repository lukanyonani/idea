import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class PermissionsScreen extends ConsumerWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final permissions = [
      _PermissionCardData(
        icon: Icons.mic_rounded,
        title: 'Microphone',
        description: 'Hold-to-vent audio sparks with live transcription.',
        accent: theme.colors.accentPrimary,
      ),
      _PermissionCardData(
        icon: Icons.camera_alt_rounded,
        title: 'Camera & Photos',
        description: 'Capture visual sparks with mood overlays and notes.',
        accent: theme.colors.accentSecondary,
      ),
      _PermissionCardData(
        icon: Icons.storage_rounded,
        title: 'Storage',
        description: 'Keep your sparks safe with encrypted local backups.',
        accent: theme.colors.sparkHighlight,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Permission Ritual'),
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
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'We only tap the senses you invite us to. Each permission unlocks a richer capture ritual.',
              style: theme.typography.microcopy.copyWith(
                color: theme.colors.textMuted,
              ),
            ),
            const SizedBox(height: 24),
            ...permissions.map(
              (permission) => _PermissionCard(
                theme: theme,
                data: permission,
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.white.withOpacity(0.04),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  Icon(Icons.lock_outline,
                      color: theme.colors.accentPrimary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Transparent encryption in motion — watch the glow each time data syncs.',
                      style: theme.typography.caption.copyWith(
                        color: theme.colors.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 36),
        child: FilledButton(
          onPressed: () {},
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
            backgroundColor: theme.colors.accentPrimary,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          child: const Text('Enable and Continue'),
        ),
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({required this.theme, required this.data});

  final AppThemeBundle theme;
  final _PermissionCardData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colors.backgroundSurface.withOpacity(0.8),
        border: Border.all(color: data.accent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: data.accent.withOpacity(0.2),
            ),
            child: Icon(data.icon, color: data.accent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: theme.typography.body.copyWith(
                    color: theme.colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.description,
                  style: theme.typography.caption.copyWith(
                    color: theme.colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: true,
            onChanged: (_) {},
            activeColor: data.accent,
          ),
        ],
      ),
    );
  }
}

class _PermissionCardData {
  const _PermissionCardData({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color accent;
}
