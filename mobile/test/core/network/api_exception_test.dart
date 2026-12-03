import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/core/network/api_exception.dart';

void main() {
  final request = RequestOptions(path: '/api/v1/system/info');

  DioException badResponse(int status, Object? data) => DioException(
        requestOptions: request,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(requestOptions: request, statusCode: status, data: data),
      );

  test('ProblemDetail gövdesinden kod, mesaj ve istek kimliği okunur', () {
    final e = ApiException.fromDio(badResponse(404, {
      'type': 'urn:tivoq:error:resource-not-found',
      'status': 404,
      'detail': 'Ürün bulunamadı: 42',
      'code': 'RESOURCE_NOT_FOUND',
      'requestId': 'req-12345678',
    }));

    expect(e.kind, ApiErrorKind.client);
    expect(e.statusCode, 404);
    expect(e.code, 'RESOURCE_NOT_FOUND');
    expect(e.message, 'Ürün bulunamadı: 42');
    expect(e.requestId, 'req-12345678');
  });

  test('5xx sunucu hatası olarak sınıflanır, gövde yoksa genel mesaj', () {
    final e = ApiException.fromDio(badResponse(503, 'Service Unavailable'));

    expect(e.kind, ApiErrorKind.server);
    expect(e.code, isNull);
    expect(e.message, contains('Sunucuda bir sorun'));
  });

  test('401 yetkisiz olarak işaretlenir', () {
    final e = ApiException.fromDio(badResponse(401, {'code': 'UNAUTHORIZED', 'detail': 'Oturum gerekli'}));
    expect(e.isUnauthorized, isTrue);
  });

  test('zaman aşımı ağ hatasıdır', () {
    final e = ApiException.fromDio(
      DioException(requestOptions: request, type: DioExceptionType.connectionTimeout),
    );
    expect(e.kind, ApiErrorKind.network);
  });

  test('bağlantı hatası ağ hatasıdır', () {
    final e = ApiException.fromDio(
      DioException(requestOptions: request, type: DioExceptionType.connectionError),
    );
    expect(e.kind, ApiErrorKind.network);
  });
}
