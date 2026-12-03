import 'package:flutter/material.dart';

import '../tokens/tivoq_dimens.dart';

/// Tivoq kart yüzeyi. Tıklanabilirse mürekkep efekti kart şekline kırpılır.
class TivoqCard extends StatelessWidget {
  const TivoqCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(TivoqSpacing.lg),
    this.color,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    return Card(
      color: color,
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
