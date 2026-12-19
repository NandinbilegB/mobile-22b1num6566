import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shoplite/data/product_repository.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/models/product_page.dart';
import 'package:shoplite/providers/catalog_provider.dart';

class MockProductRepository extends Mock implements ProductRepository {}

Product _p(int id) => Product(id: id, title: 'Бараа $id', price: 10, stock: 1);

void main() {
  late MockProductRepository repo;

  setUp(() => repo = MockProductRepository());

  test(
    'refresh: эхний хуудсыг skip: 0-ээр авч, хоосон бол hasMore=false',
    () async {
      // CatalogProvider category-г үргэлж дамжуулдаг тул category: null гэж stub хийнэ
      when(() => repo.fetchProducts(limit: 10, skip: 0, category: null))
          .thenAnswer(
            (_) async =>
                const ProductPage(products: [], total: 0, skip: 0, limit: 10),
          );
      final catalog = CatalogProvider(repo, pageSize: 10);

      await catalog.refresh();

      expect(catalog.hasMore, isFalse);
      expect(catalog.products, isEmpty);
      expect(catalog.isLoading, isFalse);
      verify(() => repo.fetchProducts(limit: 10, skip: 0, category: null))
          .called(1);
    },
  );

  test(
    'loadMore: skip = одоогийн барааны тоо, дараагийн хуудсыг нэмнэ',
    () async {
      when(
        () => repo.fetchProducts(limit: 2, skip: 0, category: null),
      ).thenAnswer(
        (_) async =>
            ProductPage(products: [_p(1), _p(2)], total: 4, skip: 0, limit: 2),
      );
      when(
        () => repo.fetchProducts(limit: 2, skip: 2, category: null),
      ).thenAnswer(
        (_) async =>
            ProductPage(products: [_p(3), _p(4)], total: 4, skip: 2, limit: 2),
      );
      final catalog = CatalogProvider(repo, pageSize: 2);

      await catalog.refresh();
      expect(catalog.hasMore, isTrue);

      await catalog.loadMore();

      expect(catalog.products.map((p) => p.id), [1, 2, 3, 4]);
      expect(catalog.hasMore, isFalse); // 4 ширхэг / нийт 4
      verify(() => repo.fetchProducts(limit: 2, skip: 2, category: null))
          .called(1);
    },
  );

  test('setCategory: сонгосон ангиллаар repository-г дуудна', () async {
    when(() => repo.fetchProducts(limit: 10, skip: 0, category: 'beauty'))
        .thenAnswer(
          (_) async =>
              ProductPage(products: [_p(1)], total: 1, skip: 0, limit: 10),
        );
    final catalog = CatalogProvider(repo, pageSize: 10);

    await catalog.setCategory('beauty');

    expect(catalog.category, 'beauty');
    expect(catalog.products.length, 1);
    verify(() => repo.fetchProducts(limit: 10, skip: 0, category: 'beauty'))
        .called(1);
  });
}
