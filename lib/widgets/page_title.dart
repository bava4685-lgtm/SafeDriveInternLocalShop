import 'package:flutter/material.dart';

import '../services/shop_data.dart';
import '../settings/app_settings.dart';

/// Sets the browser tab title for a page, like "Products | shopshow".
class PageTitle extends StatelessWidget {
  const PageTitle({super.key, this.wordKey, required this.child});

  final String? wordKey; // key from strings.dart, empty for the home page
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final shop = context.data.shop;
    final base = shop?.name ?? '';
    final label = wordKey == null ? '' : context.tr(wordKey!);
    final title = label.isEmpty
        ? base
        : (base.isEmpty ? label : '$label | $base');
    return Title(title: title, color: Colors.white, child: child);
  }
}
