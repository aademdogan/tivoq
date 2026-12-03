import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../application/catalog_providers.dart';
import '../data/catalog_models.dart';
import 'widgets/product_card.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(productDetailProvider(productId));

    return Scaffold(
      appBar: AppBar(title: const Text('Ürün detayı')),
      body: ContentFrame(
        child: switch (detail) {
          AsyncData(:final value) => _DetailBody(product: value),
          AsyncError(:final error) => Padding(
              padding: TivoqSpacing.screen,
              child: EmptyState(
                icon: error is ApiException && error.statusCode == 404
                    ? Icons.search_off_rounded
                    : Icons.cloud_off_rounded,
                title: error is ApiException && error.statusCode == 404 ? 'Ürün bulunamadı' : 'Ürün yüklenemedi',
                message: error is ApiException ? error.message : 'Beklenmeyen bir hata oluştu.',
                action: TivoqButton(
                  label: 'Tekrar dene',
                  icon: Icons.refresh_rounded,
                  onPressed: () => ref.invalidate(productDetailProvider(productId)),
                ),
              ),
            ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.product});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, TivoqSpacing.sm, TivoqSpacing.lg, TivoqSpacing.xxl),
      children: [
        Text('${product.brand.name} · ${product.categoryName}',
            style: text.labelLarge?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: TivoqSpacing.xs),
        Text(product.name, style: text.headlineSmall),
        const SizedBox(height: TivoqSpacing.md),
        Wrap(
          spacing: TivoqSpacing.sm,
          runSpacing: TivoqSpacing.sm,
          children: [
            if (product.demo) const DemoBadge(),
            product.provenance.verified
                ? const StatusBadge(tone: StatusTone.positive, label: 'Özellikler doğrulandı')
                : const StatusBadge(tone: StatusTone.neutral, label: 'Özellikler doğrulanmadı'),
            if (product.status == 'DISCONTINUED')
              const StatusBadge(tone: StatusTone.neutral, label: 'Üretimi durdu', icon: Icons.history_rounded),
          ],
        ),
        const SizedBox(height: TivoqSpacing.lg),
        if (product.missingCriticalSpecs.isNotEmpty) ...[
          _MissingCriticalNotice(labels: product.missingCriticalSpecs),
          const SizedBox(height: TivoqSpacing.lg),
        ],
        const TivoqCard(
          child: EmptyState(
            compact: true,
            icon: Icons.sell_outlined,
            title: 'Fiyat bilgisi henüz yok',
            message: 'Tivoq yalnızca gerçek mağaza verisi gösterir. Mağaza entegrasyonları '
                'tamamlandığında güncel fiyatlar burada listelenecek.',
          ),
        ),
        const SizedBox(height: TivoqSpacing.xl),
        if (product.specGroups.isNotEmpty) ...[
          const SectionHeader(title: 'Teknik özellikler'),
          for (final group in product.specGroups) ...[
            _SpecGroupCard(group: group),
            const SizedBox(height: TivoqSpacing.md),
          ],
          const SizedBox(height: TivoqSpacing.md),
        ],
        if (product.identifiers.isNotEmpty) ...[
          const SectionHeader(title: 'Ürün kodları'),
          TivoqCard(
            child: Column(
              children: [
                for (final id in product.identifiers) _Row(label: id.type, value: id.value),
              ],
            ),
          ),
          const SizedBox(height: TivoqSpacing.xl),
        ],
        const SectionHeader(title: 'Veri kaynağı'),
        _ProvenanceCard(provenance: product.provenance),
      ],
    );
  }
}

class _MissingCriticalNotice extends StatelessWidget {
  const _MissingCriticalNotice({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors.caution;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(TivoqSpacing.md),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: TivoqRadius.mdAll,
        border: Border.all(color: colors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: colors.foreground, size: 20),
          const SizedBox(width: TivoqSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${labels.length} kritik bilgi bilinmiyor',
                    style: text.titleSmall?.copyWith(color: colors.foreground)),
                const SizedBox(height: TivoqSpacing.xxs),
                Text(
                  '${labels.join(', ')}. Uyumluluk kontrolünde bu alanlar "bilinmiyor" sayılır; '
                  'uyumlu olduğu varsayılmaz.',
                  style: text.bodySmall?.copyWith(color: colors.foreground),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecGroupCard extends StatelessWidget {
  const _SpecGroupCard({required this.group});

  final SpecGroup group;

  @override
  Widget build(BuildContext context) {
    return TivoqCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(group.title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: TivoqSpacing.sm),
          for (final item in group.items) _SpecRow(item: item),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.item});

  final SpecItem item;

  @override
  Widget build(BuildContext context) {
    if (item.known) return _Row(label: item.label, value: item.value);

    final colors = context.statusColors.of(item.critical ? StatusTone.caution : StatusTone.neutral);
    return _Row(
      label: item.label,
      value: item.value,
      valueColor: colors.foreground,
      leading: Icon(Icons.help_outline_rounded, size: 16, color: colors.foreground),
      semanticsValue: item.critical ? '${item.value}, kritik bilgi' : item.value,
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, this.valueColor, this.leading, this.semanticsValue});

  final String label;
  final String value;
  final Color? valueColor;
  final Widget? leading;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      label: label,
      value: semanticsValue ?? value,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TivoqSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Text(label, style: text.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ),
            const SizedBox(width: TivoqSpacing.md),
            Expanded(
              flex: 6,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (leading != null) ...[leading!, const SizedBox(width: TivoqSpacing.xs)],
                  Flexible(
                    child: Text(
                      value,
                      textAlign: TextAlign.end,
                      style: text.bodyMedium?.copyWith(color: valueColor, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProvenanceCard extends StatelessWidget {
  const _ProvenanceCard({required this.provenance});

  final Provenance provenance;

  @override
  Widget build(BuildContext context) {
    final verifiedAt = provenance.verifiedAt;
    return TivoqCard(
      child: Column(
        children: [
          _Row(label: 'Kayıt kaynağı', value: provenance.dataSource),
          _Row(label: 'Özellik kaynağı', value: provenance.specSource ?? 'Bilinmiyor'),
          _Row(
            label: 'Doğrulama',
            value: verifiedAt == null
                ? 'Doğrulanmadı'
                : '${_date(verifiedAt)}${provenance.verifiedBy == null ? '' : ' · ${provenance.verifiedBy}'}',
          ),
        ],
      ),
    );
  }

  static String _date(DateTime d) {
    final local = d.toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(local.day)}.${two(local.month)}.${local.year}';
  }
}
