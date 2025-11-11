import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'color_schemes.dart';
import 'typography.dart';

class AppThemeBundle {
  const AppThemeBundle({
    required this.light,
    required this.dark,
    required this.colors,
    required this.typography,
  });

  final ThemeData light;
  final ThemeData dark;
  final AppColorScheme colors;
  final AppTypography typography;
}

final appThemeProvider = Provider<AppThemeBundle>((ref) {
  final colorScheme = defaultColorScheme;
  final typography = defaultTypography;

  ThemeData buildTheme({required Brightness brightness}) {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: colorScheme.accentPrimary,
        brightness: brightness,
        primary: colorScheme.accentPrimary,
        secondary: colorScheme.accentSecondary,
        background: colorScheme.backgroundCanvas,
      ),
      scaffoldBackgroundColor: colorScheme.backgroundCanvas,
      useMaterial3: true,
      textTheme: typography.toTextTheme(colorScheme.textPrimary),
      fontFamily: typography.body.fontFamily,
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.backgroundCanvas,
        elevation: 0,
        titleTextStyle: typography.title.copyWith(color: colorScheme.textPrimary),
      ),
      cardTheme: CardTheme(
        color: colorScheme.backgroundSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.backgroundSurface,
        indicatorColor: colorScheme.accentPrimary.withOpacity(0.15),
        labelTextStyle: MaterialStateProperty.all(
          typography.caption.copyWith(color: colorScheme.textPrimary),
        ),
        iconTheme: MaterialStateProperty.all(
          IconThemeData(color: colorScheme.textPrimary),
        ),
      ),
    );
  }

  return AppThemeBundle(
    light: buildTheme(brightness: Brightness.light),
    dark: buildTheme(brightness: Brightness.dark),
    colors: colorScheme,
    typography: typography,
  );
});
