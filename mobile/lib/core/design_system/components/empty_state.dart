import 'package:flutter/material.dart';

import '../tokens/tivoq_dimens.dart';

/// Veri yok / henüz bağlanmadı / giriş gerekli durumları. Sahte içerik göstermek yerine
/// kullanıcıya durumu dürüstçe anlatır.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.compact = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final iconBox = compact ? 44.0 : 64.0;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? TivoqSpacing.lg : TivoqSpacing.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: iconBox,
            height: iconBox,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: TivoqRadius.lgAll,
            ),
            child: Icon(icon, color: scheme.onSurfaceVariant, size: iconBox * 0.45),
          ),
          const SizedBox(height: TivoqSpacing.lg),
          Text(title, style: text.titleMedium, textAlign: TextAlign.center),
          const SizedBox(height: TivoqSpacing.xs),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Text(
              message,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ),
          if (action != null) ...[
            const SizedBox(height: TivoqSpacing.lg),
            action!,
          ],
        ],
      ),
    );
  }
}
