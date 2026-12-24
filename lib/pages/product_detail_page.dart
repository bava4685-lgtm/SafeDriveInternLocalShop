import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/product.dart';
import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import '../widgets/page_container.dart';
import '../widgets/pill.dart';
import '../widgets/save_button.dart';
import '../widgets/shop_image.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, this.id});

  final String? id; // /product?id=12 -> id = "12"

  @override
  Widget build(BuildContext context) {
    final product = context.data.findProduct(id);
    final isNarrow = MediaQuery.of(context).size.width < 800;

    if (product == null) {
      return PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _BackLink(),
            const SizedBox(height: 24),
            Text(context.tr('not_found_product'),
                style: AppTheme.sectionTitle),
          ],
        ),
      );
    }

    // One photo for each product (the data file has one image field)
    final photo = ShopImage(url: product.coverImage, label: '[Product photo]');
    final info = _Info(product: product);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BackLink(),
          const SizedBox(height: 16),
          if (isNarrow) ...[
            photo,
            const SizedBox(height: 24),
            info,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 13, child: photo),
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
      child: Text(
        context.tr('back_products'),
        style: const TextStyle(decoration: TextDecoration.underline),
      ),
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
        Text('₹${product.priceText}',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
        const SizedBox(height: 14),
        Pill(
          text: context.tr(product.inStock ? 'in_stock' : 'out_stock'),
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
            FilledButton(
              onPressed: () => openNewTab(whatsappUri(
                context.data.shop!.whatsapp,
                'Hi, I would like to ask about ${product.name}.',
              )),
              child: Text(context.tr('ask_whatsapp')),
            ),
            SaveButton(productId: product.id, expand: false),
          ],
        ),
      ],
    );
  }
}
