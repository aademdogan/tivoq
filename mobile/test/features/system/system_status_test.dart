import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/features/system/application/system_status.dart';
import 'package:tivoq/features/system/data/system_info.dart';

void main() {
  SystemInfo info({String min = '0.1.0'}) => SystemInfo(
        name: 'Tivoq',
        apiVersion: 'v1',
        minSupportedClientVersion: min,
        serverTime: DateTime.utc(2026, 12, 3, 10, 15, 30),
      );

  test('desteklenen sürüm hazır durumdadır', () {
    expect(evaluateSystemStatus(info(min: '0.1.0'), currentVersion: '0.1.0'), isA<SystemReady>());
  });

  test('minimumun altındaki sürüm güncelleme ister', () {
    final status = evaluateSystemStatus(info(min: '0.2.0'), currentVersion: '0.1.0');
    expect(status, isA<SystemUpdateRequired>());
    expect((status as SystemUpdateRequired).currentVersion, '0.1.0');
  });

  group('SystemInfo.fromJson', () {
    test('backend yanıtını okur', () {
      final parsed = SystemInfo.fromJson({
        'name': 'Tivoq',
        'apiVersion': 'v1',
        'minSupportedClientVersion': '0.1.0',
        'serverTime': '2026-12-03T10:15:30Z',
      });
      expect(parsed.apiVersion, 'v1');
      expect(parsed.serverTime, DateTime.utc(2026, 12, 3, 10, 15, 30));
    });

    test('eksik alan hata verir', () {
      expect(() => SystemInfo.fromJson({'name': 'Tivoq'}), throwsFormatException);
    });
  });
}
