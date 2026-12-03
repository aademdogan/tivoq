import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/app/app.dart';
import 'package:tivoq/core/network/api_exception.dart';
import 'package:tivoq/features/catalog/data/catalog_repository.dart';
import 'package:tivoq/features/system/application/system_status.dart';
import 'package:tivoq/features/system/data/system_info.dart';
import 'package:tivoq/features/system/presentation/connection_status_card.dart';

import '../features/catalog/fake_catalog_repository.dart';

final _info = SystemInfo(
  name: 'Tivoq',
  apiVersion: 'v1',
  minSupportedClientVersion: '0.1.0',
  serverTime: DateTime.utc(2026, 12, 3),
);

Future<void> _pumpApp(WidgetTester tester, Future<SystemStatus> Function() status) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        systemStatusProvider.overrideWith((ref) => status()),
        catalogRepositoryProvider.overrideWithValue(FakeCatalogRepository()),
      ],
      child: const TivoqApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Ana ekran listesi tembel oluşturulur; bağlantı kartını görünür alana kaydırır.
Future<void> _showConnectionCard(WidgetTester tester) async {
  final homeList = find.descendant(of: find.byType(CustomScrollView), matching: find.byType(Scrollable)).first;
  await tester.scrollUntilVisible(find.byType(ConnectionStatusCard), 200, scrollable: homeList);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('ana ekran açılır ve sunucu bağlantısını gösterir', (tester) async {
    await _pumpApp(tester, () async => SystemReady(_info));

    expect(find.text('Bilgisayarını Topla'), findsOneWidget);
    expect(find.text('Bütçene Göre Öner'), findsOneWidget);
    await _showConnectionCard(tester);
    expect(find.text('Bağlı'), findsOneWidget);
    expect(find.text('API v1'), findsOneWidget);
  });

  testWidgets('alt navigasyon sekmeler arasında geçiş yapar', (tester) async {
    await _pumpApp(tester, () async => SystemReady(_info));

    await tester.tap(find.text('Topla'));
    await tester.pumpAndSettle();
    expect(find.text('İşlemci'), findsOneWidget);
    expect(find.text('Kontrol edilmedi'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Görünüm'), findsOneWidget);
  });

  testWidgets('aksiyon kartı ilgili sekmeye götürür', (tester) async {
    await _pumpApp(tester, () async => SystemReady(_info));

    await tester.tap(find.text('Bütçene Göre Öner'));
    await tester.pumpAndSettle();
    expect(find.text('Kullanım amacı'), findsOneWidget);
  });

  testWidgets('sunucuya ulaşılamazsa hata ve tekrar dene gösterilir', (tester) async {
    await _pumpApp(
      tester,
      () async => throw const ApiException(
        kind: ApiErrorKind.network,
        message: 'Sunucuya bağlanılamadı. İnternet bağlantınızı kontrol edin.',
      ),
    );

    await _showConnectionCard(tester);
    expect(find.text('Bağlantı yok'), findsOneWidget);
    expect(find.text('Tekrar dene'), findsOneWidget);
  });

  testWidgets('eski istemci sürümü güncelleme uyarısı alır', (tester) async {
    await _pumpApp(
      tester,
      () async => evaluateSystemStatus(
        SystemInfo(
          name: 'Tivoq',
          apiVersion: 'v1',
          minSupportedClientVersion: '9.0.0',
          serverTime: DateTime.utc(2026, 12, 3),
        ),
      ),
    );

    await _showConnectionCard(tester);
    expect(find.text('Güncelleme gerekli'), findsOneWidget);
  });

  testWidgets('tema Profil ekranından koyuya alınabilir', (tester) async {
    await _pumpApp(tester, () async => SystemReady(_info));

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Koyu'));
    await tester.pumpAndSettle();

    final context = tester.element(find.text('Görünüm'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('ana ekran kategori kısayolu filtreli aramayı açar', (tester) async {
    await _pumpApp(tester, () async => SystemReady(_info));

    // Yalnızca PC parçası kategorileri kısayol olur.
    final gpuChip = find.widgetWithText(ActionChip, 'Ekran Kartı');
    await _showConnectionCard(tester); // kısayollar kartın üstünde, alt gezinme çubuğundan uzakta
    expect(find.widgetWithText(ActionChip, 'Monitör'), findsNothing);
    await tester.tap(gpuChip);
    await tester.pumpAndSettle();

    final selected = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Ekran Kartı'));
    expect(selected.selected, isTrue);
    expect(find.text('3 ürün'), findsOneWidget);
  });
}
