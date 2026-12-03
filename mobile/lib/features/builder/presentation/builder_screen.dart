import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';

class _Slot {
  const _Slot(this.label, this.icon, {this.optional = false});

  final String label;
  final IconData icon;
  final bool optional;
}

/// Builder yuvaları. Faz 5'te bu liste backend'in `build slot` tanımından gelecek;
/// zorunlu/opsiyonel kararı da sunucuda verilecek.
const _slots = [
  _Slot('İşlemci', Icons.memory_rounded),
  _Slot('Anakart', Icons.developer_board_rounded),
  _Slot('Bellek (RAM)', Icons.view_week_rounded),
  _Slot('Ekran kartı', Icons.videogame_asset_rounded),
  _Slot('SSD', Icons.storage_rounded),
  _Slot('HDD', Icons.album_rounded, optional: true),
  _Slot('Güç kaynağı', Icons.bolt_rounded),
  _Slot('Kasa', Icons.dns_rounded),
  _Slot('İşlemci soğutucusu', Icons.ac_unit_rounded),
  _Slot('Kasa fanları', Icons.toys_rounded, optional: true),
];

class BuilderScreen extends StatelessWidget {
  const BuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bilgisayarını Topla')),
      body: ContentFrame(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, TivoqSpacing.sm, TivoqSpacing.lg, TivoqSpacing.xl),
          children: [
            const _PhaseNotice(),
            const SizedBox(height: TivoqSpacing.lg),
            TivoqCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < _slots.length; i++) ...[
                    if (i > 0) const Divider(indent: TivoqSpacing.lg, endIndent: TivoqSpacing.lg),
                    _SlotRow(slot: _slots[i]),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _SummaryBar(),
    );
  }
}

class _PhaseNotice extends StatelessWidget {
  const _PhaseNotice();

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors.neutral;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(TivoqSpacing.md),
      decoration: BoxDecoration(
        color: colors.background,
        border: Border.all(color: colors.border),
        borderRadius: TivoqRadius.mdAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: colors.foreground, size: 20),
          const SizedBox(width: TivoqSpacing.sm),
          Expanded(
            child: Text(
              'Parça seçimi, ürün kataloğu ve uyumluluk motoru devreye girdiğinde açılacak. '
              'Tivoq, doğrulayamadığı bir sistemi uyumlu olarak göstermez.',
              style: text.bodySmall?.copyWith(color: colors.foreground),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotRow extends StatelessWidget {
  const _SlotRow({required this.slot});

  final _Slot slot;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.lg, vertical: TivoqSpacing.md),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: scheme.surfaceContainerHigh, borderRadius: TivoqRadius.mdAll),
            child: Icon(slot.icon, color: scheme.onSurfaceVariant),
          ),
          const SizedBox(width: TivoqSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(slot.label, style: text.titleSmall),
                const SizedBox(height: TivoqSpacing.xxs),
                Text(slot.optional ? 'Opsiyonel · seçilmedi' : 'Seçilmedi', style: text.bodySmall),
              ],
            ),
          ),
          const TivoqButton(label: 'Seç', onPressed: null, variant: TivoqButtonVariant.ghost),
        ],
      ),
    );
  }
}

class _SummaryBar extends StatelessWidget {
  const _SummaryBar();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Material(
      color: scheme.surfaceContainerLow,
      child: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(border: Border(top: BorderSide(color: scheme.outlineVariant))),
          padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.lg, vertical: TivoqSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Toplam', style: text.bodySmall),
                    Text(
                      '—',
                      style: text.headlineSmall?.copyWith(fontFeatures: TivoqTypography.tabularFigures),
                    ),
                  ],
                ),
              ),
              const StatusBadge(tone: StatusTone.neutral, label: 'Kontrol edilmedi'),
            ],
          ),
        ),
      ),
    );
  }
}
