import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/models/cart.dart';
import 'package:shoplite/models/product.dart';
import 'package:shoplite/providers/cart_provider.dart';

const _product = Product(
  id: 1,
  title: 'Тест бараа',
  price: 10,
  discountPercentage: 10,
  stock: 5,
);

void main() {
  test(
    'CartProvider: нэг барааг 2 удаа нэмэхэд мөр давхардахгүй, тоо нэмэгдэнэ',
    () {
      final cart = CartProvider();

      cart.add(_product);
      cart.add(_product);

      expect(cart.items.length, 1);
      expect(cart.quantityOf(1), 2);
      expect(cart.totalQuantity, 2);
    },
  );

  test('CartProvider: нийт дүн хөнгөлөлттэй үнээр тооцогдоно', () {
    final cart = CartProvider();

    cart.add(_product, quantity: 3); // 10 * 0.9 = 9.0

    expect(cart.totalPrice, 27.0);
  });

  test('CartProvider: нөөцөөс хэтэрвэл OutOfStockException шиднэ, сагс өөрчлөгдөхгүй', () {
    final cart = CartProvider();
    cart.add(_product, quantity: 5);

    expect(() => cart.add(_product), throwsA(isA<OutOfStockException>()));
    expect(cart.quantityOf(1), 5);
  });

  test('CartProvider: өөрчлөлт болгонд notifyListeners дуудагдана', () {
    final cart = CartProvider();
    var calls = 0;
    cart.addListener(() => calls++);

    cart.add(_product);
    cart.decrease(1); // тоо 0 болж мөр устна
    cart.clear();

    expect(calls, 3);
    expect(cart.isEmpty, isTrue);
  });
}
