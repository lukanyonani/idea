import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class MoodLabScreen extends ConsumerStatefulWidget {
  const MoodLabScreen({super.key});

  @override
  ConsumerState<MoodLabScreen> createState() => _MoodLabScreenState();
}

class _MoodLabScreenState extends ConsumerState<MoodLabScreen> {
  double _animationIntensity = 0.6;
  double _audioLevel = 0.4;
  double _hue = 180;

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);

    final accentColor =
        HSVColor.fromAHSV(1, _hue, 0.8, 0.9).toColor().withOpacity(0.9);

    return Scaffold(
      appBar: AppBar(title: const Text('Mood Lab')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  colors: [
                    accentColor.withOpacity(0.4),
                    Colors.black.withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  'Accent preview',
                  style: theme.typography.body.copyWith(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _SliderRow(
              theme: theme,
              label: 'Accent Hue',
              value: _hue,
              max: 360,
              onChanged: (value) => setState(() => _hue = value),
            ),
            _SliderRow(
              theme: theme,
              label: 'Ambient Animation',
              value: _animationIntensity,
              onChanged: (value) => setState(() => _animationIntensity = value),
            ),
            _SliderRow(
              theme: theme,
              label: 'Audio Hum',
              value: _audioLevel,
              onChanged: (value) => setState(() => _audioLevel = value),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: accentColor,
                foregroundColor: Colors.black,
              ),
              child: const Text('Save mood blend'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.theme,
    required this.label,
    required this.value,
    required this.onChanged,
    this.max = 1.0,
  });

  final AppThemeBundle theme;
  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  final double max;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.typography.microcopy.copyWith(
              color: theme.colors.textPrimary,
            ),
          ),
          Slider(
            value: value,
            max: max,
            onChanged: onChanged,
            activeColor: theme.colors.accentPrimary,
          ),
        ],
      ),
    );
  }
}
