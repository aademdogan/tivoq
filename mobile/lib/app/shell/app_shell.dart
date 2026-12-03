import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/design_system/design_system.dart';

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Sıra, app_router.dart içindeki branch sırasıyla aynıdır.
const _destinations = [
  _Destination('Keşfet', Icons.explore_outlined, Icons.explore_rounded),
  _Destination('Topla', Icons.memory_outlined, Icons.memory_rounded),
  _Destination('Öner', Icons.auto_awesome_outlined, Icons.auto_awesome_rounded),
  _Destination('Takip', Icons.notifications_none_rounded, Icons.notifications_rounded),
  _Destination('Profil', Icons.person_outline_rounded, Icons.person_rounded),
];

/// Ana navigasyon: telefonda alt çubuk, geniş ekranda yan ray.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) {
    // Aynı sekmeye tekrar basmak o sekmenin köküne döner.
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= TivoqBreakpoints.expanded;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              labelType: NavigationRailLabelType.all,
              leading: const Padding(
                padding: EdgeInsets.symmetric(vertical: TivoqSpacing.xl),
                child: TivoqWordmark(size: 20),
              ),
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onSelect,
        destinations: [
          for (final d in _destinations)
            NavigationDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selectedIcon), label: d.label),
        ],
      ),
    );
  }
}
