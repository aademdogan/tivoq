import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/brand/brand.dart';
import '../../../core/design_system/design_system.dart';
import '../../catalog/presentation/widgets/category_shortcuts.dart';
import '../../system/presentation/connection_status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ContentFrame(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, TivoqSpacing.lg, TivoqSpacing.lg, 0),
                sliver: SliverList.list(
                  children: [
                    const TivoqWordmark(),
                    const SizedBox(height: TivoqSpacing.xl),
                    Text('Bilgisayarını\nakıllıca topla.', style: text.headlineLarge),
                    const SizedBox(height: TivoqSpacing.sm),
                    Text(
                      Brand.shortDescription,
                      style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                    const SizedBox(height: TivoqSpacing.xl),
                    TivoqTextField(
                      hint: 'İşlemci, ekran kartı, model ara…',
                      prefixIcon: Icons.search_rounded,
                      readOnly: true,
                      onTap: () => context.push(Routes.search),
                    ),
                    const SizedBox(height: TivoqSpacing.xl),
                    const _PrimaryActions(),
                    const SizedBox(height: TivoqSpacing.xl),
                    const SectionHeader(title: 'Kategoriler', subtitle: 'Parçaları teknik özellikleriyle incele'),
                    const CategoryShortcuts(),
                    const SizedBox(height: TivoqSpacing.xl),
                    const ConnectionStatusCard(),
                    const SizedBox(height: TivoqSpacing.xxl),
                    const SectionHeader(
                      title: 'Fiyat akışı',
                      subtitle: 'Popüler, fiyatı düşen ve en uygun fiyatlı donanımlar',
                    ),
                    const TivoqCard(
                      child: EmptyState(
                        compact: true,
                        icon: Icons.insights_rounded,
                        title: 'Mağaza fiyatları henüz bağlanmadı',
                        message: 'Tivoq yalnızca gerçek mağaza verisi gösterir. Ürün kataloğu ve mağaza '
                            'entegrasyonları tamamlandığında güncel fiyatlar burada listelenecek.',
                      ),
                    ),
                    const SizedBox(height: TivoqSpacing.xxl),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryActions extends StatelessWidget {
  const _PrimaryActions();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= TivoqBreakpoints.medium;
    const builderCard = _ActionCard(
      icon: Icons.memory_rounded,
      title: 'Bilgisayarını Topla',
      description: 'Parçaları tek tek seç; uyumluluk her adımda kontrol edilsin.',
      route: Routes.builder,
      emphasized: true,
    );
    const recommend = _ActionCard(
      icon: Icons.auto_awesome_rounded,
      title: 'Bütçene Göre Öner',
      description: 'Bütçeni ve kullanım amacını söyle, dengeli bir sistem önerelim.',
      route: Routes.recommend,
    );

    if (isWide) {
      return const IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: builderCard),
            SizedBox(width: TivoqSpacing.md),
            Expanded(child: recommend),
          ],
        ),
      );
    }
    return const Column(
      children: [builderCard, SizedBox(height: TivoqSpacing.md), recommend],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.route,
    this.emphasized = false,
  });

  final IconData icon;
  final String title;
  final String description;
  final String route;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final foreground = emphasized ? scheme.onPrimary : scheme.onSurface;

    return TivoqCard(
      color: emphasized ? scheme.primary : null,
      onTap: () => context.go(route),
      padding: const EdgeInsets.all(TivoqSpacing.lg + TivoqSpacing.xs),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: emphasized ? scheme.onPrimary.withValues(alpha: 0.14) : scheme.primary.withValues(alpha: 0.12),
              borderRadius: TivoqRadius.mdAll,
            ),
            child: Icon(icon, color: emphasized ? scheme.onPrimary : scheme.primary),
          ),
          const SizedBox(width: TivoqSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleMedium?.copyWith(color: foreground)),
                const SizedBox(height: TivoqSpacing.xxs),
                Text(
                  description,
                  style: text.bodySmall?.copyWith(color: foreground.withValues(alpha: 0.78)),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_rounded, color: foreground),
        ],
      ),
    );
  }
}
