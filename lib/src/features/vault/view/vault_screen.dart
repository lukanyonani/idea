import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';
import 'filter_drawer.dart';
import 'memory_weave_screen.dart';

class VaultScreen extends ConsumerStatefulWidget {
  const VaultScreen({super.key});

  @override
  ConsumerState<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends ConsumerState<VaultScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text('Vault'),
        leading: IconButton(
          icon: const Icon(Icons.tune_rounded),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome_mosaic_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const MemoryWeaveScreen(),
                ),
              );
            },
          ),
        ],
      ),
      drawer: const FilterDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colors.backgroundCanvas,
              theme.colors.backgroundSurface,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 100),
          itemCount: 12,
          itemBuilder: (context, index) {
            return _VaultCard(
              theme: theme,
              index: index,
              date: 'Nov ${12 - index}',
              mood: index.isEven ? 'Calm' : 'Euphoric',
            );
          },
        ),
      ),
    );
  }
}

class _VaultCard extends StatelessWidget {
  const _VaultCard({
    required this.theme,
    required this.index,
    required this.date,
    required this.mood,
  });

  final AppThemeBundle theme;
  final int index;
  final String date;
  final String mood;

  @override
  Widget build(BuildContext context) {
    final primaryColor =
        index.isEven ? theme.colors.accentPrimary : theme.colors.accentWarm;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colors.backgroundSurface.withOpacity(0.75),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [primaryColor.withOpacity(0.2), Colors.transparent],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        primaryColor.withOpacity(0.5),
                        primaryColor.withOpacity(0.2),
                      ],
                    ),
                  ),
                  child: Icon(
                    index % 3 == 0
                        ? Icons.mic_rounded
                        : index % 3 == 1
                            ? Icons.camera_alt_rounded
                            : Icons.edit_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spark sequence ${index + 1}',
                        style: theme.typography.body.copyWith(
                          color: theme.colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tagged • $mood • $date',
                        style: theme.typography.caption.copyWith(
                          color: theme.colors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _Chip(theme: theme, icon: Icons.bolt, label: 'Spark'),
                          const SizedBox(width: 8),
                          _Chip(
                              theme: theme,
                              icon: Icons.share_rounded,
                              label: 'Share'),
                          const SizedBox(width: 8),
                          _Chip(
                              theme: theme,
                              icon: Icons.auto_awesome_rounded,
                              label: 'Remix'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.theme,
    required this.icon,
    required this.label,
  });

  final AppThemeBundle theme;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.06),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: theme.colors.accentPrimary),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.typography.caption.copyWith(
              color: theme.colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
