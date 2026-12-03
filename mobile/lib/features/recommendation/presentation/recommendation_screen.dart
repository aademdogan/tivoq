import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';

/// Kullanım amaçları. Faz 6'da her amacın bütçe dağılım kuralları backend'de tanımlanacak;
/// istemci yalnızca seçimi gönderir.
enum UsageProfile {
  gaming1080p('1080p Oyun'),
  gaming1440p('1440p Oyun'),
  gaming4k('4K Oyun'),
  workstation('İş istasyonu'),
  softwareDevelopment('Yazılım geliştirme'),
  videoEditing('Video düzenleme'),
  office('Ofis');

  const UsageProfile(this.label);

  final String label;
}

class RecommendationScreen extends StatefulWidget {
  const RecommendationScreen({super.key});

  @override
  State<RecommendationScreen> createState() => _RecommendationScreenState();
}

class _RecommendationScreenState extends State<RecommendationScreen> {
  final _budget = TextEditingController();
  UsageProfile? _profile;

  @override
  void dispose() {
    _budget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Bütçene Göre Öner')),
      body: ContentFrame(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, TivoqSpacing.sm, TivoqSpacing.lg, TivoqSpacing.xl),
          children: [
            Text(
              'Bütçeni ve kullanım amacını seç; Tivoq uyumluluğu doğrulanmış, dengeli bir sistem önersin.',
              style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: TivoqSpacing.xl),
            TivoqTextField(
              label: 'Bütçe (TL)',
              hint: 'Örn. 50000',
              controller: _budget,
              keyboardType: TextInputType.number,
              prefixIcon: Icons.account_balance_wallet_outlined,
            ),
            const SizedBox(height: TivoqSpacing.xl),
            Text('Kullanım amacı', style: text.labelMedium),
            const SizedBox(height: TivoqSpacing.sm),
            Wrap(
              spacing: TivoqSpacing.sm,
              runSpacing: TivoqSpacing.sm,
              children: [
                for (final p in UsageProfile.values)
                  ChoiceChip(
                    label: Text(p.label),
                    selected: _profile == p,
                    onSelected: (selected) => setState(() => _profile = selected ? p : null),
                  ),
              ],
            ),
            const SizedBox(height: TivoqSpacing.xxl),
            const TivoqButton(
              label: 'Sistem öner',
              icon: Icons.auto_awesome_rounded,
              onPressed: null,
              expand: true,
            ),
            const SizedBox(height: TivoqSpacing.sm),
            Text(
              'Öneri motoru, gerçek ürün ve fiyat verisi bağlandığında etkinleşecek. '
              'Tivoq sahte ürün veya fiyatla öneri üretmez.',
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
