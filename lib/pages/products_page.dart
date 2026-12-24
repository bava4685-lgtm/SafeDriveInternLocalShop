import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import '../theme/app_theme.dart';
import '../widgets/page_container.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive_grid.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final _search = TextEditingController();
  String _category = kAllCategory;
  bool _lowToHigh = true;
  bool _savedOnly = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool get _filtersOn =>
      _search.text.trim().isNotEmpty || _category != kAllCategory || _savedOnly;

  void _reset() {
    setState(() {
      _search.clear();
      _category = kAllCategory;
      _lowToHigh = true;
      _savedOnly = false;
    });
  }

  /// Search by name, then category, then saved only, then sort by price.
  List<Product> _visible(AppSettings s, List<Product> all) {
    final q = _search.text.trim().toLowerCase();
    final list = all.where((p) {
      if (q.isNotEmpty && !p.name.toLowerCase().contains(q)) return false;
      if (_category != kAllCategory && p.category != _category) {
        return false;
      }
      if (_savedOnly && !s.isSaved(p.id)) return false;
      return true;
    }).toList();
    list.sort((a, b) =>
        _lowToHigh ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final s = context.settings;
    final data = context.data;
    final items = _visible(s, data.products);

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('products_title'), style: AppTheme.pageTitle),
          const SizedBox(height: 24),
          _filters(context, data.categories),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  context.trn('showing_n', items.length),
                  style: TextStyle(color: context.mutedColor),
                ),
              ),
              if (_filtersOn)
                TextButton(
                  onPressed: _reset,
                  child: Text(context.tr('clear_filters')),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Text(
                  context.tr(
                      _savedOnly && s.saved.isEmpty ? 'no_saved' : 'no_results'),
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            )
          else
            ResponsiveGrid(
              minItemWidth: 240,
              maxColumns: 4,
              children: [
                for (final p in items) ProductCard(key: ValueKey(p.id), product: p),
              ],
            ),
        ],
      ),
    );
  }

  Widget _filters(BuildContext context, List<String> categories) {
    return ResponsiveGrid(
      minItemWidth: 220,
      maxColumns: 4,
      children: [
        _Labeled(
          label: context.tr('search_label'),
          child: TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: context.tr('search_hint')),
          ),
        ),
        _Labeled(
          label: context.tr('category'),
          child: _dropdown<String>(
            value: categories.contains(_category) ? _category : kAllCategory,
            items: [
              for (final c in categories)
                DropdownMenuItem<String>(
                    value: c, child: Text(context.catLabel(c))),
            ],
            onChanged: (v) => setState(() => _category = v ?? _category),
          ),
        ),
        _Labeled(
          label: context.tr('sort_label'),
          child: _dropdown<bool>(
            value: _lowToHigh,
            items: [
              DropdownMenuItem<bool>(
                  value: true, child: Text(context.tr('low_high'))),
              DropdownMenuItem<bool>(
                  value: false, child: Text(context.tr('high_low'))),
            ],
            onChanged: (v) => setState(() => _lowToHigh = v ?? _lowToHigh),
          ),
        ),
        _Labeled(
          label: context.tr('saved_items'),
          child: SizedBox(
            width: double.infinity,
            child: _savedOnly
                ? FilledButton(
                    onPressed: () => setState(() => _savedOnly = false),
                    child: Text(context.tr('show_all')),
                  )
                : OutlinedButton(
                    onPressed: () => setState(() => _savedOnly = true),
                    child: Text(context.tr('show_saved')),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _dropdown<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return InputDecorator(
      decoration: const InputDecoration(),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          isDense: true,
          isExpanded: true,
          value: value,
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}
