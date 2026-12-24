import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import 'data_gate.dart';
import 'shop_image.dart';
import 'site_footer.dart';

// (word key, address). The words come from settings/strings.dart
const _navLinks = [
  ('nav_home', '/'),
  ('nav_about', '/about'),
  ('nav_products', '/products'),
  ('nav_contact', '/contact'),
];

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child; // the current page

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        titleSpacing: 24,
        title: isNarrow
            ? const _Brand()
            : const Row(
                children: [
                  _Brand(),
                  Expanded(
                    child: Center(
                      // Tamil words are longer, so shrink a little if needed
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: _NavLinks(),
                      ),
                    ),
                  ),
                  _HeaderButtons(),
                ],
              ),
      ),
      drawer: isNarrow ? const _MenuDrawer() : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              // short pages still push the footer to the bottom of the window
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [DataGate(child: child), const SiteFooter()],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    final shop = context.data.shop;
    if (shop == null) return const SizedBox.shrink();
    return InkWell(
      onTap: () => context.go('/'),
      borderRadius: BorderRadius.circular(8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (shop.logo.isNotEmpty) ...[
            ClipOval(
              child: Image.network(
                ShopImage.resolve(shop.logo),
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const SizedBox(width: 36, height: 36),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Text(
              shop.name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLinks extends StatelessWidget {
  const _NavLinks();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final link in _navLinks)
          TextButton(
            onPressed: () => context.go(link.$2),
            child: Text(context.tr(link.$1)),
          ),
      ],
    );
  }
}

/// The language and dark mode buttons.
class _HeaderButtons extends StatelessWidget {
  const _HeaderButtons({this.stacked = false});

  final bool stacked; // true inside the phone menu: one button under the other

  @override
  Widget build(BuildContext context) {
    final s = context.settings;
    final language = OutlinedButton(
      onPressed: s.toggleLanguage,
      child: const Text('EN | தமிழ்'),
    );
    final mode = OutlinedButton(
      onPressed: s.toggleDark,
      child: Text(context.tr(s.isDark ? 'light_mode' : 'dark_mode')),
    );

    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [language, const SizedBox(height: 10), mode],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [language, const SizedBox(width: 10), mode],
    );
  }
}

class _MenuDrawer extends StatelessWidget {
  const _MenuDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            for (final link in _navLinks)
              ListTile(
                title: Text(context.tr(link.$1)),
                onTap: () {
                  Navigator.pop(context); // close the menu
                  context.go(link.$2);
                },
              ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(16),
              child: _HeaderButtons(stacked: true),
            ),
          ],
        ),
      ),
    );
  }
}
