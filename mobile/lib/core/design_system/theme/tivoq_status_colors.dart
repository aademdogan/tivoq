import 'package:flutter/material.dart';

/// Durum tonları. Uyumluluk sonucu, stok durumu ve fiyat değişimi bu tonlara
/// eşlenir; eşleme kararı ilgili feature'dadır, renk kararı burada.
enum StatusTone { positive, caution, neutral, critical }

@immutable
class StatusColors {
  const StatusColors({required this.foreground, required this.background, required this.border});

  final Color foreground;
  final Color background;
  final Color border;

  static StatusColors lerp(StatusColors a, StatusColors b, double t) => StatusColors(
        foreground: Color.lerp(a.foreground, b.foreground, t)!,
        background: Color.lerp(a.background, b.background, t)!,
        border: Color.lerp(a.border, b.border, t)!,
      );
}

@immutable
class TivoqStatusColors extends ThemeExtension<TivoqStatusColors> {
  const TivoqStatusColors({
    required this.positive,
    required this.caution,
    required this.neutral,
    required this.critical,
  });

  final StatusColors positive;
  final StatusColors caution;
  final StatusColors neutral;
  final StatusColors critical;

  StatusColors of(StatusTone tone) => switch (tone) {
        StatusTone.positive => positive,
        StatusTone.caution => caution,
        StatusTone.neutral => neutral,
        StatusTone.critical => critical,
      };

  @override
  TivoqStatusColors copyWith({
    StatusColors? positive,
    StatusColors? caution,
    StatusColors? neutral,
    StatusColors? critical,
  }) =>
      TivoqStatusColors(
        positive: positive ?? this.positive,
        caution: caution ?? this.caution,
        neutral: neutral ?? this.neutral,
        critical: critical ?? this.critical,
      );

  @override
  TivoqStatusColors lerp(ThemeExtension<TivoqStatusColors>? other, double t) {
    if (other is! TivoqStatusColors) return this;
    return TivoqStatusColors(
      positive: StatusColors.lerp(positive, other.positive, t),
      caution: StatusColors.lerp(caution, other.caution, t),
      neutral: StatusColors.lerp(neutral, other.neutral, t),
      critical: StatusColors.lerp(critical, other.critical, t),
    );
  }
}

extension TivoqThemeX on BuildContext {
  TivoqStatusColors get statusColors => Theme.of(this).extension<TivoqStatusColors>()!;
}
