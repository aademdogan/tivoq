import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../application/catalog_providers.dart';
import 'product_card.dart';

/// Ana ekrandaki kategori kısayolları: yalnızca PC parçası kategorileri.
class CategoryShortcuts extends ConsumerWidget {
  const CategoryShortcuts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    return switch (categories) {
      AsyncData(:final value) => Wrap(
          spacing: TivoqSpacing.sm,
          runSpacing: TivoqSpacing.sm,
          children: [
            for (final c in value.where((c) => c.buildComponent))
              ActionChip(
                avatar: Icon(categoryIcon(c.code), size: 18),
                label: Text(c.name),
                onPressed: () => context.push(Routes.searchInCategory(c.code)),
              ),
          ],
        ),
      AsyncError() => TivoqCard(
          child: EmptyState(
            compact: true,
            icon: Icons.cloud_off_rounded,
            title: 'Kategoriler yüklenemedi',
            message: 'Sunucuya ulaşılamadı.',
            action: TivoqButton(
              label: 'Tekrar dene',
              variant: TivoqButtonVariant.secondary,
              onPressed: () => ref.invalidate(categoriesProvider),
            ),
          ),
        ),
      _ => const SizedBox(height: 40, child: Center(child: LinearProgressIndicator())),
    };
  }
}
