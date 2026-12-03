import 'package:flutter/material.dart';

import '../tokens/tivoq_dimens.dart';

/// Geniş ekranlarda içeriği ortalar ve okunabilir genişlikle sınırlar.
class ContentFrame extends StatelessWidget {
  const ContentFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: TivoqBreakpoints.maxContentWidth),
        child: child,
      ),
    );
  }
}
