import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/shop.dart';
import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import '../utils/links.dart';
import '../utils/open_hours.dart';
import '../widgets/pill.dart';
import '../widgets/product_card.dart';
import '../widgets/shop_image.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 800;
    final data = context.data;
    final shop = data.shop!;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Hero(shop: shop, isNarrow: isNarrow),
              if (data.featured.isNotEmpty) ...[
                const SizedBox(height: 56),
                Text(
                  context.tr('feat_title'),
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _FeaturedProducts(isNarrow: isNarrow),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.shop, required this.isNarrow});

  final Shop shop;
  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pill(
          text: OpenHours.statusText(shop, tamil: context.settings.isTamil),
        ),
        const SizedBox(height: 16),
        Text(
          shop.name,
          style: TextStyle(
            fontSize: isNarrow ? 44 : 64,
            fontWeight: FontWeight.w700,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(shop.tagline, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () => context.go('/products'),
              child: Text(context.tr('view_products')),
            ),
            OutlinedButton(
              onPressed: () => openSameTab(telUri(shop.phoneDial)),
              child: Text(context.tr('call_us')),
            ),
          ],
        ),
      ],
    );

    final photo = ShopImage(url: shop.heroImage, label: '[Shop photo]');

    if (isNarrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [text, const SizedBox(height: 24), photo],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 10, child: text),
        const SizedBox(width: 48),
        Expanded(flex: 11, child: photo),
      ],
    );
  }
}

class _FeaturedProducts extends StatelessWidget {
  const _FeaturedProducts({required this.isNarrow});

  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final p in context.data.featured) ProductCard(product: p),
    ];

    if (isNarrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final card in cards)
            Padding(padding: const EdgeInsets.only(bottom: 16), child: card),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(width: 20),
          Expanded(child: cards[i]),
        ],
      ],
    );
  }
}
