library;

import 'package:flutter/material.dart';

abstract final class Space {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double screen = 20;
}

const double cardRadius = 12;

@immutable
class AppColors {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.text,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.successBackground,
    required this.warning,
    required this.warningBackground,
    required this.error,
    required this.errorBackground,
    required this.cardFace,
  });

  final Color primary, onPrimary, background, surface;
  final Color surfaceMuted, text, textSecondary, border;
  final Color success, successBackground;
  final Color warning, warningBackground;
  final Color error, errorBackground;
  final Color cardFace;

  static const light = AppColors(
    primary: Color(0xFF111111),
    onPrimary: Color(0xFFFFFFFF),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF4F4F4),
    surfaceMuted: Color(0xFFE9E9E9),
    text: Color(0xFF111111),
    textSecondary: Color(0xFF555555),
    border: Color(0xFF767676),
    success: Color(0xFF1B6B30),
    successBackground: Color(0xFFDDF1E4),
    warning: Color(0xFF7A4800),
    warningBackground: Color(0xFFFCEDD0),
    error: Color(0xFFA8201A),
    errorBackground: Color(0xFFFBE5E3),
    cardFace: Color(0xFF1C1C1E),
  );

  static const dark = AppColors(
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF111111),
    background: Color(0xFF0E0E0E),
    surface: Color(0xFF1A1A1A),
    surfaceMuted: Color(0xFF262626),
    text: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFB5B5B5),
    border: Color(0xFF8A8A8A),
    success: Color(0xFF6FD08C),
    successBackground: Color(0xFF14301F),
    warning: Color(0xFFF5C573),
    warningBackground: Color(0xFF3A2B0C),
    error: Color(0xFFFFB4AB),
    errorBackground: Color(0xFF44201E),
    cardFace: Color(0xFF333333),
  );
}

extension AppContext on BuildContext {
  AppColors get colors => Theme.of(this).brightness == Brightness.light
      ? AppColors.light
      : AppColors.dark;

  TextTheme get text => Theme.of(this).textTheme;

  TextStyle get muted => text.bodySmall!.copyWith(color: colors.textSecondary);
}

TextStyle _style(double size, double line, FontWeight weight) => TextStyle(
  fontSize: size,
  height: line / size,
  fontWeight: weight,
  letterSpacing: 0,
);

ThemeData appTheme(Brightness brightness) {
  final c = brightness == Brightness.light ? AppColors.light : AppColors.dark;
  const stadium = StadiumBorder();
  const buttonSize = Size(64, 52);

  return ThemeData(
    brightness: brightness,
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: c.background,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.primary,
      onSecondary: c.onPrimary,
      error: c.error,
      onError: c.onPrimary,
      surface: c.background,
      onSurface: c.text,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerHighest: c.surfaceMuted,
      outline: c.border,
      secondaryContainer: c.surfaceMuted,
      onSecondaryContainer: c.primary,
    ),
    textTheme: TextTheme(
      headlineLarge: _style(32, 40, FontWeight.w600),
      titleLarge: _style(22, 28, FontWeight.w600),
      titleMedium: _style(17, 24, FontWeight.w500),
      bodyLarge: _style(15, 22, FontWeight.w400),
      bodyMedium: _style(15, 22, FontWeight.w400),
      bodySmall: _style(13, 18, FontWeight.w400),
      labelLarge: _style(15, 20, FontWeight.w600),
    ).apply(bodyColor: c.text, displayColor: c.text),
    appBarTheme: AppBarTheme(
      backgroundColor: c.background,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: _style(
        17,
        24,
        FontWeight.w500,
      ).copyWith(fontFamily: 'Poppins', color: c.text),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: buttonSize, shape: stadium),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        shape: stadium,
        side: BorderSide(color: c.primary),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.background,
      surfaceTintColor: Colors.transparent,
    ),
  );
}
