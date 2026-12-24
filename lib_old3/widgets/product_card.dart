import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';
import 'pill.dart';
import 'shop_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo and name open the product page
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => context.go('/product?id=${product.id}'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShopImage(url: product.coverImage, label: '[Photo]'),
                const SizedBox(height: 12),
                Text(
                  product.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text('₹${product.price}', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Pill(
            text: product.inStock ? 'In stock' : 'Out of stock',
            muted: !product.inStock,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            // Save does nothing yet. It comes in the wishlist step.
            child: OutlinedButton(onPressed: () {}, child: const Text('Save')),
          ),
        ],
      ),
    );
  }
}
