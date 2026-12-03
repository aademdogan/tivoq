import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../data/catalog_models.dart';
import '../data/catalog_repository.dart';

/// Kategoriler seyrek değişir; ekranlar arasında paylaşılır (autoDispose yok).
final categoriesProvider = FutureProvider<List<CatalogCategory>>(
  (ref) => ref.watch(catalogRepositoryProvider).fetchCategories(),
  retry: (retryCount, error) => null,
);

final productDetailProvider = FutureProvider.autoDispose.family<ProductDetail, String>(
  (ref, id) => ref.watch(catalogRepositoryProvider).fetchProduct(id),
  retry: (retryCount, error) => null,
);

/// Ürün listesi durumu: sayfalı, filtre değişince baştan yüklenir.
@immutable
class ProductListState {
  const ProductListState({
    this.text = '',
    this.category,
    this.items = const [],
    this.totalElements = 0,
    this.nextPage = 0,
    this.isLoading = false,
    this.error,
  });

  final String text;
  final String? category;
  final List<ProductSummary> items;
  final int totalElements;

  /// Yüklenecek sonraki sayfa; `null` ise liste sonuna gelindi.
  final int? nextPage;
  final bool isLoading;
  final ApiException? error;

  bool get isInitialLoad => isLoading && items.isEmpty;
  bool get hasMore => nextPage != null;
  bool get isEmptyResult => !isLoading && error == null && nextPage == null && items.isEmpty;

  ProductListState copyWith({
    List<ProductSummary>? items,
    int? totalElements,
    int? Function()? nextPage,
    bool? isLoading,
    ApiException? Function()? error,
  }) =>
      ProductListState(
        text: text,
        category: category,
        items: items ?? this.items,
        totalElements: totalElements ?? this.totalElements,
        nextPage: nextPage != null ? nextPage() : this.nextPage,
        isLoading: isLoading ?? this.isLoading,
        error: error != null ? error() : this.error,
      );
}

/// Arama + kategori filtresi + sonsuz kaydırma. Aile argümanı başlangıç kategorisidir (ör. ana ekrandan gelinen).
class ProductSearchController extends Notifier<ProductListState> {
  ProductSearchController(this.initialCategory);

  final String? initialCategory;
  CancelToken? _inFlight;

  @override
  ProductListState build() {
    ref.onDispose(() => _inFlight?.cancel());
    Future.microtask(_loadNext);
    return ProductListState(category: initialCategory, isLoading: true);
  }

  void setText(String text) {
    final normalized = text.trim();
    if (normalized == state.text) return;
    _restart(ProductListState(text: normalized, category: state.category, isLoading: true));
  }

  void setCategory(String? category) {
    if (category == state.category) return;
    _restart(ProductListState(text: state.text, category: category, isLoading: true));
  }

  /// Liste sonuna yaklaşıldığında çağrılır; yükleme sürerken veya hata varken tekrar istemez.
  void loadMore() {
    if (state.isLoading || !state.hasMore || state.error != null) return;
    state = state.copyWith(isLoading: true);
    _loadNext();
  }

  void retry() {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: () => null);
    _loadNext();
  }

  void _restart(ProductListState fresh) {
    _inFlight?.cancel();
    state = fresh;
    _loadNext();
  }

  Future<void> _loadNext() async {
    final page = state.nextPage;
    if (page == null) return;
    final request = state;
    final token = _inFlight = CancelToken();
    try {
      final result = await ref
          .read(catalogRepositoryProvider)
          .searchProducts(text: request.text, category: request.category, page: page, cancelToken: token);
      // Bu arada filtre değiştiyse eski yanıt atılır.
      if (!ref.mounted || token.isCancelled || !identical(_inFlight, token)) return;
      state = state.copyWith(
        items: [...state.items, ...result.items],
        totalElements: result.totalElements,
        nextPage: () => result.hasNext ? result.page + 1 : null,
        isLoading: false,
      );
    } on ApiException catch (e) {
      if (!ref.mounted || e.kind == ApiErrorKind.cancelled || !identical(_inFlight, token)) return;
      state = state.copyWith(isLoading: false, error: () => e);
    }
  }
}

final productSearchProvider =
    NotifierProvider.autoDispose.family<ProductSearchController, ProductListState, String?>(
  ProductSearchController.new,
);
