import 'package:flutter/material.dart';

import '../services/shop_data.dart';
import '../settings/app_settings.dart';

/// Shows the page only when products.json and shop.json are loaded.
/// While they load it shows a spinner, and if they fail, a clear message.
class DataGate extends StatelessWidget {
  const DataGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final data = context.data;
    switch (data.status) {
      case DataStatus.ready:
        return child;
      case DataStatus.loading:
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 96),
          child: Center(child: CircularProgressIndicator()),
        );
      case DataStatus.error:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 96),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.tr('load_error'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => data.load(),
                  child: Text(context.tr('retry')),
                ),
              ],
            ),
          ),
        );
    }
  }
}
