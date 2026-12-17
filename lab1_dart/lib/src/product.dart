/// Үнийг "$12.50" хэлбэрээр форматлана.
extension PriceFormat on double {
  // TODO 2.6
  String get asPrice => '\$${toStringAsFixed(2)}';
}

class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String category;
  final String thumbnail;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    this.description = '',
    this.discountPercentage = 0,
    this.rating = 0,
    this.stock = 0,
    this.category = '',
    this.thumbnail = '',
  });

  /// 2.1 JSON Map-аас Product үүсгэнэ.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String? ?? '',
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      category: json['category'] as String? ?? '',
      thumbnail: json['thumbnail'] as String? ?? '',
    );
  }

  /// 2.2 Product-ийг JSON Map болгоно.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating': rating,
      'stock': stock,
      'category': category,
      'thumbnail': thumbnail,
    };
  }

  /// 2.3 Хөнгөлөлт хассан үнэ тооцоолно.
  double get discountedPrice {
    final result = price * (1 - discountPercentage / 100);
    return (result * 100).round() / 100;
  }

  /// 2.4 Нөөцөд байгаа эсэх.
  bool get inStock {
    return stock > 0;
  }

  /// 2.5 Шинэ Product хуулбар үүсгэнэ.
  Product copyWith({double? price, int? stock}) {
    return Product(
      id: id,
      title: title,
      description: description,
      price: price ?? this.price,
      discountPercentage: discountPercentage,
      rating: rating,
      stock: stock ?? this.stock,
      category: category,
      thumbnail: thumbnail,
    );
  }

  // Хоёр Product-ийн id ижил бол тэнцүү гэж үзнэ.
  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Product(#$id $title, \$$price)';
}
