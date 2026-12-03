import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../data/catalog_models.dart';

/// Demo verisi her yerde açıkça işaretlenir; gerçek veriyle karıştırılmaz.
class DemoBadge extends StatelessWidget {
  const DemoBadge({super.key});

  @override
  Widget build(BuildContext context) =>
      const StatusBadge(tone: StatusTone.caution, label: 'Demo veri', icon: Icons.science_outlined);
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final ProductSummary product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TivoqCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: scheme.surfaceContainerHigh, borderRadius: TivoqRadius.mdAll),
            child: Icon(categoryIcon(product.category), color: scheme.onSurfaceVariant),
          ),
          const SizedBox(width: TivoqSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.brand.name, style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant)),
                const SizedBox(height: TivoqSpacing.xxs),
                Text(product.name, style: text.titleSmall),
                if (product.keySpecs.isNotEmpty) ...[
                  const SizedBox(height: TivoqSpacing.xs),
                  Text(
                    product.keySpecs.join(' · '),
                    style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
                if (product.demo) ...[
                  const SizedBox(height: TivoqSpacing.sm),
                  const DemoBadge(),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}

IconData categoryIcon(String code) => switch (code) {
      'CPU' => Icons.memory_rounded,
      'MOTHERBOARD' => Icons.developer_board_rounded,
      'MEMORY' => Icons.view_week_rounded,
      'GPU' => Icons.videogame_asset_rounded,
      'SSD' || 'HDD' => Icons.storage_rounded,
      'PSU' => Icons.power_rounded,
      'CASE' => Icons.dns_rounded,
      'CPU_COOLER' || 'CASE_FAN' => Icons.mode_fan_off_rounded,
      'MONITOR' => Icons.monitor_rounded,
      'KEYBOARD' => Icons.keyboard_rounded,
      'MOUSE' => Icons.mouse_rounded,
      'HEADSET' => Icons.headphones_rounded,
      _ => Icons.category_rounded,
    };
