import 'package:flutter/material.dart';

import '../theme/tivoq_status_colors.dart';
import '../tokens/tivoq_dimens.dart';

/// Durum rozeti (uyumluluk, stok, veri tazeliği). Renk tek başına anlam taşımaz:
/// her rozet ikon + metin içerir (renk körlüğü erişilebilirliği).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.tone, required this.label, this.icon});

  final StatusTone tone;
  final String label;
  final IconData? icon;

  static IconData defaultIcon(StatusTone tone) => switch (tone) {
        StatusTone.positive => Icons.check_circle_rounded,
        StatusTone.caution => Icons.warning_amber_rounded,
        StatusTone.neutral => Icons.help_outline_rounded,
        StatusTone.critical => Icons.cancel_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors.of(tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.sm, vertical: TivoqSpacing.xs),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: TivoqRadius.pillAll,
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon ?? defaultIcon(tone), size: 14, color: colors.foreground),
          const SizedBox(width: TivoqSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.foreground),
          ),
        ],
      ),
    );
  }
}
