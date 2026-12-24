import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';
import '../widgets/page_container.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/shop_image.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Our story', style: AppTheme.pageTitle),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final paragraph in ShopInfo.story)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      paragraph,
                      style: const TextStyle(fontSize: 17, height: 1.6),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Photos', style: AppTheme.sectionTitle),
          const SizedBox(height: 16),
          ResponsiveGrid(
            minItemWidth: 280,
            maxColumns: 3,
            children: [
              for (var i = 0; i < ShopInfo.photos.length; i++)
                ShopImage(
                  url: ShopInfo.photos[i],
                  label: '[Photo ${i + 1}]',
                  aspectRatio: 3 / 2,
                ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Tap a photo to view it full screen.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 20,
            children: [
              Text('Instagram',
                  style: TextStyle(
                      fontSize: 16, decoration: TextDecoration.underline)),
              Text('Facebook',
                  style: TextStyle(
                      fontSize: 16, decoration: TextDecoration.underline)),
            ],
          ),
        ],
      ),
    );
  }
}
