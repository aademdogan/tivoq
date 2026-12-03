import 'package:flutter/widgets.dart';

/// 4 tabanlı boşluk ölçeği.
abstract final class TivoqSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Ekran kenar boşluğu.
  static const EdgeInsets screen = EdgeInsets.symmetric(horizontal: lg);
}

abstract final class TivoqRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

abstract final class TivoqMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration medium = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 360);
  static const Curve standard = Curves.easeOutCubic;
}

/// Duyarlı yerleşim kırılma noktaları (Material 3 pencere sınıfları).
abstract final class TivoqBreakpoints {
  static const double medium = 600;
  static const double expanded = 840;

  /// İçerik genişliği sınırı (tablet/masaüstünde satırlar aşırı uzamasın).
  static const double maxContentWidth = 960;
}
