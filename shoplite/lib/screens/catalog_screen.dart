import 'package:flutter/material.dart';

import '../core/catalog_utils.dart';
import '../data/sample_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

/// Каталог: хайлт, ангиллын шүүлтүүр, responsive grid.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, this.products = sampleProducts});

  final List<Product> products;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String? _category;
  String _query = '';

  void _openProduct(Product product) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(product.title)));
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = filterProducts(
      widget.products,
      category: _category,
      query: _query,
    );

    final categories = categoriesOf(widget.products);

    return Scaffold(
      appBar: AppBar(title: const Text('Каталог')),
      body: Column(
        children: [
          // D1: Бараа хайх талбар
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Бараа хайх',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),

          // D2: Ангиллын сонголтууд
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final c in [null, ...categories])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c ?? 'Бүгд'),
                      selected: _category == c,
                      onSelected: (_) {
                        setState(() {
                          _category = c;
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),

          // D3: Responsive барааны grid
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(child: Text('Бараа олдсонгүй'))
                : LayoutBuilder(
                    builder: (context, constraints) {
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredProducts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridColumnCount(constraints.maxWidth),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.62,
                        ),
                        itemBuilder: (context, index) {
                          final product = filteredProducts[index];

                          return ProductCard(
                            product: product,
                            onTap: () => _openProduct(product),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
