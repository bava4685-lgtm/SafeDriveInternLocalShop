import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.line)),
      ),
      child: const Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 24,
        runSpacing: 8,
        children: [
          Text(
            '${ShopInfo.address} · ${ShopInfo.phone}',
            style: TextStyle(color: AppTheme.muted),
          ),
          Text('Instagram · Facebook', style: TextStyle(color: AppTheme.muted)),
        ],
      ),
    );
  }
}
