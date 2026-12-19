import 'package:flutter/foundation.dart';

import '../models/cart.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  CartProvider([Cart? cart]) : _cart = cart ?? Cart();

  final Cart _cart;

  List<CartItem> get items => _cart.items;
  bool get isEmpty => _cart.isEmpty;
  int get totalQuantity => _cart.totalQuantity;
  double get totalPrice => _cart.totalPrice;

  // B1: Барааны тоо ширхэгийг олох
  int quantityOf(int productId) {
    for (final item in items) {
      if (item.product.id == productId) {
        return item.quantity;
      }
    }
    return 0;
  }

  // B2: Сагсанд бараа нэмэх
  void add(Product product, {int quantity = 1}) {
    _cart.add(product, quantity: quantity);
    notifyListeners();
  }

  // B3: Тоо ширхэг бууруулах
  void decrease(int productId) {
    _cart.decrease(productId);
    notifyListeners();
  }

  // B4: Барааг сагснаас устгах
  void remove(int productId) {
    _cart.remove(productId);
    notifyListeners();
  }

  // B5: Сагс хоослох
  void clear() {
    _cart.clear();
    notifyListeners();
  }
}
