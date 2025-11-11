import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme.dart';

class PersonaSetupScreen extends ConsumerWidget {
  const PersonaSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    final personas = [
      _Persona(
        name: 'Night Owl Creator',
        description: 'Finds sparks in the quiet corners past midnight.',
        gradient: [
          theme.colors.sparkHighlight.withOpacity(0.7),
          theme.colors.accentWarm.withOpacity(0.6),
        ],
      ),
      _Persona(
        name: 'Studio Storyteller',
        description: 'Threads audio, visuals, and words into vivid tapestries.',
        gradient: [
          theme.colors.accentSecondary.withOpacity(0.7),
          theme.colors.accentPrimary.withOpacity(0.7),
        ],
      ),
      _Persona(
        name: 'Momentum Maker',
        description: 'Captures sparks on the go, thrives on quick rituals.',
        gradient: [
          theme.colors.accentWarm.withOpacity(0.7),
          theme.colors.accentPrimary.withOpacity(0.6),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Your Vibe'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colors.backgroundCanvas,
              theme.colors.backgroundSurface,
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: ListView.builder(
          itemCount: personas.length,
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 48),
          itemBuilder: (context, index) {
            final persona = personas[index];
            return _PersonaCard(theme: theme, persona: persona);
          },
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
          child: const Text('Continue'),
        ),
      ),
    );
  }
}

class _PersonaCard extends StatelessWidget {
  const _PersonaCard({
    required this.theme,
    required this.persona,
  });

  final AppThemeBundle theme;
  final _Persona persona;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: persona.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: persona.gradient.last.withOpacity(0.2),
            blurRadius: 30,
            spreadRadius: -6,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -40,
            right: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.constellation_rounded,
                        color: Colors.white.withOpacity(0.8)),
                    const SizedBox(width: 12),
                    Text(
                      persona.name,
                      style: theme.typography.body.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.radio_button_checked,
                        color: Colors.white, size: 20),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  persona.description,
                  style: theme.typography.caption.copyWith(
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.music_note_rounded,
                          color: theme.colors.accentPrimary, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Ambient soundtrack tuned',
                        style: theme.typography.microcopy.copyWith(
                          color: Colors.white.withOpacity(0.85),
                        ),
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

class _Persona {
  _Persona({
    required this.name,
    required this.description,
    required this.gradient,
  });

  final String name;
  final String description;
  final List<Color> gradient;
}
