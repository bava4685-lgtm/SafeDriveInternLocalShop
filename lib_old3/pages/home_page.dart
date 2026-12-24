import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/sample_data.dart';
import '../utils/open_hours.dart';
import '../widgets/shop_image.dart';
import '../widgets/pill.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 800;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Hero(isNarrow: isNarrow),
              const SizedBox(height: 56),
              const Text(
                'Featured products',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _FeaturedProducts(isNarrow: isNarrow),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.isNarrow});

  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pill(text: OpenHours.statusText()),
        const SizedBox(height: 16),
        Text(
          ShopInfo.name,
          style: TextStyle(
            fontSize: isNarrow ? 44 : 64,
            fontWeight: FontWeight.w700,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        const Text(ShopInfo.description, style: TextStyle(fontSize: 18)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () => context.go('/products'),
              child: const Text('View products'),
            ),
            OutlinedButton(
              onPressed: () =>
                  launchUrl(Uri(scheme: 'tel', path: ShopInfo.phoneDial)),
              child: const Text('Call us'),
            ),
          ],
        ),
      ],
    );

    const photo = ShopImage(url: ShopInfo.heroImage, label: '[Shop photo]');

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
        const Expanded(flex: 11, child: photo),
      ],
    );
  }
}

class _FeaturedProducts extends StatelessWidget {
  const _FeaturedProducts({required this.isNarrow});

  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final cards = [for (final p in featuredProducts) ProductCard(product: p)];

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
