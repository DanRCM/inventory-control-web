import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KineticLedgerTheme {
  const KineticLedgerTheme._();

  static const Color _background = Color(0xFF0B1326);
  static const Color _surface = Color(0xFF0B1326);
  static const Color _primary = Color(0xFFFFFFFF);
  static const Color _onSurface = Color(0xFFDAE2FD);
  static const Color _onSurfaceVariant = Color(0xFFC4C7C9);
  static const Color _outline = Color(0xFF334155);
  static const Color _surfaceContainer = Color(0xFF171F33);

  static ThemeData get dark {
    final baseTextTheme = GoogleFonts.interTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _background,
      canvasColor: _background,
      colorScheme: ColorScheme.dark(
        surface: _surface,
        primary: _primary,
        onSurface: _onSurface,
        onSurfaceVariant: _onSurfaceVariant,
        outline: _outline,
        surfaceContainerHighest: _surfaceContainer,
      ),
      textTheme: baseTextTheme.copyWith(
        displayMedium: baseTextTheme.displayMedium?.copyWith(
          color: _primary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.02,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          color: _primary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.01,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          color: _primary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(color: _onSurface),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: _onSurface),
        bodySmall: baseTextTheme.bodySmall?.copyWith(color: _onSurfaceVariant),
        // Custom style for numbers/data using JetBrains Mono
        labelLarge: GoogleFonts.jetBrainsMono(
          color: _primary,
          fontWeight: FontWeight.w500,
        ),
      ),
      cardTheme: CardThemeData(
        color: _surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: _outline),
        ),
        elevation: 0,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _primary,
          side: const BorderSide(color: _outline),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 11,
            letterSpacing: 0.05,
          ),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: _primary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Utility to get Data font style
  static TextStyle dataStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? letterSpacing,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize ?? 13,
      color: color ?? _primary,
      fontWeight: fontWeight ?? FontWeight.w500,
      letterSpacing: letterSpacing,
    );
  }
}
