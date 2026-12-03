import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../application/system_status.dart';

/// Sunucu bağlantısını ve sürüm uyumluluğunu gösterir. Veri akışı başlamadan önce
/// kullanıcının neyin çalıştığını bilmesini sağlar.
class ConnectionStatusCard extends ConsumerWidget {
  const ConnectionStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(systemStatusProvider);
    final text = Theme.of(context).textTheme;

    return TivoqCard(
      child: status.when(
        loading: () => const _Row(
          badge: StatusBadge(tone: StatusTone.neutral, label: 'Kontrol ediliyor', icon: Icons.sync_rounded),
          title: 'Tivoq sunucusuna bağlanılıyor',
        ),
        data: (value) => switch (value) {
          SystemReady(:final info) => _Row(
              badge: const StatusBadge(tone: StatusTone.positive, label: 'Bağlı'),
              title: 'Sunucu erişilebilir',
              subtitle: 'API ${info.apiVersion}',
            ),
          SystemUpdateRequired(:final info, :final currentVersion) => _Row(
              badge: const StatusBadge(tone: StatusTone.critical, label: 'Güncelleme gerekli'),
              title: 'Uygulamanızı güncelleyin',
              subtitle: 'Bu sürüm ($currentVersion) artık desteklenmiyor. '
                  'Gereken en düşük sürüm: ${info.minSupportedClientVersion}.',
            ),
        },
        error: (error, _) {
          final api = error is ApiException ? error : null;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Row(
                badge: const StatusBadge(tone: StatusTone.caution, label: 'Bağlantı yok'),
                title: 'Sunucuya ulaşılamadı',
                subtitle: api?.message ?? 'Beklenmeyen bir hata oluştu.',
              ),
              if (api?.requestId != null) ...[
                const SizedBox(height: TivoqSpacing.sm),
                SelectableText('İstek kimliği: ${api!.requestId}', style: text.bodySmall),
              ],
              const SizedBox(height: TivoqSpacing.md),
              TivoqButton(
                label: 'Tekrar dene',
                icon: Icons.refresh_rounded,
                variant: TivoqButtonVariant.secondary,
                onPressed: () => ref.invalidate(systemStatusProvider),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.badge, required this.title, this.subtitle});

  final Widget badge;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        badge,
        const SizedBox(height: TivoqSpacing.sm),
        Text(title, style: text.titleMedium),
        if (subtitle != null) ...[
          const SizedBox(height: TivoqSpacing.xxs),
          Text(subtitle!, style: text.bodySmall),
        ],
      ],
    );
  }
}
