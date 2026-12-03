import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/features/catalog/data/catalog_models.dart';

/// Sunucunun gerçek yanıt biçimi (Jackson `non_null`: null alanlar gönderilmez).
const detailJson = <String, dynamic>{
  'id': '3f4318b0-c1cf-31f4-cbc0-fcb284a875f7',
  'slug': 'msi-pro-b760m-a-wifi-ddr4',
  'category': 'MOTHERBOARD',
  'categoryName': 'Anakart',
  'brand': {'id': 'b1', 'name': 'MSI', 'slug': 'msi'},
  'name': 'MSI PRO B760M-A WIFI DDR4',
  'model': 'PRO B760M-A',
  'variant': 'WIFI DDR4',
  'status': 'ACTIVE',
  'demo': true,
  'identifiers': <Object>[],
  'specGroups': [
    {
      'title': 'Platform',
      'items': [
        {'key': 'socket', 'label': 'Soket', 'value': 'LGA1700', 'known': true, 'critical': true},
        {'key': 'maxMemory', 'label': 'Maks. bellek', 'value': 'Bilinmiyor', 'known': false, 'critical': true},
      ],
    },
  ],
  'missingCriticalSpecs': ['Maks. bellek'],
  'extraSpecs': <String, dynamic>{},
  'provenance': {'dataSource': 'demo-seed', 'specSource': 'demo-seed: doğrulanmamış', 'verified': false},
  'updatedAt': '2026-12-03T13:30:15.123456Z',
};

void main() {
  test('ürün detayı sunucu biçiminden okunur, null alanlar eksik olabilir', () {
    final d = ProductDetail.fromJson(detailJson);

    expect(d.brand.name, 'MSI');
    expect(d.imageUrl, isNull);
    expect(d.specGroups.single.items.last.known, isFalse);
    expect(d.missingCriticalSpecs, ['Maks. bellek']);
    expect(d.provenance.verified, isFalse);
    expect(d.provenance.verifiedAt, isNull);
    expect(d.updatedAt, DateTime.utc(2026, 12, 3, 13, 30, 15, 123, 456));
  });

  test('sayfa sonu hesaplanır', () {
    const page = ProductPage(items: [], page: 0, size: 20, totalElements: 21, totalPages: 2);
    expect(page.hasNext, isTrue);
    expect(page.copyWith(page: 1).hasNext, isFalse);
  });

  test('keySpecs alanı yoksa boş listeye düşer', () {
    final s = ProductSummary.fromJson({
      'id': 'x',
      'slug': 'x',
      'category': 'OTHER',
      'brand': {'id': 'b', 'name': 'B', 'slug': 'b'},
      'name': 'X ürün',
      'model': 'X',
      'demo': false,
    });
    expect(s.keySpecs, isEmpty);
  });
}
