import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/features/catalog/application/catalog_providers.dart';
import 'package:tivoq/features/catalog/data/catalog_repository.dart';

import 'fake_catalog_repository.dart';

void main() {
  late FakeCatalogRepository repo;
  late ProviderContainer container;

  ProductListState read([String? category]) => container.read(productSearchProvider(category));
  ProductSearchController ctrl([String? category]) => container.read(productSearchProvider(category).notifier);

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() {
    repo = FakeCatalogRepository(total: 45);
    container = ProviderContainer(overrides: [catalogRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(container.dispose);
  });

  test('ilk sayfayı başlangıç kategorisiyle yükler', () async {
    final sub = container.listen(productSearchProvider('GPU'), (_, _) {});
    addTearDown(sub.close);
    expect(read('GPU').isInitialLoad, isTrue);
    await settle();

    expect(read('GPU').items, hasLength(20));
    expect(read('GPU').totalElements, 45);
    expect(repo.searchCalls.single, (text: '', category: 'GPU', page: 0));
  });

  test('sonsuz kaydırma son sayfada durur', () async {
    final sub = container.listen(productSearchProvider(null), (_, _) {});
    addTearDown(sub.close);
    await settle();
    ctrl().loadMore();
    await settle();
    ctrl().loadMore();
    await settle();
    ctrl().loadMore(); // sonraki sayfa yok

    expect(read().items, hasLength(45));
    expect(read().hasMore, isFalse);
    expect(repo.searchCalls.map((c) => c.page), [0, 1, 2]);
  });

  test('filtre değişince liste baştan yüklenir', () async {
    final sub = container.listen(productSearchProvider(null), (_, _) {});
    addTearDown(sub.close);
    await settle();
    ctrl().loadMore();
    await settle();

    ctrl().setText('  ryzen ');
    await settle();
    expect(read().text, 'ryzen');
    expect(read().items, hasLength(20));
    expect(repo.searchCalls.last, (text: 'ryzen', category: null, page: 0));

    ctrl().setCategory('CPU');
    await settle();
    expect(repo.searchCalls.last, (text: 'ryzen', category: 'CPU', page: 0));
  });

  test('hata durumda gösterilir ve tekrar denenebilir', () async {
    repo.failSearch = true;
    final sub = container.listen(productSearchProvider(null), (_, _) {});
    addTearDown(sub.close);
    await settle();
    expect(read().error, isNotNull);
    expect(read().isLoading, isFalse);

    ctrl().loadMore(); // hata varken otomatik istemez
    expect(repo.searchCalls, hasLength(1));

    repo.failSearch = false;
    ctrl().retry();
    await settle();
    expect(read().error, isNull);
    expect(read().items, hasLength(20));
  });
}
