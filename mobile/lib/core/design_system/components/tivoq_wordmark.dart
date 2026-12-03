import 'package:flutter/material.dart';

import '../../brand/brand.dart';

/// GEÇİCİ metin tabanlı logo. Nihai logo onaylandığında yalnızca bu widget değişir.
class TivoqWordmark extends StatelessWidget {
  const TivoqWordmark({super.key, this.size = 24});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: Brand.name,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: size * 0.42,
            height: size * 0.42,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(size * 0.12),
            ),
          ),
          SizedBox(width: size * 0.28),
          Text(
            Brand.name.toLowerCase(),
            style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w800,
              letterSpacing: -size * 0.04,
              height: 1,
              color: scheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
