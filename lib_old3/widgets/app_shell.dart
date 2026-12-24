import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/sample_data.dart';
import 'site_footer.dart';

const _navLinks = [
  ('Home', '/'),
  ('About', '/about'),
  ('Products', '/products'),
  ('Contact', '/contact'),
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
                  Expanded(child: Center(child: _NavLinks())),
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
                children: [child, const SiteFooter()],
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
    return const Text(
      ShopInfo.name,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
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
            child: Text(link.$1),
          ),
      ],
    );
  }
}

class _HeaderButtons extends StatelessWidget {
  const _HeaderButtons();

  @override
  Widget build(BuildContext context) {
    // Show only for now. Language and dark mode come in a later step.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        OutlinedButton(onPressed: () {}, child: const Text('EN | தமிழ்')),
        const SizedBox(width: 10),
        OutlinedButton(onPressed: () {}, child: const Text('Dark mode')),
      ],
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
                title: Text(link.$1),
                onTap: () {
                  Navigator.pop(context); // close the menu
                  context.go(link.$2);
                },
              ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(16),
              child: _HeaderButtons(),
            ),
          ],
        ),
      ),
    );
  }
}
