import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class ThreadBuilderScreen extends ConsumerWidget {
  const ThreadBuilderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final items = List.generate(
      5,
      (index) => _ThreadItem(
        title: 'Spark snippet ${index + 1}',
        subtitle: 'Combined reflection and media cue.',
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thread Builder'),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Summarize',
              style: theme.typography.microcopy.copyWith(
                color: theme.colors.accentPrimary,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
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
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: _ThreadTimelineHeader(theme: theme),
              ),
              Expanded(
                child: ReorderableListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: items.length,
                  onReorder: (oldIndex, newIndex) {},
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _ThreadCard(
                      key: ValueKey(item.title),
                      theme: theme,
                      item: item,
                    );
                  },
                ),
              ),
              _AiSuggestionPanel(theme: theme),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThreadTimelineHeader extends StatelessWidget {
  const _ThreadTimelineHeader({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weave your story',
          style: theme.typography.title.copyWith(
            color: theme.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Drag cards to craft the flow. Pull in sparks across modalities and add connective insights.',
          style: theme.typography.microcopy.copyWith(
            color: theme.colors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _ThreadCard extends StatelessWidget {
  const _ThreadCard({
    super.key,
    required this.theme,
    required this.item,
  });

  final AppThemeBundle theme;
  final _ThreadItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [
            theme.colors.backgroundSurface.withOpacity(0.8),
            theme.colors.backgroundSurface.withOpacity(0.5),
          ],
        ),
        border: Border.all(
          color: theme.colors.accentPrimary.withOpacity(0.1),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                theme.colors.accentSecondary.withOpacity(0.7),
                theme.colors.accentPrimary.withOpacity(0.7),
              ],
            ),
          ),
          child: const Icon(Icons.drag_indicator, color: Colors.black),
        ),
        title: Text(
          item.title,
          style: theme.typography.body.copyWith(
            color: theme.colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            item.subtitle,
            style: theme.typography.microcopy.copyWith(
              color: theme.colors.textMuted,
            ),
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.auto_stories_rounded, color: theme.colors.accentPrimary),
          onPressed: () {},
        ),
      ),
    );
  }
}

class _AiSuggestionPanel extends StatelessWidget {
  const _AiSuggestionPanel({required this.theme});

  final AppThemeBundle theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colors.backgroundSurface.withOpacity(0.9),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome_rounded, color: theme.colors.accentSecondary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI bridge suggestion',
                  style: theme.typography.microcopy.copyWith(
                    color: theme.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '“Transition from the voice note to the photo by highlighting the emotional shift you felt walking into the studio.”',
                  style: theme.typography.caption.copyWith(
                    color: theme.colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: theme.colors.accentPrimary,
              foregroundColor: Colors.black,
            ),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }
}

class _ThreadItem {
  const _ThreadItem({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}
