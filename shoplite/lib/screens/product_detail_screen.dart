import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/sample_products.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/price_tag.dart';
import '../widgets/product_image.dart';
import '../widgets/rating_stars.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    Product? product;

    for (final item in sampleProducts) {
      if (item.id == productId) {
        product = item;
        break;
      }
    }

    // Бараа олдохгүй үед
    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Бараа олдсонгүй')),
      );
    }

    final selectedProduct = product;

    // Дуртай эсэхийг шалгах
    final isFavorite = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(selectedProduct.id),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedProduct.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              context.read<FavoritesProvider>().toggle(selectedProduct);
            },
          ),
        ],
      ),

      // Барааны дэлгэрэнгүй мэдээлэл
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Зургийн хэмжээг хязгаарласан
          Center(
            child: SizedBox(
              width: double.infinity,
              height: 240,
              child: Hero(
                tag: 'product-${selectedProduct.id}',
                child: ProductImage(
                  url: selectedProduct.thumbnail,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            selectedProduct.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),

          const SizedBox(height: 8),

          RatingStars(rating: selectedProduct.rating),

          const SizedBox(height: 12),

          PriceTag(product: selectedProduct),

          const SizedBox(height: 12),

          Row(
            children: [
              Icon(
                selectedProduct.stock > 0 ? Icons.check_circle : Icons.cancel,
                color: selectedProduct.stock > 0 ? Colors.green : Colors.red,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                selectedProduct.stock > 0
                    ? 'Нөөцөд: ${selectedProduct.stock} ширхэг'
                    : 'Нөөц дууссан',
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            'Барааны тайлбар',
            style: Theme.of(context).textTheme.titleMedium,
          ),

          const SizedBox(height: 8),

          Text(
            selectedProduct.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),

          const SizedBox(height: 20),
        ],
      ),

      // Сагсанд нэмэх товч
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: FilledButton.icon(
          onPressed: selectedProduct.stock <= 0
              ? null
              : () {
                  try {
                    context.read<CartProvider>().add(selectedProduct);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Сагсанд нэмэгдлээ')),
                    );
                  } on OutOfStockException {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Нөөц хүрэлцэхгүй байна')),
                    );
                  }
                },
          icon: const Icon(Icons.add_shopping_cart),
          label: const Text('Сагсанд нэмэх'),
        ),
      ),
    );
  }
}
