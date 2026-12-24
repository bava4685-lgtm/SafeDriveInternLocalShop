import 'package:flutter/material.dart';

import '../services/shop_data.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.data.shop;
    if (shop == null) return const SizedBox.shrink();
    final muted = TextStyle(color: context.mutedColor);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.lineColor)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 24,
        runSpacing: 8,
        children: [
          Text('${shop.address} · ${shop.phone}', style: muted),
          Wrap(
            spacing: 16,
            children: [
              for (final link in shop.socialLinks)
                InkWell(
                  onTap: () => openNewTab(Uri.parse(link.url)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      link.platform,
                      style: muted.copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
