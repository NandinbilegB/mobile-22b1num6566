// Даалгавар 3 — Сагс.
// 3-р долоо хоногт энэ логикийг Provider-тай холбоно.

import 'product.dart';

/// Барааны нөөц хүрэлцэхгүй үед шидэгдэх тусгай алдаа.
class OutOfStockException implements Exception {
  // Алдаа гарсан барааны мэдээлэл.
  final Product product;

  // Хэрэглэгчийн хүссэн тоо ширхэг.
  final int requested;

  OutOfStockException(this.product, this.requested);

  @override
  String toString() =>
      '${product.title}: $requested ширхэг хүссэн, нөөцөд ${product.stock} байна';
}

/// Сагсанд байгаа нэг барааны мөр.
class CartItem {
  // Барааны дэлгэрэнгүй мэдээлэл.
  final Product product;

  // Сагсанд байгаа тухайн барааны тоо.
  final int quantity;

  const CartItem(this.product, this.quantity);

  /// 3.1 Мөрийн дүн = хөнгөлөлттэй үнэ × тоо ширхэг.
  double get subtotal {
    // Нэг барааны хөнгөлөлттэй үнийг тоо ширхэгээр үржүүлнэ.
    return product.discountedPrice * quantity;
  }
}

/// Хэрэглэгчийн сагсны үндсэн класс.
class Cart {
  // productId → CartItem гэсэн бүтэцтэй Map.
  // Ингэснээр нэг бараа сагсанд давхар мөр үүсгэхгүй.
  final Map<int, CartItem> _items = {};

  /// Сагсны бараануудыг гаднаас өөрчлөх боломжгүй жагсаалт болгон буцаана.
  List<CartItem> get items => List.unmodifiable(_items.values);

  /// Сагс хоосон эсэхийг шалгана.
  bool get isEmpty => _items.isEmpty;

  /// 3.2 Сагсанд байгаа нийт ширхэг.
  int get totalQuantity {
    // fold нь жагсаалтын бүх элементийг нэг утга болгон нэгтгэнэ.
    // 0-ээс эхлээд CartItem бүрийн quantity-г нэмж тооцно.
    return _items.values.fold(
      0,
      (total, item) => total + item.quantity,
    );
  }

  /// 3.3 Сагсны нийт дүнг 2 орны нарийвчлалтай тоймлоно.
  double get totalPrice {
    // Бүх CartItem-ийн subtotal-ийг хооронд нь нэмнэ.
    final total = _items.values.fold(
      0.0,
      (sum, item) => sum + item.subtotal,
    );

    // Аравтын хоёр орны нарийвчлалтай болгоно.
    return (total * 100).round() / 100;
  }

  /// 3.4 Сагсанд бараа нэмэх.
  void add(Product product, {int quantity = 1}) {
    // Нэмэх тоо 0 эсвэл сөрөг байж болохгүй.
    if (quantity <= 0) {
      throw ArgumentError('Тоо ширхэг 0-ээс их байх ёстой.');
    }

    // Тухайн бараа сагсанд өмнө нь байгаа эсэхийг шалгана.
    final existingItem = _items[product.id];

    // Өмнө байсан тоо дээр шинээр нэмэх тоог нэмнэ.
    final newQuantity = (existingItem?.quantity ?? 0) + quantity;

    // Нийт хүссэн тоо барааны нөөцөөс хэтэрсэн эсэхийг шалгана.
    if (newQuantity > product.stock) {
      // Алдаа шидэх үед сагсанд ямар нэг өөрчлөлт ороогүй байна.
      throw OutOfStockException(product, newQuantity);
    }

    // Нөөц хүрэлцэж байвал сагсанд шинэчлэн хадгална.
    // Байгаа барааны мөрийг шинэ тоогоор солино.
    _items[product.id] = CartItem(product, newQuantity);
  }

  /// 3.5 Барааны тоог 1-ээр хасна.
  /// Тоо 0 болбол тухайн мөрийг сагснаас устгана.
  void decrease(int productId) {
    // Сагсанд байгаа барааг хайна.
    final existingItem = _items[productId];

    // Бараа сагсанд байхгүй бол юу ч хийхгүй.
    if (existingItem == null) {
      return;
    }

    // Одоогийн тооноос 1-ийг хасна.
    final newQuantity = existingItem.quantity - 1;

    // Тоо 0 болсон бол барааг сагснаас устгана.
    if (newQuantity <= 0) {
      _items.remove(productId);
    } else {
      // Тоо 0-ээс их хэвээр байвал шинэ тоотой CartItem үүсгэнэ.
      _items[productId] = CartItem(
        existingItem.product,
        newQuantity,
      );
    }
  }

  /// Барааг ID-аар нь сагснаас бүрэн устгана.
  void remove(int productId) => _items.remove(productId);

  /// Сагсыг бүхэлд нь хоосолно.
  void clear() => _items.clear();
}
