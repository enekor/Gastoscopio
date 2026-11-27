import 'package:flutter/material.dart';
import 'package:cashly/theme/app_theme_variant.dart';
import 'package:cashly/theme/app_glass.dart';

class CustomTheme {
  static ThemeData build(AppThemeVariant variant) {
    return switch (variant) {
      AppThemeVariant.etherealLedger => _ethereal(),
      AppThemeVariant.obsidian => _obsidian(),
      AppThemeVariant.monochromeGlyph => _monochrome(),
    };
  }

  /// Nothing OS 5 "frosted glass" take on the Glyph theme: monochrome
  /// palette, translucent lit-edge panels, Geist for UI text and Space Mono
  /// (dot-matrix feel) reserved for big display numbers and headlines.
  static ThemeData _monochrome() {
    const scheme = ColorScheme.dark(
      primary: Color(0xFFFFFFFF),
      onPrimary: Color(0xFF000000),
      primaryContainer: Color(0xFF2C2C2E),
      onPrimaryContainer: Color(0xFFF2F2F2),
      secondary: Color(0xFFC7C7CC),
      onSecondary: Color(0xFF1C1C1E),
      tertiary: Color(0xFFD71921),
      onTertiary: Color(0xFFFFFFFF),
      surface: Color(0xFF0E0E0F),
      onSurface: Color(0xFFF2F2F2),
      surfaceContainerLowest: Color(0xFF0A0A0B),
      surfaceContainerLow: Color(0xFF161618),
      surfaceContainer: Color(0xFF1C1C1E),
      surfaceContainerHigh: Color(0xFF262628),
      surfaceContainerHighest: Color(0xFF313133),
      onSurfaceVariant: Color(0xFFA1A1A6),
      outline: Color(0xFF3A3A3C),
      outlineVariant: Color(0xFF2A2A2C),
      error: Color(0xFFD71921),
      onError: Color(0xFFFFFFFF),
    );
    const glass = AppGlass.monochromeGlyph;
    final base = _baseFrom(scheme, glass, const Color(0xFF000000));

    const bodyFont = 'Geist';
    const monoFont = 'Space Mono';
    final geist = base.textTheme.apply(fontFamily: bodyFont);
    TextStyle? mono(TextStyle? s) =>
        s?.copyWith(fontFamily: monoFont, letterSpacing: -0.5);
    final textTheme = geist.copyWith(
      displayLarge: mono(geist.displayLarge),
      displayMedium: mono(geist.displayMedium),
      displaySmall: mono(geist.displaySmall),
      headlineLarge: mono(geist.headlineLarge),
      headlineMedium: mono(geist.headlineMedium),
      headlineSmall: mono(geist.headlineSmall),
      titleLarge: geist.titleLarge?.copyWith(letterSpacing: -0.3),
      labelSmall: geist.labelSmall?.copyWith(letterSpacing: 0.8),
    );

    // Frosted surfaces: translucent fills + hairline highlight borders.
    const frostedSheet = Color(0xE6161618); // ~90% opaque smoked glass
    final hairline = BorderSide(color: glass.glassBorder);

    return base.copyWith(
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      cardTheme: base.cardTheme.copyWith(
        color: Color.alphaBlend(glass.glassFill, scheme.surface),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: frostedSheet,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(glass.cardRadius),
          side: hairline,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: frostedSheet,
        modalBackgroundColor: frostedSheet,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(glass.cardRadius)),
          side: hairline,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: frostedSheet,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: hairline,
        ),
      ),
      snackBarTheme: base.snackBarTheme.copyWith(
        backgroundColor: frostedSheet,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(glass.pillRadius),
          side: hairline,
        ),
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        fillColor: glass.glassFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: hairline,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: hairline,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(backgroundColor: glass.glassFill),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFFFFFFF),
        foregroundColor: Color(0xFF000000),
        elevation: 0,
        shape: CircleBorder(),
      ),
    );
  }

  static ThemeData _ethereal() {
    const scheme = ColorScheme.dark(
      primary: Color(0xFF10B981),
      onPrimary: Color(0xFF04231A),
      primaryContainer: Color(0xFF0E3D2E),
      onPrimaryContainer: Color(0xFF6FFBBE),
      secondary: Color(0xFF4EDEA3),
      onSecondary: Color(0xFF00311F),
      surface: Color(0xFF131315),
      onSurface: Color(0xFFE4E2E4),
      surfaceContainerLowest: Color(0xFF0E0E10),
      surfaceContainerLow: Color(0xFF1B1B1D),
      surfaceContainer: Color(0xFF1F1F21),
      surfaceContainerHigh: Color(0xFF2A2A2B),
      surfaceContainerHighest: Color(0xFF353436),
      onSurfaceVariant: Color(0xFFC6C6CD),
      outline: Color(0xFF45464D),
      outlineVariant: Color(0xFF2A2A2E),
      error: Color(0xFFFB7185),
      onError: Color(0xFF3B0512),
    );
    return _baseFrom(scheme, AppGlass.ethereal, const Color(0xFF0F172A));
  }

  static ThemeData _obsidian() {
    const scheme = ColorScheme.dark(
      primary: Color(0xFFA78BFA),
      onPrimary: Color(0xFF20124D),
      primaryContainer: Color(0xFF2A2440),
      onPrimaryContainer: Color(0xFFCDBEFF),
      secondary: Color(0xFF34D399),
      onSecondary: Color(0xFF00291B),
      tertiary: Color(0xFF34D399),
      surface: Color(0xFF0C0C0F),
      onSurface: Color(0xFFFAFAFA),
      surfaceContainerLowest: Color(0xFF09090B),
      surfaceContainerLow: Color(0xFF121215),
      surfaceContainer: Color(0xFF18181B),
      surfaceContainerHigh: Color(0xFF1F1F23),
      surfaceContainerHighest: Color(0xFF27272A),
      onSurfaceVariant: Color(0xFFA1A1AA),
      outline: Color(0xFF27272A),
      outlineVariant: Color(0xFF27272A),
      error: Color(0xFFEF4444),
      onError: Color(0xFF2A0606),
    );
    return _baseFrom(scheme, AppGlass.obsidian, const Color(0xFF09090B));
  }

  static ThemeData _baseFrom(ColorScheme scheme, AppGlass glass, Color bg) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      extensions: <ThemeExtension<dynamic>>[glass],
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        },
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(glass.cardRadius),
          side: BorderSide(color: glass.glassBorder, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(88, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(glass.pillRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: const Size(88, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          side: BorderSide(color: glass.glassBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(glass.pillRadius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        hintStyle: TextStyle(color: glass.mutedText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: glass.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: glass.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(glass.cardRadius),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.surfaceContainerHigh,
        contentTextStyle: TextStyle(color: scheme.onSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainer,
        labelStyle: TextStyle(color: scheme.onSurfaceVariant),
        side: BorderSide(color: glass.glassBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }
}
