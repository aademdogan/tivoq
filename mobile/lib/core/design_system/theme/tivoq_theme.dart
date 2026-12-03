import 'package:flutter/material.dart';

import '../tokens/tivoq_colors.dart';
import '../tokens/tivoq_dimens.dart';
import '../tokens/tivoq_typography.dart';
import 'tivoq_status_colors.dart';

/// Açık ve koyu temalar yalnızca token'lardan üretilir.
abstract final class TivoqTheme {
  static ThemeData light() => _build(_lightScheme, _lightStatus);

  static ThemeData dark() => _build(_darkScheme, _darkStatus);

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: TivoqPalette.teal600,
    onPrimary: TivoqPalette.paper0,
    primaryContainer: TivoqPalette.teal100,
    onPrimaryContainer: TivoqPalette.teal950,
    secondary: TivoqPalette.violet600,
    onSecondary: TivoqPalette.paper0,
    secondaryContainer: TivoqPalette.violet100,
    onSecondaryContainer: TivoqPalette.violet950,
    error: TivoqPalette.red600,
    onError: TivoqPalette.paper0,
    surface: TivoqPalette.paper50,
    onSurface: TivoqPalette.slate900,
    onSurfaceVariant: TivoqPalette.slate600,
    surfaceContainerLowest: TivoqPalette.paper0,
    surfaceContainerLow: TivoqPalette.paper0,
    surfaceContainer: TivoqPalette.paper100,
    surfaceContainerHigh: TivoqPalette.paper100,
    surfaceContainerHighest: TivoqPalette.paper200,
    outline: TivoqPalette.paper300,
    outlineVariant: TivoqPalette.paper200,
    inverseSurface: TivoqPalette.ink900,
    onInverseSurface: TivoqPalette.ink100,
    inversePrimary: TivoqPalette.teal300,
    shadow: Color(0x14000000),
    scrim: Color(0x66000000),
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: TivoqPalette.teal300,
    onPrimary: TivoqPalette.teal950,
    primaryContainer: TivoqPalette.teal700,
    onPrimaryContainer: TivoqPalette.teal100,
    secondary: TivoqPalette.violet300,
    onSecondary: TivoqPalette.violet950,
    secondaryContainer: Color(0xFF2E2470),
    onSecondaryContainer: TivoqPalette.violet100,
    error: TivoqPalette.red300,
    onError: Color(0xFF3B0A0A),
    surface: TivoqPalette.ink900,
    onSurface: TivoqPalette.ink100,
    onSurfaceVariant: TivoqPalette.ink300,
    surfaceContainerLowest: TivoqPalette.ink950,
    surfaceContainerLow: TivoqPalette.ink850,
    surfaceContainer: TivoqPalette.ink800,
    surfaceContainerHigh: TivoqPalette.ink750,
    surfaceContainerHighest: TivoqPalette.ink700,
    outline: TivoqPalette.ink700,
    outlineVariant: TivoqPalette.ink750,
    inverseSurface: TivoqPalette.ink100,
    onInverseSurface: TivoqPalette.ink900,
    inversePrimary: TivoqPalette.teal600,
    shadow: Color(0x66000000),
    scrim: Color(0x99000000),
  );

  static const TivoqStatusColors _lightStatus = TivoqStatusColors(
    positive: StatusColors(foreground: TivoqPalette.green600, background: Color(0xFFE8F6EC), border: Color(0xFFBFE5CB)),
    caution: StatusColors(foreground: TivoqPalette.amber600, background: Color(0xFFFFF4E0), border: Color(0xFFF7D9A6)),
    neutral: StatusColors(foreground: TivoqPalette.blueGrey600, background: Color(0xFFEEF1F5), border: Color(0xFFD5DBE4)),
    critical: StatusColors(foreground: TivoqPalette.red600, background: Color(0xFFFDECEC), border: Color(0xFFF5C2C2)),
  );

  static const TivoqStatusColors _darkStatus = TivoqStatusColors(
    positive: StatusColors(foreground: TivoqPalette.green300, background: Color(0xFF0F2A1B), border: Color(0xFF1C4A30)),
    caution: StatusColors(foreground: TivoqPalette.amber300, background: Color(0xFF2E2108), border: Color(0xFF55400F)),
    neutral: StatusColors(foreground: TivoqPalette.blueGrey300, background: Color(0xFF1A2130), border: Color(0xFF2C3648)),
    critical: StatusColors(foreground: TivoqPalette.red300, background: Color(0xFF331214), border: Color(0xFF5C2226)),
  );

  static ThemeData _build(ColorScheme scheme, TivoqStatusColors status) {
    final textTheme = TivoqTypography.textTheme(scheme.onSurface, scheme.onSurfaceVariant);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: scheme.brightness,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      fontFamily: TivoqTypography.fontFamily,
      extensions: [status],
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: TivoqRadius.lgAll,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.xl),
          shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.mdAll),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.xl),
          shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.mdAll),
          side: BorderSide(color: scheme.outline),
          foregroundColor: scheme.onSurface,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.mdAll),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        contentPadding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.lg, vertical: TivoqSpacing.md + 2),
        hintStyle: textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
        prefixIconColor: scheme.onSurfaceVariant,
        border: const OutlineInputBorder(borderRadius: TivoqRadius.mdAll, borderSide: BorderSide.none),
        enabledBorder: const OutlineInputBorder(borderRadius: TivoqRadius.mdAll, borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: TivoqRadius.mdAll,
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: TivoqRadius.mdAll,
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.pillAll),
        side: BorderSide(color: scheme.outline),
        backgroundColor: scheme.surfaceContainerLow,
        selectedColor: scheme.primaryContainer,
        labelStyle: textTheme.labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.sm, vertical: TivoqSpacing.xs),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primary.withValues(alpha: 0.16),
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelSmall?.copyWith(
            color: states.contains(WidgetState.selected) ? scheme.onSurface : scheme.onSurfaceVariant,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? scheme.primary : scheme.onSurfaceVariant,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        indicatorColor: scheme.primary.withValues(alpha: 0.16),
        selectedIconTheme: IconThemeData(color: scheme.primary),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
        selectedLabelTextStyle: textTheme.labelSmall?.copyWith(color: scheme.onSurface),
        unselectedLabelTextStyle: textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.mdAll),
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: scheme.onInverseSurface),
      ),
      listTileTheme: ListTileThemeData(
        shape: const RoundedRectangleBorder(borderRadius: TivoqRadius.mdAll),
        iconColor: scheme.onSurfaceVariant,
        titleTextStyle: textTheme.titleSmall,
        subtitleTextStyle: textTheme.bodySmall,
      ),
    );
  }
}
