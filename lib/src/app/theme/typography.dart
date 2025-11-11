import 'package:flutter/material.dart';

class AppTypography {
  const AppTypography({
    required this.display,
    required this.title,
    required this.body,
    required this.caption,
    required this.microcopy,
  });

  final TextStyle display;
  final TextStyle title;
  final TextStyle body;
  final TextStyle caption;
  final TextStyle microcopy;

  TextTheme toTextTheme(Color color) {
    return TextTheme(
      displayLarge: display.copyWith(color: color),
      headlineMedium: title.copyWith(color: color),
      bodyLarge: body.copyWith(color: color),
      bodyMedium: microcopy.copyWith(color: color),
      bodySmall: caption.copyWith(color: color),
    );
  }
}

final AppTypography defaultTypography = AppTypography(
  display: const TextStyle(
    fontFamily: 'NeueMontreal',
    fontWeight: FontWeight.w200,
    letterSpacing: 0.2,
    fontSize: 44,
  ),
  title: const TextStyle(
    fontFamily: 'NeueMontreal',
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
    fontSize: 28,
  ),
  body: const TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    fontSize: 16,
    height: 1.6,
  ),
  caption: const TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    letterSpacing: 0.3,
    fontSize: 12,
  ),
  microcopy: const TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    fontSize: 14,
  ),
);
