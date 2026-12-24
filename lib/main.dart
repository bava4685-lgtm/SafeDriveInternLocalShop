import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'router.dart';
import 'services/session_service.dart';
import 'services/shop_data.dart';
import 'settings/app_settings.dart';
import 'theme/app_theme.dart';
import 'widgets/session_gate.dart';

final appSettings = AppSettings(); // language, dark mode, saved products
final shopData = ShopData(); // products.json and shop.json

void main() {
  usePathUrlStrategy(); // clean URLs without #
  sessionService.start(); // start watching for idle visitors
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      settings: appSettings,
      child: DataScope(
        data: shopData,
        child: Builder(
          builder: (context) {
            final s = SettingsScope.of(context);
            final shop = DataScope.of(context).shop;
            return MaterialApp.router(
              title: shop?.name ?? 'Local shop',
              debugShowCheckedModeBanner: false,
              routerConfig: appRouter,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: s.isDark ? ThemeMode.dark : ThemeMode.light,
              // puts the "Session timed out" popup on top of every page
              builder: (context, child) => SessionGate(child: child!),
            );
          },
        ),
      ),
    );
  }
}
