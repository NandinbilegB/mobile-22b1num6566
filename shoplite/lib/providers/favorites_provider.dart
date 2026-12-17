import 'package:flutter/foundation.dart';

import '../models/product.dart';

class FavoritesProvider extends ChangeNotifier {
  final Map<int, Product> _items = {};

  List<Product> get items => List.unmodifiable(_items.values);
  int get count => _items.length;

  // B6: Дуртай эсэхийг шалгах
  bool isFavorite(int productId) {
    return _items.containsKey(productId);
  }

  // B7: Дуртайд нэмэх эсвэл хасах
  void toggle(Product product) {
    if (_items.containsKey(product.id)) {
      _items.remove(product.id);
    } else {
      _items[product.id] = product;
    }

    notifyListeners();
  }
}
