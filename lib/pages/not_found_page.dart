import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../settings/app_settings.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 96),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '404',
            style: TextStyle(fontSize: 96, fontWeight: FontWeight.w800, height: 1),
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('page_not_found'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Text(
            context.tr('link_wrong'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/'),
            child: Text(context.tr('go_home')),
          ),
        ],
      ),
    );
  }
}
