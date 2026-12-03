import 'dart:async';

import 'package:dio/dio.dart';
import 'package:tivoq/core/network/api_exception.dart';
import 'package:tivoq/features/catalog/data/catalog_models.dart';
import 'package:tivoq/features/catalog/data/catalog_repository.dart';

const categories = [
  CatalogCategory(code: 'CPU', name: 'İşlemci', buildComponent: true),
  CatalogCategory(code: 'GPU', name: 'Ekran Kartı', buildComponent: true),
  CatalogCategory(code: 'MONITOR', name: 'Monitör', buildComponent: false),
];

ProductSummary summary(int i, {String category = 'CPU', bool demo = true}) => ProductSummary(
      id: 'id-$i',
      slug: 'urun-$i',
      category: category,
      brand: const BrandRef(id: 'b1', name: 'AMD', slug: 'amd'),
      name: 'Ürün $i',
      model: 'Model $i',
      keySpecs: const ['AM5', '8 çekirdek'],
      demo: demo,
    );

/// Ağ kullanmayan katalog deposu. Her arama çağrısı [searchCalls]'a kaydedilir.
class FakeCatalogRepository extends CatalogRepository {
  FakeCatalogRepository({this.total = 3, this.failSearch = false, this.detail}) : super(Dio());

  final int total;
  bool failSearch;
  final ProductDetail? detail;
  final List<({String? text, String? category, int page})> searchCalls = [];

  @override
  Future<List<CatalogCategory>> fetchCategories() async => categories;

  @override
  Future<ProductPage> searchProducts({String? text, String? category, int page = 0, CancelToken? cancelToken}) async {
    searchCalls.add((text: text, category: category, page: page));
    if (failSearch) {
      throw const ApiException(kind: ApiErrorKind.network, message: 'Sunucuya bağlanılamadı.');
    }
    const size = CatalogRepository.pageSize;
    final start = page * size;
    final count = (total - start).clamp(0, size);
    return ProductPage(
      items: [for (var i = start; i < start + count; i++) summary(i, category: category ?? 'CPU')],
      page: page,
      size: size,
      totalElements: total,
      totalPages: (total / size).ceil(),
    );
  }

  @override
  Future<ProductDetail> fetchProduct(String id) async {
    final d = detail;
    if (d == null) {
      throw const ApiException(kind: ApiErrorKind.client, statusCode: 404, message: 'Ürün bulunamadı: x');
    }
    return d;
  }
}
