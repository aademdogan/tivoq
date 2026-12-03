import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'catalog_models.dart';

/// Katalog uç noktaları. Hata durumunda her zaman [ApiException] fırlatır.
class CatalogRepository {
  CatalogRepository(this._dio);

  final Dio _dio;

  static const int pageSize = 20;

  Future<List<CatalogCategory>> fetchCategories() => _get(
        '/api/v1/categories',
        (data) => (data as List<dynamic>)
            .map((e) => CatalogCategory.fromJson(e as Map<String, dynamic>))
            .toList(growable: false),
      );

  Future<ProductPage> searchProducts({String? text, String? category, int page = 0, CancelToken? cancelToken}) {
    final query = <String, dynamic>{
      if (text != null && text.trim().isNotEmpty) 'q': text.trim(),
      'category': ?category,
      'page': page,
      'size': pageSize,
    };
    return _get(
      '/api/v1/products',
      (data) => ProductPage.fromJson(data as Map<String, dynamic>),
      query: query,
      cancelToken: cancelToken,
    );
  }

  Future<ProductDetail> fetchProduct(String id) =>
      _get('/api/v1/products/${Uri.encodeComponent(id)}', (data) => ProductDetail.fromJson(data as Map<String, dynamic>));

  Future<T> _get<T>(
    String path,
    T Function(Object data) parse, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Object>(path, queryParameters: query, cancelToken: cancelToken);
      final body = response.data;
      if (body == null) {
        throw const ApiException(kind: ApiErrorKind.server, message: 'Sunucu boş yanıt döndü.');
      }
      return parse(body);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } on TypeError {
      throw _unreadable;
    } on FormatException {
      throw _unreadable;
    }
  }

  static const _unreadable = ApiException(
    kind: ApiErrorKind.server,
    message: 'Sunucu yanıtı okunamadı. Uygulamayı güncellemeniz gerekebilir.',
  );
}

final catalogRepositoryProvider = Provider<CatalogRepository>(
  (ref) => CatalogRepository(ref.watch(dioProvider)),
);
