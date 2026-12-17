// Каталогт ашиглах цэвэр (pure) функцүүд — виджетгүйгээр тестлэхэд хялбар.
// Даалгавар B1–B3. Тест: flutter test test/lab2_test.dart --plain-name "2. Туслах функц"

import '../models/product.dart';

/// B1. Дэлгэцийн өргөнөөс хамаарч grid-ийн баганын тоог буцаана.
/// < 600 → 2, 600–899 → 3, ≥ 900 → 4.
int gridColumnCount(double width) {
  if (width < 600) {
    return 2;
  } else if (width < 900) {
    return 3;
  } else {
    return 4;
  }
}

/// B2. Барааны ангиллуудыг давхардалгүй, цагаан толгойн дарааллаар буцаана.
/// Хоосон ('') ангиллыг оруулахгүй.
List<String> categoriesOf(Iterable<Product> products) {
  final categories = <String>{
    for (final product in products)
      if (product.category.isNotEmpty) product.category,
  };

  return categories.toList()..sort();
}

/// B3. Ангилал болон хайлтын үгээр шүүнэ.
/// - [category] null бол бүх ангилал.
/// - [query]-г гарчигт том, жижиг үсэг ялгахгүйгээр хайна.
/// - Эхлэл, төгсгөлийн зайг тооцохгүй.
/// - Хоосон хайлтын үг бол шүүхгүй.
List<Product> filterProducts(
  Iterable<Product> products, {
  String? category,
  String query = '',
}) {
  final normalizedQuery = query.trim().toLowerCase();

  return products
      .where((product) => category == null || product.category == category)
      .where(
        (product) =>
            normalizedQuery.isEmpty ||
            product.title.toLowerCase().contains(normalizedQuery),
      )
      .toList();
}
