import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import 'strings.dart';

/// Language, dark mode and saved products.
/// Widgets that read it rebuild when it changes.
/// The choices are kept in the browser's localStorage.
class AppSettings extends ChangeNotifier {
  AppSettings() {
    _load();
  }

  static const _kDark = 'shop_dark';
  static const _kTamil = 'shop_tamil';
  static const _kSaved = 'shop_saved';

  bool _dark = false;
  bool _tamil = false;
  final Set<int> _saved = {};

  bool get isDark => _dark;
  bool get isTamil => _tamil;
  Set<int> get saved => Set<int>.unmodifiable(_saved);
  bool isSaved(int id) => _saved.contains(id);

  String tr(String key) => Strings.get(key, tamil: _tamil);

  void toggleDark() {
    _dark = !_dark;
    _store(_kDark, _dark ? '1' : '0');
    notifyListeners();
  }

  void toggleLanguage() {
    _tamil = !_tamil;
    _store(_kTamil, _tamil ? '1' : '0');
    notifyListeners();
  }

  void toggleSaved(int id) {
    if (!_saved.remove(id)) _saved.add(id);
    _store(_kSaved, _saved.join(','));
    notifyListeners();
  }

  String? _read(String key) {
    try {
      return web.window.localStorage.getItem(key);
    } catch (_) {
      return null; // storage blocked: the site still works
    }
  }

  void _store(String key, String value) {
    try {
      web.window.localStorage.setItem(key, value);
    } catch (_) {}
  }

  void _load() {
    _dark = _read(_kDark) == '1';
    _tamil = _read(_kTamil) == '1';
    for (final part in (_read(_kSaved) ?? '').split(',')) {
      final id = int.tryParse(part);
      if (id != null) _saved.add(id);
    }
  }
}

/// Puts the settings above the whole app so every page can read them.
class SettingsScope extends InheritedNotifier<AppSettings> {
  const SettingsScope({
    super.key,
    required AppSettings settings,
    required super.child,
  }) : super(notifier: settings);

  static AppSettings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    return scope!.notifier!;
  }
}

extension SettingsContext on BuildContext {
  AppSettings get settings => SettingsScope.of(this);
  String tr(String key) => settings.tr(key);

  /// Same as tr, and puts a number in place of {n}.
  String trn(String key, int n) => tr(key).replaceAll('{n}', '$n');

  /// Category name in the current language. A category the owner adds
  /// that has no Tamil word here is shown as the owner typed it.
  String catLabel(String category) =>
      Strings.has('cat_$category') ? tr('cat_$category') : category;
}
