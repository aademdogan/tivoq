import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';
import 'interceptors.dart';

/// Uygulamanın tek HTTP istemcisi. Feature'lar Dio'yu doğrudan oluşturmaz.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      responseType: ResponseType.json,
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    RequestIdInterceptor(),
    AuthInterceptor(ref.watch(tokenStorageProvider)),
  ]);
  ref.onDispose(dio.close);
  return dio;
});
