import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../widgets/product_tile.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final List<Product> items;
  final VoidCallback onToggleTheme;

  const CatalogPage({
    super.key,
    required this.items,
    required this.onToggleTheme,
  });

  // Opens the selected product's detail screen.
  void _openProduct(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: product,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Essentials'),
        actions: [
          IconButton(
            tooltip: 'Toggle light and dark mode',
            onPressed: onToggleTheme,
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // Narrow screens: List layout.
          if (width < 600) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];

                return ProductTile(
                  product: product,
                  onTap: () => _openProduct(
                    context,
                    product,
                  ),
                );
              },
            );
          }

          // Medium and wide screens: Grid layout.
          final columns = width < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];

              return ProductCard(
                product: product,
                onTap: () => _openProduct(
                  context,
                  product,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
