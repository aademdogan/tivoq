import 'package:flutter/material.dart';

import '../tokens/tivoq_dimens.dart';

enum TivoqButtonVariant { primary, secondary, ghost }

/// Uygulamadaki tüm eylem butonları. Yükleniyor durumunda tekrar basılamaz.
class TivoqButton extends StatelessWidget {
  const TivoqButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = TivoqButtonVariant.primary,
    this.isLoading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final TivoqButtonVariant variant;
  final bool isLoading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final callback = isLoading ? null : onPressed;
    final child = _ButtonContent(label: label, icon: icon, isLoading: isLoading);

    final Widget button = switch (variant) {
      TivoqButtonVariant.primary => FilledButton(onPressed: callback, child: child),
      TivoqButtonVariant.secondary => OutlinedButton(onPressed: callback, child: child),
      TivoqButtonVariant.ghost => TextButton(onPressed: callback, child: child),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({required this.label, required this.icon, required this.isLoading});

  final String label;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2.2));
    }
    if (icon == null) return Text(label);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: TivoqSpacing.sm),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
