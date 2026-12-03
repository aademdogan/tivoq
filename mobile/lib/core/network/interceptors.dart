import 'dart:math';

import 'package:dio/dio.dart';

import '../storage/token_storage.dart';

/// Her isteğe istemci tarafında bir `X-Request-Id` ekler; sunucu loglarıyla eşleştirme sağlar.
class RequestIdInterceptor extends Interceptor {
  RequestIdInterceptor({Random? random}) : _random = random ?? Random.secure();

  static const String header = 'X-Request-Id';
  final Random _random;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.putIfAbsent(header, _newId);
    handler.next(options);
  }

  String _newId() {
    final bytes = List<int>.generate(12, (_) => _random.nextInt(256));
    return 'm-${bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join()}';
  }
}

/// Kayıtlı erişim token'ı varsa `Authorization: Bearer` başlığını ekler.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens);

  final TokenStorage _tokens;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokens.readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
