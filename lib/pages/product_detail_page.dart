import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/sample_data.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/page_container.dart';
import '../widgets/pill.dart';
import '../widgets/shop_image.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, this.id});

  final String? id; // /product?id=12 -> id = "12"

  @override
  Widget build(BuildContext context) {
    final product = findProduct(id);
    final isNarrow = MediaQuery.of(context).size.width < 800;

    if (product == null) {
      return const PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BackLink(),
            SizedBox(height: 24),
            Text('Product not found', style: AppTheme.sectionTitle),
          ],
        ),
      );
    }

    final gallery = _Gallery(product: product);
    final info = _Info(product: product);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BackLink(),
          const SizedBox(height: 16),
          if (isNarrow) ...[
            gallery,
            const SizedBox(height: 24),
            info,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 13, child: gallery),
                const SizedBox(width: 48),
                Expanded(flex: 10, child: info),
              ],
            ),
        ],
      ),
    );
  }
}

class _BackLink extends StatelessWidget {
  const _BackLink();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 40),
      ),
      onPressed: () => context.go('/products'),
      child: const Text(
        'Back to products',
        style: TextStyle(decoration: TextDecoration.underline),
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery({required this.product});

  final Product product;

  String? _image(int i) => i < product.images.length ? product.images[i] : null;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShopImage(url: _image(0), label: '[Product photo]'),
        const SizedBox(height: 14),
        // Small photos. Tapping them to change the big photo comes later.
        Row(
          children: [
            for (var i = 1; i <= 3; i++)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: SizedBox(
                  width: 88,
                  child: ShopImage(
                      url: _image(i), label: '[${i + 1}]', aspectRatio: 1),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          style: const TextStyle(
              fontSize: 40, fontWeight: FontWeight.w700, height: 1.15),
        ),
        const SizedBox(height: 14),
        Text('₹${product.price}',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
        const SizedBox(height: 14),
        Pill(
          text: product.inStock ? 'In stock' : 'Out of stock',
          muted: !product.inStock,
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(
            product.description,
            style: const TextStyle(fontSize: 17, height: 1.55),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            // Both buttons start working in a later step.
            FilledButton(onPressed: () {}, child: const Text('Ask on WhatsApp')),
            OutlinedButton(onPressed: () {}, child: const Text('Save')),
          ],
        ),
      ],
    );
  }
}
