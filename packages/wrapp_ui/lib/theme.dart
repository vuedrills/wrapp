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
    primary: Color(0xFF3D3AB8),
    onPrimary: Color(0xFFFFFFFF),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFF4F4F9),
    surfaceMuted: Color(0xFFE9E9F2),
    text: Color(0xFF16161F),
    textSecondary: Color(0xFF50516A),
    border: Color(0xFF77788F),
    success: Color(0xFF0F5F32),
    successBackground: Color(0xFFDDF1E4),
    warning: Color(0xFF7A4800),
    warningBackground: Color(0xFFFCEDD0),
    error: Color(0xFFA8201A),
    errorBackground: Color(0xFFFBE5E3),
    cardFace: Color(0xFF232150),
  );

  static const dark = AppColors(
    primary: Color(0xFFB6B4FF),
    onPrimary: Color(0xFF15133F),
    background: Color(0xFF101017),
    surface: Color(0xFF1B1B26),
    surfaceMuted: Color(0xFF272735),
    text: Color(0xFFF2F2F8),
    textSecondary: Color(0xFFB9BACD),
    border: Color(0xFF8688A3),
    success: Color(0xFF84DDA7),
    successBackground: Color(0xFF123222),
    warning: Color(0xFFF5C573),
    warningBackground: Color(0xFF3A2B0C),
    error: Color(0xFFFFB4AB),
    errorBackground: Color(0xFF44201E),
    cardFace: Color(0xFF2E2B66),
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
