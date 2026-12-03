import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../application/catalog_providers.dart';
import 'widgets/product_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.initialCategory});

  final String? initialCategory;

  static const Duration debounce = Duration(milliseconds: 350);

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _scroll = ScrollController();
  Timer? _debounce;

  ProductSearchController get _controller => ref.read(productSearchProvider(widget.initialCategory).notifier);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.position.extentAfter < 600) _controller.loadMore();
  }

  void _onTextChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(SearchScreen.debounce, () => _controller.setText(value));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productSearchProvider(widget.initialCategory));

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: TivoqSpacing.lg),
          child: TivoqTextField(
            hint: 'İşlemci, ekran kartı, model, MPN ara…',
            prefixIcon: Icons.search_rounded,
            textInputAction: TextInputAction.search,
            onChanged: _onTextChanged,
            onSubmitted: (value) {
              _debounce?.cancel();
              _controller.setText(value);
            },
          ),
        ),
      ),
      body: ContentFrame(
        child: Column(
          children: [
            _CategoryChips(selected: state.category, onSelected: _controller.setCategory),
            Expanded(child: _Results(state: state, scroll: _scroll, onRetry: _controller.retry)),
          ],
        ),
      ),
    );
  }
}

class _CategoryChips extends ConsumerWidget {
  const _CategoryChips({required this.selected, required this.onSelected});

  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Kategoriler yüklenemezse filtre satırı gizlenir; arama yine çalışır.
    final categories = ref.watch(categoriesProvider).value ?? const [];
    if (categories.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: TivoqSpacing.lg, vertical: TivoqSpacing.sm),
        children: [
          _chip('Tümü', selected == null, () => onSelected(null)),
          for (final c in categories) _chip(c.name, selected == c.code, () => onSelected(c.code)),
        ],
      ),
    );
  }

  Widget _chip(String label, bool isSelected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: TivoqSpacing.sm),
        child: ChoiceChip(label: Text(label), selected: isSelected, onSelected: (_) => onTap()),
      );
}

class _Results extends StatelessWidget {
  const _Results({required this.state, required this.scroll, required this.onRetry});

  final ProductListState state;
  final ScrollController scroll;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.isInitialLoad) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.items.isEmpty && state.error != null) {
      return _ErrorView(message: state.error!.message, onRetry: onRetry);
    }
    if (state.isEmptyResult) {
      return const Padding(
        padding: TivoqSpacing.screen,
        child: EmptyState(
          icon: Icons.search_off_rounded,
          title: 'Sonuç bulunamadı',
          message: 'Farklı bir ad, model veya üretici parça numarası (MPN) deneyin.',
        ),
      );
    }

    final hasDemo = state.items.any((p) => p.demo);
    final footer = state.error != null
        ? _ErrorView(message: state.error!.message, onRetry: onRetry, compact: true)
        : state.isLoading
            ? const Padding(
                padding: EdgeInsets.all(TivoqSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              )
            : null;

    return ListView(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(TivoqSpacing.lg, 0, TivoqSpacing.lg, TivoqSpacing.xxl),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: TivoqSpacing.sm),
          child: Text('${state.totalElements} ürün', style: Theme.of(context).textTheme.labelMedium),
        ),
        if (hasDemo) const _DemoNotice(),
        for (final p in state.items)
          Padding(
            padding: const EdgeInsets.only(bottom: TivoqSpacing.sm),
            child: ProductCard(product: p, onTap: () => context.push(Routes.product(p.id))),
          ),
        ?footer,
      ],
    );
  }
}

class _DemoNotice extends StatelessWidget {
  const _DemoNotice();

  @override
  Widget build(BuildContext context) {
    final colors = context.statusColors.caution;
    return Container(
      margin: const EdgeInsets.only(bottom: TivoqSpacing.md),
      padding: const EdgeInsets.all(TivoqSpacing.md),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: TivoqRadius.mdAll,
        border: Border.all(color: colors.border),
      ),
      child: Text(
        'Demo katalog: teknik özellikler üretici kaynaklarıyla henüz doğrulanmadı, fiyat ve stok bilgisi yok.',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.foreground),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry, this.compact = false});

  final String message;
  final VoidCallback onRetry;
  final bool compact;

  @override
  Widget build(BuildContext context) => EmptyState(
        compact: compact,
        icon: Icons.cloud_off_rounded,
        title: 'Ürünler yüklenemedi',
        message: message,
        action: TivoqButton(label: 'Tekrar dene', icon: Icons.refresh_rounded, onPressed: onRetry),
      );
}
