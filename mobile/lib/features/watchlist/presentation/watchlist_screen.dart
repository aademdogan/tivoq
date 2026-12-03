import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Takip Listem')),
      body: const ContentFrame(
        child: Center(
          child: Padding(
            padding: TivoqSpacing.screen,
            child: EmptyState(
              icon: Icons.notifications_active_outlined,
              title: 'Takip ettiğin ürün yok',
              message: 'Bir ürünü takibe aldığında hedef fiyatını belirleyebilecek, fiyat düştüğünde '
                  'haber alabileceksin. Takip için hesabınla giriş yapman gerekecek.',
            ),
          ),
        ),
      ),
    );
  }
}
