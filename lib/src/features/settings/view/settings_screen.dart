import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';
import 'mood_lab_screen.dart';
import 'privacy_center_screen.dart';
import 'settings_focus_mode_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
        children: [
          _SettingsCard(
            theme: theme,
            icon: Icons.palette_rounded,
            title: 'Mood Lab',
            subtitle: 'Tune accents, ambient animation, and sonic hum.',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const MoodLabScreen(),
                ),
              );
            },
          ),
          _SettingsCard(
            theme: theme,
            icon: Icons.center_focus_strong_rounded,
            title: 'Focus Modes',
            subtitle: 'Switch between Zen, Studio, and Sprint rituals.',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SettingsFocusModeScreen(),
                ),
              );
            },
          ),
          _SettingsCard(
            theme: theme,
            icon: Icons.lock_rounded,
            title: 'Privacy Center',
            subtitle: 'Transparency, encryption, and data storytelling.',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PrivacyCenterScreen(),
                ),
              );
            },
          ),
          _SettingsToggle(theme: theme, title: 'Reduce Motion', value: false),
          _SettingsToggle(theme: theme, title: 'Ambient Soundscape', value: true),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.theme,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final AppThemeBundle theme;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colors.backgroundSurface.withOpacity(0.85),
        border: Border.all(color: Colors.white12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: theme.colors.accentPrimary.withOpacity(0.12),
          ),
          child: Icon(icon, color: theme.colors.accentPrimary),
        ),
        title: Text(
          title,
          style: theme.typography.body.copyWith(
            color: theme.colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.typography.caption.copyWith(
            color: theme.colors.textMuted,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.white54),
      ),
    );
  }
}

class _SettingsToggle extends StatefulWidget {
  const _SettingsToggle({
    required this.theme,
    required this.title,
    required this.value,
  });

  final AppThemeBundle theme;
  final String title;
  final bool value;

  @override
  State<_SettingsToggle> createState() => _SettingsToggleState();
}

class _SettingsToggleState extends State<_SettingsToggle> {
  late bool _value = widget.value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.04),
      ),
      child: Row(
        children: [
          Text(
            widget.title,
            style: widget.theme.typography.microcopy.copyWith(
              color: widget.theme.colors.textPrimary,
            ),
          ),
          const Spacer(),
          Switch(
            value: _value,
            onChanged: (value) => setState(() => _value = value),
            activeColor: widget.theme.colors.accentPrimary,
          ),
        ],
      ),
    );
  }
}
