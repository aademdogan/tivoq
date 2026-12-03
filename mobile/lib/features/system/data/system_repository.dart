import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'system_info.dart';

class SystemRepository {
  SystemRepository(this._dio);

  final Dio _dio;

  Future<SystemInfo> fetchInfo() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/api/v1/system/info');
      final body = response.data;
      if (body == null) {
        throw const ApiException(kind: ApiErrorKind.server, message: 'Sunucu boş yanıt döndü.');
      }
      return SystemInfo.fromJson(body);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } on FormatException {
      throw const ApiException(
        kind: ApiErrorKind.server,
        message: 'Sunucu yanıtı okunamadı. Uygulamayı güncellemeniz gerekebilir.',
      );
    }
  }
}

final systemRepositoryProvider = Provider<SystemRepository>(
  (ref) => SystemRepository(ref.watch(dioProvider)),
);
