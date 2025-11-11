import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class TextCaptureSheet extends ConsumerStatefulWidget {
  const TextCaptureSheet({super.key});

  @override
  ConsumerState<TextCaptureSheet> createState() => _TextCaptureSheetState();
}

class _TextCaptureSheetState extends ConsumerState<TextCaptureSheet> {
  final _controller = TextEditingController();
  int _wordCount = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateWordCount);
  }

  void _updateWordCount() {
    final text = _controller.text.trim();
    setState(() {
      _wordCount = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
    });
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_updateWordCount)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 36),
        decoration: BoxDecoration(
          color: theme.colors.backgroundSurface.withOpacity(0.95),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
              color: theme.colors.accentPrimary.withOpacity(0.25),
              blurRadius: 32,
              offset: const Offset(0, -12),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 4,
              width: 48,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Spill your idea…',
                style: theme.typography.microcopy.copyWith(
                  color: theme.colors.textMuted,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  colors: [
                    theme.colors.backgroundCanvas,
                    theme.colors.backgroundCanvas.withOpacity(0.7),
                  ],
                ),
                border: Border.all(
                  color: theme.colors.accentPrimary.withOpacity(0.2),
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colors.accentPrimary.withOpacity(
                      (_wordCount / 200).clamp(0.08, 0.28),
                    ),
                    blurRadius: 36,
                    spreadRadius: -18,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(24),
              child: TextField(
                controller: _controller,
                maxLines: 8,
                style: theme.typography.body.copyWith(
                  color: theme.colors.textPrimary,
                ),
                decoration: const InputDecoration.collapsed(
                  hintText: 'Let it pour…',
                  hintStyle: TextStyle(color: Colors.white38),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: const [
                _PredictiveTag(label: '#moment'),
                _PredictiveTag(label: '#ideaSeed'),
                _PredictiveTag(label: '#shareLater'),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Icon(Icons.autorenew_rounded,
                    color: theme.colors.accentPrimary, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Autosave weaving in real time.',
                    style: theme.typography.microcopy.copyWith(
                      color: theme.colors.textMuted,
                    ),
                  ),
                ),
                Text(
                  '$_wordCount words',
                  style: theme.typography.microcopy.copyWith(
                    color: theme.colors.accentSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.bolt_rounded),
              label: const Text('Thread it'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: theme.colors.accentPrimary,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PredictiveTag extends StatelessWidget {
  const _PredictiveTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
            letterSpacing: 0.4,
          ),
        ),
      ),
    );
  }
}
