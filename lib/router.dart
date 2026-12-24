import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'pages/not_found_page.dart';
import 'pages/product_detail_page.dart';
import 'pages/products_page.dart';
import 'widgets/app_shell.dart';
import 'widgets/page_title.dart';

// Every page gets its own header and footer (AppShell).
// The old way (one shared shell with a page inside it) made the page go
// white after a few clicks, so each page now stands on its own.
// NoTransitionPage = the page changes at once, with no sliding animation.
Page<void> _page(GoRouterState state, Widget child, [String? titleKey]) {
  return NoTransitionPage<void>(
    key: state.pageKey,
    child: PageTitle(wordKey: titleKey, child: AppShell(child: child)),
  );
}

final GoRouter appRouter = GoRouter(
  // Unknown address -> custom 404 page, still with header and footer
  errorPageBuilder: (context, state) =>
      _page(state, const NotFoundPage(), 'page_not_found'),
  routes: [
    GoRoute(path: '/', pageBuilder: (c, s) => _page(s, const HomePage())),
    GoRoute(
      path: '/about',
      pageBuilder: (c, s) => _page(s, const AboutPage(), 'nav_about'),
    ),
    GoRoute(
      path: '/products',
      pageBuilder: (c, s) => _page(s, const ProductsPage(), 'nav_products'),
    ),
    GoRoute(
      path: '/product',
      pageBuilder: (c, s) =>
          _page(s, ProductDetailPage(id: s.uri.queryParameters['id']),
              'nav_products'),
    ),
    GoRoute(
      path: '/contact',
      pageBuilder: (c, s) => _page(s, const ContactPage(), 'nav_contact'),
    ),
  ],
);
