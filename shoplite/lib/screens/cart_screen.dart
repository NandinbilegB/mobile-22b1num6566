import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Сагс')),

      body: cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 64),
                  SizedBox(height: 12),
                  Text('Сагс хоосон байна'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                final product = item.product;

                return Dismissible(
                  key: ValueKey(product.id),
                  direction: DismissDirection.endToStart,

                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  onDismissed: (_) {
                    context.read<CartProvider>().remove(product.id);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.title} сагснаас хасагдлаа'),
                      ),
                    );
                  },

                  child: ListTile(
                    // Барааны зураг
                    leading: SizedBox(
                      width: 60,
                      height: 60,
                      child: ProductImage(url: product.thumbnail),
                    ),

                    // Барааны нэр
                    title: Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Барааны нийт үнэ
                    subtitle: Text(item.subtotal.asPrice),

                    // Тоо ширхэг нэмэх, хасах
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            context.read<CartProvider>().decrease(product.id);
                          },
                        ),

                        Text('${item.quantity}'),

                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () {
                            try {
                              context.read<CartProvider>().add(product);
                            } on OutOfStockException {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Нөөц хүрэлцэхгүй байна'),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      // Нийт үнийн хэсэг ба "Захиалах" товч
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Text(
                      'Нийт:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      cart.totalPrice.asPrice,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      key: const Key('cart-checkout'),
                      onPressed: () => context.push('/checkout'),
                      icon: const Icon(Icons.payment),
                      label: const Text('Захиалах'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
