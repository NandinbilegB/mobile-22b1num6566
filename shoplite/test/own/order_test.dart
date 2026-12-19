import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/models/cart.dart';
import 'package:shoplite/models/order.dart';
import 'package:shoplite/models/product.dart';

Order _order(DeliveryMethod delivery) => Order(
  createdAt: DateTime(2026, 12, 1),
  customerName: 'Бат',
  phone: '99112233',
  address: 'БЗД 3-р хороо, 12-р байр',
  delivery: delivery,
  items: const [
    OrderItem(productId: 1, title: 'A', price: 10.0, quantity: 2),
    OrderItem(productId: 2, title: 'B', price: 5.5, quantity: 1),
  ],
);

void main() {
  test('Order.total: барааны дүн + хүргэлтийн төлбөр', () {
    // 10*2 + 5.5 = 25.5
    expect(_order(DeliveryMethod.standard).total, 30.5); // +5
    expect(_order(DeliveryMethod.express).total, 40.5); // +15
  });

  test('Order.fromCart: хөнгөлөлттэй үнийг захиалгад хадгална', () {
    const product = Product(
      id: 1,
      title: 'Тест бараа',
      price: 100,
      discountPercentage: 20,
      stock: 5,
    );

    final order = Order.fromCart(
      [const CartItem(product, 2)],
      customerName: ' Бат ',
      phone: '99112233',
      address: 'БЗД 3-р хороо, 12-р байр',
      delivery: DeliveryMethod.standard,
      now: DateTime(2026, 12, 1),
    );

    expect(order.items.single.price, 80.0); // 100 - 20%
    expect(order.customerName, 'Бат'); // trim хийгдсэн
    expect(order.total, 165.0); // 80*2 + 5
  });
}
