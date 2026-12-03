import 'package:flutter/foundation.dart';

/// `GET /api/v1/system/info` yanıtı.
///
/// Faz 1'de tek model olduğu için elle yazıldı; Faz 2'den itibaren DTO'lar
/// freezed + json_serializable ile üretilecek.
@immutable
class SystemInfo {
  const SystemInfo({
    required this.name,
    required this.apiVersion,
    required this.minSupportedClientVersion,
    required this.serverTime,
  });

  final String name;
  final String apiVersion;
  final String minSupportedClientVersion;
  final DateTime serverTime;

  factory SystemInfo.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final apiVersion = json['apiVersion'];
    final minVersion = json['minSupportedClientVersion'];
    final serverTime = json['serverTime'];
    if (name is! String || apiVersion is! String || minVersion is! String || serverTime is! String) {
      throw const FormatException('Sistem bilgisi yanıtı beklenen biçimde değil.');
    }
    return SystemInfo(
      name: name,
      apiVersion: apiVersion,
      minSupportedClientVersion: minVersion,
      serverTime: DateTime.parse(serverTime).toUtc(),
    );
  }
}
