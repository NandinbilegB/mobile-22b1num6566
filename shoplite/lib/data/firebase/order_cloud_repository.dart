// Лаборатори 6 — Даалгавар C1–C4. Cloud Firestore захиалга.

// cloud_firestore-д ч `Order` (индексийн эрэмбэ) гэсэн класс бий → hide.
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../models/order.dart';
import '../../models/order_status.dart';

/// Захиалгыг Cloud Firestore-д хадгална.
///
///   users/{uid}/orders/{cloudKey}
///
/// Хэрэглэгч бүрийн өгөгдөл өөрийн `users/{uid}` дор байдаг тул
/// Security Rules-ээр «зөвхөн өөрийнхөө өгөгдлийг» гэж хязгаарлахад хялбар.
class OrderCloudRepository {
  OrderCloudRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _orders(String uid) =>
      _db.collection('users').doc(uid).collection('orders');

  /// C1. Захиалгыг upload хийж баримтын id-г буцаана. `set` + тогтмол id тул
  /// дахин дуудахад давхардахгүй, зөвхөн дарж бичнэ (idempotent).
  Future<String> upload(String uid, Order order) async {
    final doc = _orders(uid).doc(order.cloudKey);
    await doc.set({
      ...order.toFirestore(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return doc.id;
  }

  /// C2. Олон захиалгыг нэг batch-аар (атомар) upload хийнэ.
  Future<int> uploadAll(String uid, List<Order> orders) async {
    if (orders.isEmpty) return 0;
    final batch = _db.batch();
    for (final o in orders) {
      batch.set(_orders(uid).doc(o.cloudKey), {
        ...o.toFirestore(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    return orders.length;
  }

  /// C3. Бодит цагийн жагсаалт — шинэ нь эхэндээ. Өөр төхөөрөмжөөс нэмсэн
  /// захиалга ч автоматаар орж ирнэ (snapshots()).
  Stream<List<Order>> watch(String uid) => _orders(uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map(
        (snap) => [
          for (final d in snap.docs) Order.fromFirestore(d.id, d.data()),
        ],
      );

  /// C4. Захиалгын төлвийг шинэчилнэ.
  Future<void> updateStatus(String uid, String remoteId, OrderStatus status) =>
      _orders(uid).doc(remoteId).update({
        'status': status.name,
        'updatedAt': FieldValue.serverTimestamp(),
      });
}
