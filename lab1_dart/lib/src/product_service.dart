// Даалгавар 5 — Asynchronous програмчлал:
// Future, async/await, алдаа барих.

// JSON өгөгдөл задлахад ашиглана.
import 'dart:convert';

import 'order_status.dart';
import 'product.dart';

/// dummyjson.com-ийн бүтэцтэй жишээ өгөгдөл.
const sampleProductsJson = '''
[
  {"id": 1, "title": "Wireless Headphones", "description": "Bluetooth 5.3, 30 цагийн батарей",
   "price": 59.99, "discountPercentage": 10, "rating": 4.5, "stock": 12,
   "category": "electronics", "thumbnail": ""},
  {"id": 2, "title": "Smart Watch", "description": "Зүрхний цохилт, алхам тоолуур",
   "price": 120, "discountPercentage": 15.5, "rating": 4.2, "stock": 0,
   "category": "electronics", "thumbnail": ""},
  {"id": 3, "title": "Leather Backpack", "description": "Арьсан үүргэвч",
   "price": 45.5, "rating": 4.8, "stock": 7, "category": "fashion"},
  {"id": 4, "title": "Running Shoes", "price": 89.9, "discountPercentage": 20,
   "rating": 4.6, "stock": 3, "category": "sports"},
  {"id": 5, "title": "Desk Lamp", "description": "LED ширээний гэрэл",
   "price": 25, "rating": 3.9, "stock": 20, "category": "home"}
]
''';

class ProductService {
  // Өгөгдөл авахад зарцуулах хүлээлгийн хугацаа.
  final Duration delay;

  // Сүлжээний алдаа гаргах эсэхийг удирдана.
  final bool shouldFail;

  ProductService({
    this.delay = const Duration(milliseconds: 300),
    this.shouldFail = false,
  });

  /// 5.1 Барааны мэдээллийг асинхрон байдлаар авах.
  Future<List<Product>> fetchProducts() async {
    // Сүлжээний хүсэлт хийж байгаа мэт тодорхой хугацаанд хүлээнэ.
    await Future.delayed(delay);

    // shouldFail true байвал зориудаар алдаа үүсгэнэ.
    if (shouldFail) {
      throw Exception('Сүлжээний алдаа');
    }

    // JSON текстийг Dart-ийн List хэлбэрт хөрвүүлнэ.
    final decodedData = jsonDecode(sampleProductsJson) as List<dynamic>;

    // List доторх JSON объект бүрийг Product объект болгоно.
    final products = decodedData.map((item) {
      return Product.fromJson(item as Map<String, dynamic>);
    }).toList();

    // Боловсруулсан барааны жагсаалтыг буцаана.
    return products;
  }

  /// 5.2 Барааны гарчгаар хайлт хийх.
  Future<List<Product>> searchProducts(String query) async {
    // fetchProducts() дуусахыг хүлээж барааны жагсаалтыг авна.
    final products = await fetchProducts();

    // Хайлтын утга хоосон бол бүх барааг буцаана.
    if (query.trim().isEmpty) {
      return products;
    }

    // Хайх үгийг жижиг үсэг болгон хувиргана.
    final searchText = query.toLowerCase();

    // Барааны гарчгийг жижиг үсэг болгон хайлтын үгтэй харьцуулна.
    // contains() нь гарчиг дотор хайлтын үг байгаа эсэхийг шалгана.
    return products.where((product) {
      return product.title.toLowerCase().contains(searchText);
    }).toList();
  }
}

/// 5.3 Бараа ачаалж, UI-д харуулах мессеж буцаана.
Future<String> loadProductsMessage(ProductService service) async {
  try {
    // Барааны мэдээллийг авах үйлдэл дуусахыг хүлээнэ.
    final products = await service.fetchProducts();

    // Амжилттай бол барааны тоог мессежид оруулна.
    return 'Ачааллаа: ${products.length} бараа';
  } catch (error) {
    // Алдаа гарвал алдааны мэдээллийг текст болгон буцаана.
    return 'Алдаа: $error';
  }
}

/// БОНУС B1 — Захиалгын явцыг Stream-ээр дамжуулна.
///
/// from төлөвөөс эхлэн дараагийн төлөвүүдийг хугацааны
/// зайтайгаар нэг нэгээр нь дамжуулна.
Stream<OrderStatus> trackOrder(
  OrderStatus from, {
  Duration step = const Duration(milliseconds: 200),
}) async* {
  // Эхний төлөвийг Stream-ээр дамжуулна.
  var currentStatus = from;
  yield currentStatus;

  // Дараагийн төлөв байгаа хугацаанд давталтыг үргэлжлүүлнэ.
  while (currentStatus.next != null) {
    // Дараагийн төлөв рүү шилжихээс өмнө хүлээнэ.
    await Future.delayed(step);

    // Одоогийн төлөвийг дараагийн төлөвөөр шинэчилнэ.
    currentStatus = currentStatus.next!;

    // Шинэ төлөвийг Stream-ээр дамжуулна.
    yield currentStatus;
  }
}
