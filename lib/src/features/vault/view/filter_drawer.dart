import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class FilterDrawer extends ConsumerWidget {
  const FilterDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return Drawer(
      backgroundColor: theme.colors.backgroundSurface.withOpacity(0.98),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Filters',
                style: theme.typography.title.copyWith(
                  color: theme.colors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              _FilterSection(
                theme: theme,
                title: 'Mood',
                chips: [
                  _FilterChipData('Calm'),
                  _FilterChipData('Euphoric'),
                  _FilterChipData('Reflective'),
                  _FilterChipData('Curious'),
                ],
              ),
              _FilterSection(
                theme: theme,
                title: 'Modality',
                chips: [
                  _FilterChipData('Text'),
                  _FilterChipData('Audio'),
                  _FilterChipData('Photo'),
                  _FilterChipData('Video'),
                ],
              ),
              _FilterSection(
                theme: theme,
                title: 'Collaborators',
                chips: [
                  _FilterChipData('Solo'),
                  _FilterChipData('Team Lab'),
                ],
              ),
              const Spacer(),
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  backgroundColor: theme.colors.accentPrimary,
                  foregroundColor: Colors.black,
                ),
                child: const Text('Apply filters'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.theme,
    required this.title,
    required this.chips,
  });

  final AppThemeBundle theme;
  final String title;
  final List<_FilterChipData> chips;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.typography.microcopy.copyWith(
              color: theme.colors.textMuted,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children:
                chips.map((chip) => _FilterChip(theme: theme, data: chip)).toList(),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatefulWidget {
  const _FilterChip({required this.theme, required this.data});

  final AppThemeBundle theme;
  final _FilterChipData data;

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _selected = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _selected = !_selected),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: _selected
              ? widget.theme.colors.accentPrimary.withOpacity(0.25)
              : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: _selected
                ? widget.theme.colors.accentPrimary
                : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Text(
          widget.data.label,
          style: widget.theme.typography.caption.copyWith(
            color: _selected ? widget.theme.colors.accentPrimary : Colors.white70,
          ),
        ),
      ),
    );
  }
}

class _FilterChipData {
  const _FilterChipData(this.label);

  final String label;
}
