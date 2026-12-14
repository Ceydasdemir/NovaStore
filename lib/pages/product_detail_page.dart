import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../utils/format.dart';
import '../widgets/cart_button.dart';
import '../widgets/content_width.dart';
import 'cart_page.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  static const routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    // Read the Route Argument sent by the product card
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final theme = Theme.of(context);
    final inStock = product.stock > 0;

    return Scaffold(
      appBar: AppBar(actions: const [CartButton(), SizedBox(width: 8)]),
      body: ContentWidth(
        maxWidth: 640,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 1.15,
                child: Hero(
                  tag: 'product-${product.id}',
                  child: Image.asset(product.image, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    product.category,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  inStock ? Icons.check_circle : Icons.cancel,
                  size: 16,
                  color: inStock ? Colors.green.shade600 : Colors.red.shade400,
                ),
                const SizedBox(width: 4),
                Text(
                  inStock ? 'In stock: ${product.stock}' : 'Out of stock',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              product.name,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              formatPrice(product.price),
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Description',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.description,
              style: TextStyle(height: 1.5, color: Colors.grey.shade800),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: ContentWidth(
          maxWidth: 640,
          shrinkHeight: true,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: FilledButton.icon(
              onPressed: inStock
                  ? () {
                      cart.add(product);
                      final messenger = ScaffoldMessenger.of(context);
                      messenger.clearSnackBars();
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text('${product.name} added to cart'),
                          behavior: SnackBarBehavior.floating,
                          action: SnackBarAction(
                            label: 'View cart',
                            onPressed: () => Navigator.pushNamed(
                              context,
                              CartPage.routeName,
                            ),
                          ),
                        ),
                      );
                    }
                  : null,
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add to cart'),
            ),
          ),
        ),
      ),
    );
  }
}
