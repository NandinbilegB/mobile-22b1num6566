// Лаборатори 5 — Даалгавар B1. Захиалгын модель.

import 'cart.dart';
import 'order_status.dart';

/// Хүргэлтийн төрөл ба үнэ (бэлэн).
enum DeliveryMethod {
  standard('Энгийн (2–3 хоног)', 5),
  express('Шуурхай (24 цаг)', 15);

  const DeliveryMethod(this.label, this.fee);

  final String label;
  final double fee;
}

/// Мөнгөн дүнг 2 орон хүртэл тоймлоно (бэлэн).
double _round2(double v) => (v * 100).round() / 100;

/// Захиалгын нэг мөр. Үнийг захиалах үеийнхээр нь хадгална —
/// дараа нь барааны үнэ өөрчлөгдсөн ч түүх өөрчлөгдөхгүй.
class OrderItem {
  final int productId;
  final String title;
  final double price; // хөнгөлөлттэй нэгжийн үнэ
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
  });

  /// 1.1 Мөрийн дүн = price × quantity, 2 орон хүртэл тоймлосон (_round2).
  double get subtotal => _round2(price * quantity);

  /// 1.3 order_items хүснэгтийн мөр.
  Map<String, Object?> toMap(int orderId) {
    return {
      'order_id': orderId,
      'product_id': productId,
      'title': title,
      'price': price,
      'quantity': quantity,
    };
  }

  /// 1.4 toMap-ийн эсрэг.
  factory OrderItem.fromMap(Map<String, Object?> map) {
    return OrderItem(
      productId: map['product_id'] as int,
      title: map['title'] as String,
      price: (map['price'] as num).toDouble(),
      quantity: map['quantity'] as int,
    );
  }
}

class Order {
  final int? id; // DB-д хадгалсны дараа олгогдоно
  final DateTime createdAt;
  final OrderStatus status;
  final String customerName;
  final String phone;
  final String address;
  final DeliveryMethod delivery;
  final List<OrderItem> items;

  const Order({
    this.id,
    required this.createdAt,
    this.status = OrderStatus.pending,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.delivery,
    required this.items,
  });

  /// 1.1 Сагсны мөрүүдээс шинэ захиалга үүсгэнэ.
  factory Order.fromCart(
    List<CartItem> cartItems, {
    required String customerName,
    required String phone,
    required String address,
    required DeliveryMethod delivery,
    DateTime? now,
  }) {
    return Order(
      createdAt: now ?? DateTime.now(),
      customerName: customerName.trim(),
      phone: phone.trim(),
      address: address.trim(),
      delivery: delivery,
      items: [
        for (final c in cartItems)
          OrderItem(
            productId: c.product.id,
            title: c.product.title,
            price: c.product.discountedPrice,
            quantity: c.quantity,
          ),
      ],
    );
  }

  /// 1.2 Барааны нийт дүн (мөрүүдийн subtotal-ийн нийлбэр, _round2).
  double get itemsTotal =>
      _round2(items.fold(0.0, (sum, i) => sum + i.subtotal));

  /// 1.2 Нийт дүн = itemsTotal + delivery.fee (_round2).
  double get total => _round2(itemsTotal + delivery.fee);

  /// 1.1 Нийт ширхэг (quantity-ийн нийлбэр).
  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  /// 1.3 orders хүснэгтийн мөр (items тусдаа хүснэгтэд).
  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'created_at': createdAt.toIso8601String(),
      'status': status.name,
      'customer_name': customerName,
      'phone': phone,
      'address': address,
      'delivery': delivery.name,
      'total': total,
    };
  }

  /// 1.4 toMap-ийн эсрэг.
  factory Order.fromMap(Map<String, Object?> map, List<OrderItem> items) {
    return Order(
      id: map['id'] as int?,
      createdAt: DateTime.parse(map['created_at'] as String),
      status: OrderStatus.values.byName(map['status'] as String),
      customerName: map['customer_name'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      delivery: DeliveryMethod.values.byName(map['delivery'] as String),
      items: items,
    );
  }

  /// Зарим талбарыг сольсон хуулбар (бэлэн).
  Order copyWith({int? id, OrderStatus? status}) => Order(
    id: id ?? this.id,
    createdAt: createdAt,
    status: status ?? this.status,
    customerName: customerName,
    phone: phone,
    address: address,
    delivery: delivery,
    items: items,
  );
}
