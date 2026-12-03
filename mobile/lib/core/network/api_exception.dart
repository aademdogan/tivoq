import 'package:dio/dio.dart';

enum ApiErrorKind {
  /// Sunucuya ulaşılamadı (bağlantı yok, DNS, zaman aşımı).
  network,

  /// Sunucu 4xx döndü.
  client,

  /// Sunucu 5xx döndü.
  server,

  /// İstek iptal edildi.
  cancelled,

  /// Beklenmeyen istemci tarafı hata.
  unknown,
}

/// Backend'in RFC 9457 ProblemDetail gövdesinden üretilen, UI'nin anlayacağı hata.
///
/// UI, [code] alanına göre davranır; [message] kullanıcıya gösterilebilir metindir.
class ApiException implements Exception {
  const ApiException({
    required this.kind,
    required this.message,
    this.statusCode,
    this.code,
    this.requestId,
  });

  final ApiErrorKind kind;
  final String message;
  final int? statusCode;
  final String? code;
  final String? requestId;

  bool get isUnauthorized => statusCode == 401;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(
          kind: ApiErrorKind.network,
          message: 'Sunucu yanıt vermedi. Bağlantınızı kontrol edip tekrar deneyin.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          kind: ApiErrorKind.network,
          message: 'Sunucuya bağlanılamadı. İnternet bağlantınızı kontrol edin.',
        );
      case DioExceptionType.cancel:
        return const ApiException(kind: ApiErrorKind.cancelled, message: 'İstek iptal edildi.');
      case DioExceptionType.badCertificate:
        return const ApiException(
          kind: ApiErrorKind.network,
          message: 'Güvenli bağlantı kurulamadı.',
        );
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.unknown:
        return const ApiException(
          kind: ApiErrorKind.unknown,
          message: 'Beklenmeyen bir hata oluştu.',
        );
    }
  }

  static ApiException _fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final data = response?.data;
    final Map<dynamic, dynamic> problem = data is Map<dynamic, dynamic> ? data : const <dynamic, dynamic>{};

    final detail = problem['detail'];
    final code = problem['code'];
    final requestId = problem['requestId'] ?? response?.headers.value('X-Request-Id');
    final isServer = status != null && status >= 500;

    return ApiException(
      kind: isServer ? ApiErrorKind.server : ApiErrorKind.client,
      statusCode: status,
      code: code is String ? code : null,
      requestId: requestId is String ? requestId : null,
      message: detail is String && detail.isNotEmpty
          ? detail
          : (isServer ? 'Sunucuda bir sorun oluştu. Lütfen daha sonra tekrar deneyin.' : 'İstek işlenemedi.'),
    );
  }

  @override
  String toString() => 'ApiException($kind, status: $statusCode, code: $code, requestId: $requestId)';
}
