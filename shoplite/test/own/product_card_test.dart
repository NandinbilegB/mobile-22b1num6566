import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/widgets/product_card.dart';

Future<void> _pump(
  WidgetTester tester,
  Product product, {
  VoidCallback? onTap,
}) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 220,
            height: 320,
            child: ProductCard(product: product, onTap: onTap),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets(
    'ProductCard: хөнгөлөлттэй бараанд -20% шошго, гарчиг харагдана',
    (tester) async {
      await _pump(
        tester,
        const Product(
          id: 1,
          title: 'Тест бараа',
          price: 100,
          discountPercentage: 20,
          stock: 5,
          rating: 4,
        ),
      );

      expect(find.text('Тест бараа'), findsOneWidget);
      expect(find.text('-20%'), findsOneWidget);
      expect(find.text('Дууссан'), findsNothing);
    },
  );

  testWidgets(
    'ProductCard: нөөцгүй бараанд «Дууссан» шошго, хөнгөлөлтгүй бол -% байхгүй',
    (tester) async {
      await _pump(
        tester,
        const Product(id: 2, title: 'Дууссан бараа', price: 50, stock: 0),
      );

      expect(find.text('Дууссан'), findsOneWidget);
      expect(find.textContaining('%'), findsNothing);
    },
  );
}
