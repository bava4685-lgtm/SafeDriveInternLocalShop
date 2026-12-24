import 'package:flutter/material.dart';

import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import '../widgets/lightbox.dart';
import '../widgets/page_container.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/shop_image.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.data.shop!;

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('about_title'), style: AppTheme.pageTitle),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final paragraph in shop.story)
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
          if (shop.photos.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(context.tr('photos'), style: AppTheme.sectionTitle),
            const SizedBox(height: 16),
            ResponsiveGrid(
              minItemWidth: 280,
              maxColumns: 3,
              children: [
                for (var i = 0; i < shop.photos.length; i++)
                  // tap a photo to see it big, with Previous and Next
                  Semantics(
                    button: true,
                    label: 'Photo ${i + 1}',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => showLightbox(context, shop.photos, i),
                      child: ShopImage(
                        url: shop.photos[i],
                        label: '[Photo ${i + 1}]',
                        aspectRatio: 3 / 2,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('tap_photo'),
              style: const TextStyle(fontSize: 16),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 20,
            children: [
              for (final link in shop.socialLinks)
                TextButton(
                  onPressed: () => openNewTab(Uri.parse(link.url)),
                  child: Text(
                    link.platform,
                    style: const TextStyle(decoration: TextDecoration.underline),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
