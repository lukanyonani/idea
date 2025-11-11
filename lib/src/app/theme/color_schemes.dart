import 'package:flutter/material.dart';

class AppColorScheme {
  const AppColorScheme({
    required this.backgroundCanvas,
    required this.backgroundSurface,
    required this.accentPrimary,
    required this.accentSecondary,
    required this.accentWarm,
    required this.textPrimary,
    required this.textMuted,
    required this.sparkHighlight,
  });

  final Color backgroundCanvas;
  final Color backgroundSurface;
  final Color accentPrimary;
  final Color accentSecondary;
  final Color accentWarm;
  final Color textPrimary;
  final Color textMuted;
  final Color sparkHighlight;

  AppColorScheme copyWith({
    Color? backgroundCanvas,
    Color? backgroundSurface,
    Color? accentPrimary,
    Color? accentSecondary,
    Color? accentWarm,
    Color? textPrimary,
    Color? textMuted,
    Color? sparkHighlight,
  }) {
    return AppColorScheme(
      backgroundCanvas: backgroundCanvas ?? this.backgroundCanvas,
      backgroundSurface: backgroundSurface ?? this.backgroundSurface,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentWarm: accentWarm ?? this.accentWarm,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
      sparkHighlight: sparkHighlight ?? this.sparkHighlight,
    );
  }
}

final AppColorScheme defaultColorScheme = AppColorScheme(
  backgroundCanvas: const Color(0xFF101114),
  backgroundSurface: const Color(0xFF16171C),
  accentPrimary: const Color(0xFF35F0D0),
  accentSecondary: const Color(0xFF4CC4FF),
  accentWarm: const Color(0xFFFF4F9E),
  textPrimary: const Color(0xFFE6E8EC),
  textMuted: const Color(0xFF8A8C94),
  sparkHighlight: const Color(0xFF9E7BFF),
);
