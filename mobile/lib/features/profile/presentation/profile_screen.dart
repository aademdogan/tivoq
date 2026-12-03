import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/brand/brand.dart';
import '../../../core/config/app_config.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/theme_mode/theme_mode_controller.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ContentFrame(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, TivoqSpacing.sm, TivoqSpacing.lg, TivoqSpacing.xl),
          children: [
            const TivoqCard(
              child: EmptyState(
                compact: true,
                icon: Icons.person_outline_rounded,
                title: 'Hesap',
                message: 'Sistemlerini kaydetmek ve fiyat alarmı kurmak için giriş özelliği yakında eklenecek.',
              ),
            ),
            const SizedBox(height: TivoqSpacing.xl),
            Text('Görünüm', style: text.titleMedium),
            const SizedBox(height: TivoqSpacing.md),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('Sistem'), icon: Icon(Icons.brightness_auto_rounded)),
                ButtonSegment(value: ThemeMode.light, label: Text('Açık'), icon: Icon(Icons.light_mode_rounded)),
                ButtonSegment(value: ThemeMode.dark, label: Text('Koyu'), icon: Icon(Icons.dark_mode_rounded)),
              ],
              selected: {themeMode},
              onSelectionChanged: (selection) => ref.read(themeModeProvider.notifier).select(selection.first),
            ),
            const SizedBox(height: TivoqSpacing.xl),
            Text('Hakkında', style: text.titleMedium),
            const SizedBox(height: TivoqSpacing.md),
            TivoqCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  const ListTile(
                    title: Text('Uygulama sürümü'),
                    trailing: Text(AppConfig.appVersion),
                  ),
                  const Divider(indent: TivoqSpacing.lg, endIndent: TivoqSpacing.lg),
                  ListTile(
                    title: const Text('Sunucu'),
                    subtitle: Text(AppConfig.apiBaseUrl),
                  ),
                  const Divider(indent: TivoqSpacing.lg, endIndent: TivoqSpacing.lg),
                  const ListTile(
                    title: Text(Brand.name),
                    subtitle: Text(Brand.tagline),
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
