import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/utils/semver.dart';
import '../data/system_info.dart';
import '../data/system_repository.dart';

/// Sunucu bağlantısı ve istemci sürüm uyumluluğu.
sealed class SystemStatus {
  const SystemStatus(this.info);

  final SystemInfo info;
}

class SystemReady extends SystemStatus {
  const SystemReady(super.info);
}

/// Sunucu bu uygulama sürümünü artık desteklemiyor; kullanıcı güncellemeye yönlendirilir.
class SystemUpdateRequired extends SystemStatus {
  const SystemUpdateRequired(super.info, {required this.currentVersion});

  final String currentVersion;
}

SystemStatus evaluateSystemStatus(SystemInfo info, {String currentVersion = AppConfig.appVersion}) {
  return isVersionAtLeast(currentVersion, info.minSupportedClientVersion)
      ? SystemReady(info)
      : SystemUpdateRequired(info, currentVersion: currentVersion);
}

/// Otomatik yeniden deneme kapalı: hata ekranında kullanıcı "Tekrar dene" ile tetikler.
final systemStatusProvider = FutureProvider.autoDispose<SystemStatus>(
  (ref) async {
    final info = await ref.watch(systemRepositoryProvider).fetchInfo();
    return evaluateSystemStatus(info);
  },
  retry: (retryCount, error) => null,
);
