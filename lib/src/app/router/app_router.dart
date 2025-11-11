import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/canvas/view/canvas_screen.dart';
import '../../features/capture/view/capture_hub_screen.dart';
import '../../features/insights/view/insights_screen.dart';
import '../../features/settings/view/settings_screen.dart';
import '../../features/vault/view/vault_screen.dart';

final appRouterProvider = Provider<Widget>((ref) {
  return const AppShell();
});

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _currentIndex = 0;

  final _tabs = const [
    _TabItem(
      label: 'Capture',
      icon: Icons.bolt_rounded,
      screen: CaptureHubScreen(),
    ),
    _TabItem(
      label: 'Canvas',
      icon: Icons.hub_outlined,
      screen: CanvasScreen(),
    ),
    _TabItem(
      label: 'Vault',
      icon: Icons.archive_outlined,
      screen: VaultScreen(),
    ),
    _TabItem(
      label: 'Insights',
      icon: Icons.auto_graph_rounded,
      screen: InsightsScreen(),
    ),
    _TabItem(
      label: 'Settings',
      icon: Icons.tune_rounded,
      screen: SettingsScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        child: _tabs[_currentIndex].screen,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        destinations: _tabs
            .map(
              (tab) => NavigationDestination(
                icon: Icon(tab.icon),
                label: tab.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _TabItem {
  const _TabItem({
    required this.label,
    required this.icon,
    required this.screen,
  });

  final String label;
  final IconData icon;
  final Widget screen;
}
