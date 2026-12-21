import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'data/sample_data.dart';
import 'router.dart';
import 'services/session_service.dart';
import 'theme/app_theme.dart';
import 'widgets/session_gate.dart';

void main() {
  usePathUrlStrategy();
  sessionService.start(); 
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: ShopInfo.name,
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: AppTheme.light(),
      
      builder: (context, child) => SessionGate(child: child!),
    );
  }
}
