// Даалгавар 4 — Enhanced enum ба switch expression.

// Захиалгын боломжит төлөвүүдийг тодорхойлно.
enum OrderStatus {
  pending('Хүлээгдэж буй'),
  paid('Төлөгдсөн'),
  shipped('Хүргэлтэд гарсан'),
  delivered('Хүргэгдсэн'),
  cancelled('Цуцлагдсан');

  // Enum-ийн төлөв бүр монгол нэртэй байна.
  const OrderStatus(this.label);

  /// Хэрэглэгчид харуулах монгол нэр.
  final String label;

  /// 4.1 Захиалгын дараагийн төлөвийг буцаана.
  ///
  /// pending → paid → shipped → delivered
  /// delivered, cancelled → null
  OrderStatus? get next {
    // Switch expression ашиглан одоогийн төлөвийг шалгана.
    return switch (this) {
      // Хүлээгдэж буй захиалга төлөгдсөн төлөвт шилжинэ.
      OrderStatus.pending => OrderStatus.paid,

      // Төлөгдсөн захиалга хүргэлтэд гарсан төлөвт шилжинэ.
      OrderStatus.paid => OrderStatus.shipped,

      // Хүргэлтэд гарсан захиалга хүргэгдсэн төлөвт шилжинэ.
      OrderStatus.shipped => OrderStatus.delivered,

      // Хүргэгдсэн болон цуцлагдсан захиалга цааш шилжихгүй.
      OrderStatus.delivered => null,
      OrderStatus.cancelled => null,
    };
  }

  /// 4.2 Зөвхөн pending, paid төлөвтэй захиалгыг цуцалж болно.
  bool get canCancel {
    // Pending эсвэл paid бол true, бусад тохиолдолд false.
    return switch (this) {
      OrderStatus.pending => true,
      OrderStatus.paid => true,
      OrderStatus.shipped => false,
      OrderStatus.delivered => false,
      OrderStatus.cancelled => false,
    };
  }
}
