import 'package:go_router/go_router.dart';

import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'pages/not_found_page.dart';
import 'pages/product_detail_page.dart';
import 'pages/products_page.dart';
import 'widgets/app_shell.dart';

final GoRouter appRouter = GoRouter(
  // Unknown address -> custom 404 page, still with header and footer
  errorBuilder: (context, state) => const AppShell(child: NotFoundPage()),
  routes: [
    ShellRoute(
      // every page inside is wrapped by the shared header and footer
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (c, s) => const HomePage()),
        GoRoute(path: '/about', builder: (c, s) => const AboutPage()),
        GoRoute(path: '/products', builder: (c, s) => const ProductsPage()),
        GoRoute(
          path: '/product',
          builder: (c, s) =>
              ProductDetailPage(id: s.uri.queryParameters['id']),
        ),
        GoRoute(path: '/contact', builder: (c, s) => const ContactPage()),
      ],
    ),
  ],
);
