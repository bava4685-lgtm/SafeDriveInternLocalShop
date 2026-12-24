import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:web/web.dart' as web;

import '../models/product.dart';
import '../models/shop.dart';

enum DataStatus { loading, ready, error }

/// Reads products.json and shop.json when the site opens, and again every
/// 10 minutes while the visitor keeps the tab open and in front.
/// The owner changes the two files, the website never needs a rebuild.
class ShopData extends ChangeNotifier {
  ShopData() {
    load();
    // Every minute: refresh "Open now / Closed", and reload old data.
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _tick());
  }

  static const refreshAfter = Duration(minutes: 10);

  DataStatus status = DataStatus.loading;
  List<Product> products = const [];
  Shop? shop;
  int skipped = 0; // products ignored because their data was wrong

  DateTime? _loadedAt;
  bool _loading = false;
  // ignore: unused_field
  Timer? _timer;

  /// "All" first, then every category in the order it first appears.
  List<String> get categories {
    final seen = <String>[];
    for (final p in products) {
      if (p.category.isNotEmpty && !seen.contains(p.category)) {
        seen.add(p.category);
      }
    }
    return [kAllCategory, ...seen];
  }

  List<Product> get featured => products.take(3).toList();

  Product? findProduct(String? id) {
    final n = int.tryParse(id ?? '');
    for (final p in products) {
      if (p.id == n) return p;
    }
    return null;
  }

  Future<void> load({bool silent = false}) async {
    if (_loading) return;
    _loading = true;
    if (!silent) {
      status = DataStatus.loading;
      notifyListeners();
    }
    try {
      final stamp = DateTime.now().millisecondsSinceEpoch;
      final results = await Future.wait([
        _getJson('/products.json?v=$stamp'),
        _getJson('/shop.json?v=$stamp'),
      ]);
      final list = results[0];
      final shopJson = results[1];
      if (list is! List) throw const FormatException('products.json');
      if (shopJson is! Map<String, dynamic>) {
        throw const FormatException('shop.json');
      }

      final parsed = <Product>[];
      final ids = <int>{};
      var bad = 0;
      for (final item in list) {
        try {
          final p = Product.fromJson(item as Map<String, dynamic>);
          if (ids.add(p.id)) {
            parsed.add(p);
          } else {
            bad++; // same id used twice, the first one is kept
          }
        } catch (_) {
          bad++;
        }
      }

      products = parsed;
      shop = Shop.fromJson(shopJson);
      skipped = bad;
      status = DataStatus.ready;
      _loadedAt = DateTime.now();
    } catch (_) {
      // A quiet refresh that fails keeps the old data on the screen.
      if (!silent || shop == null) status = DataStatus.error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<dynamic> _getJson(String path) async {
    final res = await http
        .get(Uri.base.resolve(path))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
    return jsonDecode(utf8.decode(res.bodyBytes));
  }

  void _tick() {
    final loadedAt = _loadedAt;
    if (!web.document.hidden &&
        status == DataStatus.ready &&
        loadedAt != null &&
        DateTime.now().difference(loadedAt) >= refreshAfter) {
      load(silent: true);
    }
    notifyListeners();
  }
}

/// Puts the shop data above the whole app, like SettingsScope does.
class DataScope extends InheritedNotifier<ShopData> {
  const DataScope({
    super.key,
    required ShopData data,
    required super.child,
  }) : super(notifier: data);

  static ShopData of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DataScope>();
    return scope!.notifier!;
  }
}

extension DataContext on BuildContext {
  ShopData get data => DataScope.of(this);
}
