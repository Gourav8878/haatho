// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Marigold and leaf green, the colours of the garlands at the kind of events
/// this app is for. Marigold always means "someone is being asked", green means
/// "someone is helping", chilli red is kept for danger.
abstract final class Hue {
  static const ink = Color(0xFF10211A);
  static const muted = Color(0xFF50645A);
  static const paper = Color(0xFFF2F6F0);
  static const card = Color(0xFFFFFFFF);
  static const line = Color(0xFFD5DED5);

  static const leaf = Color(0xFF0B6B46);
  static const leafSoft = Color(0xFFDDEFE3);
  static const marigold = Color(0xFFF7A90A);
  static const marigoldSoft = Color(0xFFFFF0CB);
  static const marigoldInk = Color(0xFF6B4300);
  static const chilli = Color(0xFFBF2F1B);
  static const chilliSoft = Color(0xFFFBE4DE);

  /// Background of the crowd view.
  static const night = Color(0xFF0C2119);
  static const nightCell = Color(0xFF143026);
  static const nightText = Color(0xFFDDEBE2);
  static const nightMuted = Color(0xFF94AEA1);
  static const dot = Color(0xFF668577);
  static const helper = Color(0xFF45CF8F);
}

abstract final class Type {
  static const _fallback = ['AnekDevanagari', 'AnekGurmukhi'];

  static const base = TextStyle(
    fontFamily: 'Anek',
    fontFamilyFallback: _fallback,
    color: Hue.ink,
    fontSize: 16,
    height: 1.35,
    leadingDistribution: TextLeadingDistribution.even,
  );
  static final display = base.copyWith(
    fontSize: 40,
    height: 1.05,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
  );
  static final title = base.copyWith(
    fontSize: 24,
    height: 1.15,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );
  static final heading = base.copyWith(
    fontSize: 18,
    height: 1.25,
    fontWeight: FontWeight.w700,
  );
  static final strong = base.copyWith(fontWeight: FontWeight.w600);
  static final small = base.copyWith(fontSize: 14, height: 1.35);
  static final smallMuted = small.copyWith(color: Hue.muted);
}

ThemeData buildTheme() {
  const scheme = ColorScheme.light(
    primary: Hue.leaf,
    onPrimary: Colors.white,
    secondary: Hue.marigold,
    onSecondary: Hue.ink,
    error: Hue.chilli,
    surface: Hue.card,
    onSurface: Hue.ink,
    outline: Hue.line,
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
  final label = Type.strong.copyWith(height: 1.2);
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: c, width: w),
  );

  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: Hue.paper,
    fontFamily: 'Anek',
    fontFamilyFallback: Type._fallback,
    textTheme: TextTheme(
      bodyLarge: Type.base,
      bodyMedium: Type.base,
      bodySmall: Type.small,
      titleMedium: Type.heading,
      titleLarge: Type.title,
      labelLarge: label,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 50),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: shape,
        textStyle: label,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 50),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        foregroundColor: Hue.ink,
        backgroundColor: Hue.card,
        side: const BorderSide(color: Color(0xFFA9B9AE)),
        shape: shape,
        textStyle: label,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(48, 44),
        foregroundColor: Hue.leaf,
        shape: shape,
        textStyle: label,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Hue.card,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: border(const Color(0xFFA9B9AE)),
      enabledBorder: border(const Color(0xFFA9B9AE)),
      focusedBorder: border(Hue.leaf, 2),
      errorBorder: border(Hue.chilli),
      focusedErrorBorder: border(Hue.chilli, 2),
      labelStyle: Type.base.copyWith(color: Hue.muted),
      hintStyle: Type.base.copyWith(color: const Color(0xFF6C7F75)),
      errorStyle: Type.small.copyWith(color: Hue.chilli),
      errorMaxLines: 3,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: Hue.card,
      selectedColor: Hue.leaf,
      side: const BorderSide(color: Color(0xFFA9B9AE)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      labelStyle: Type.small,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      showCheckmark: false,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Hue.paper,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Hue.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titleTextStyle: Type.title,
      contentTextStyle: Type.base,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Hue.ink,
      contentTextStyle: Type.base.copyWith(color: Colors.white),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
