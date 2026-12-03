import 'package:flutter/foundation.dart';

/// Derleme zamanı ortam ayarları (`--dart-define` ile verilir).
///
/// Örnek:
/// `flutter run --dart-define=TIVOQ_API_BASE_URL=https://api.staging.example`
abstract final class AppConfig {
  /// pubspec.yaml `version` alanıyla aynı tutulmalıdır.
  static const String appVersion = '0.1.0';

  static const String _apiBaseUrlOverride = String.fromEnvironment('TIVOQ_API_BASE_URL');

  /// Tanımlı değilse yerel geliştirme sunucusu: Android emülatörü ana makineye
  /// `10.0.2.2` üzerinden, iOS simülatörü `localhost` üzerinden erişir.
  static String get apiBaseUrl {
    if (_apiBaseUrlOverride.isNotEmpty) return _apiBaseUrlOverride;
    return defaultTargetPlatform == TargetPlatform.android
        ? 'http://10.0.2.2:8080'
        : 'http://localhost:8080';
  }

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
