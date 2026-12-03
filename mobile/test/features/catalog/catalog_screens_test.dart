import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/core/design_system/design_system.dart';
import 'package:tivoq/features/catalog/data/catalog_models.dart';
import 'package:tivoq/features/catalog/data/catalog_repository.dart';
import 'package:tivoq/features/catalog/presentation/product_detail_screen.dart';
import 'package:tivoq/features/catalog/presentation/search_screen.dart';

import 'catalog_models_test.dart' show detailJson;
import 'fake_catalog_repository.dart';

Future<void> _pump(WidgetTester tester, Widget screen, FakeCatalogRepository repo) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [catalogRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(theme: TivoqTheme.light(), home: screen),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('arama ekranı ürünleri, demo uyarısını ve kategori filtresini gösterir', (tester) async {
    final repo = FakeCatalogRepository(total: 2);
    await _pump(tester, const SearchScreen(), repo);

    expect(find.text('2 ürün'), findsOneWidget);
    expect(find.text('Ürün 0'), findsOneWidget);
    expect(find.text('AM5 · 8 çekirdek'), findsNWidgets(2));
    expect(find.text('Demo veri'), findsNWidgets(2));
    expect(find.textContaining('Demo katalog'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Ekran Kartı'));
    await tester.pumpAndSettle();
    expect(repo.searchCalls.last.category, 'GPU');
  });

  testWidgets('arama metni gecikmeli gönderilir', (tester) async {
    final repo = FakeCatalogRepository(total: 1);
    await _pump(tester, const SearchScreen(), repo);

    await tester.enterText(find.byType(TextField), 'r');
    await tester.enterText(find.byType(TextField), 'ryzen');
    await tester.pump(const Duration(milliseconds: 100));
    expect(repo.searchCalls, hasLength(1));

    await tester.pump(SearchScreen.debounce);
    await tester.pumpAndSettle();
    expect(repo.searchCalls, hasLength(2));
    expect(repo.searchCalls.last.text, 'ryzen');
  });

  testWidgets('sonuç yoksa ve hata olursa dürüst durum gösterir', (tester) async {
    await _pump(tester, const SearchScreen(), FakeCatalogRepository(total: 0));
    expect(find.text('Sonuç bulunamadı'), findsOneWidget);

    await _pump(tester, const SearchScreen(initialCategory: 'GPU'), FakeCatalogRepository(failSearch: true));
    expect(find.text('Ürünler yüklenemedi'), findsOneWidget);
    expect(find.text('Tekrar dene'), findsOneWidget);
  });

  testWidgets('detay ekranı bilinmeyen kritik alanları ve fiyat yokluğunu açıkça gösterir', (tester) async {
    final repo = FakeCatalogRepository(detail: ProductDetail.fromJson(detailJson));
    await _pump(tester, const ProductDetailScreen(productId: 'x'), repo);

    expect(find.text('MSI PRO B760M-A WIFI DDR4'), findsOneWidget);
    expect(find.text('Demo veri'), findsOneWidget);
    expect(find.text('Özellikler doğrulanmadı'), findsOneWidget);
    expect(find.text('1 kritik bilgi bilinmiyor'), findsOneWidget);
    expect(find.text('Fiyat bilgisi henüz yok'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('LGA1700'), 200, scrollable: find.byType(Scrollable).last);
    expect(find.text('Bilinmiyor'), findsOneWidget);
    expect(find.byIcon(Icons.help_outline_rounded), findsWidgets);
  });

  testWidgets('bulunamayan ürün 404 mesajı gösterir', (tester) async {
    await _pump(tester, const ProductDetailScreen(productId: 'yok'), FakeCatalogRepository());
    expect(find.text('Ürün bulunamadı'), findsOneWidget);
  });
}
