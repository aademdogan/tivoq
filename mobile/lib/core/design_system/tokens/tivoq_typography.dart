import 'package:flutter/material.dart';

/// Tipografi ölçeği. Yazı tipi şimdilik platform varsayılanı (Roboto / SF Pro);
/// marka yazı tipi seçildiğinde yalnızca [fontFamily] değişir.
abstract final class TivoqTypography {
  static const String? fontFamily = null;

  static TextTheme textTheme(Color onSurface, Color onSurfaceVariant) {
    TextStyle s(double size, FontWeight weight, double height, {double spacing = 0, Color? color}) =>
        TextStyle(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: weight,
          height: height,
          letterSpacing: spacing,
          color: color ?? onSurface,
        );

    return TextTheme(
      displayLarge: s(48, FontWeight.w700, 1.08, spacing: -1.2),
      displayMedium: s(40, FontWeight.w700, 1.1, spacing: -1.0),
      displaySmall: s(34, FontWeight.w700, 1.12, spacing: -0.8),
      headlineLarge: s(30, FontWeight.w700, 1.15, spacing: -0.6),
      headlineMedium: s(26, FontWeight.w700, 1.2, spacing: -0.4),
      headlineSmall: s(22, FontWeight.w600, 1.25, spacing: -0.2),
      titleLarge: s(20, FontWeight.w600, 1.3, spacing: -0.2),
      titleMedium: s(16, FontWeight.w600, 1.35),
      titleSmall: s(14, FontWeight.w600, 1.35),
      bodyLarge: s(16, FontWeight.w400, 1.5),
      bodyMedium: s(14, FontWeight.w400, 1.45),
      bodySmall: s(12, FontWeight.w400, 1.4, color: onSurfaceVariant),
      labelLarge: s(15, FontWeight.w600, 1.2, spacing: 0.1),
      labelMedium: s(13, FontWeight.w600, 1.2, spacing: 0.2),
      labelSmall: s(11, FontWeight.w600, 1.2, spacing: 0.4),
    );
  }

  /// Fiyatlar: eşit genişlikli rakamlar, böylece listelerde hizalı durur.
  static const List<FontFeature> tabularFigures = [FontFeature.tabularFigures()];
}
