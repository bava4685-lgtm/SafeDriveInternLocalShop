import 'package:flutter/material.dart';

import '../settings/app_settings.dart';

/// The Save / Saved button of a product. The saved products are kept in the
/// browser, so they stay after the page is refreshed.
class SaveButton extends StatelessWidget {
  const SaveButton({super.key, required this.productId, this.expand = true});

  final int productId;
  final bool expand; // true = as wide as its space (used on product cards)

  @override
  Widget build(BuildContext context) {
    final s = context.settings;
    final saved = s.isSaved(productId);
    final label = Text(context.tr(saved ? 'saved' : 'save'));
    final button = saved
        ? FilledButton(onPressed: () => s.toggleSaved(productId), child: label)
        : OutlinedButton(
            onPressed: () => s.toggleSaved(productId), child: label);
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
