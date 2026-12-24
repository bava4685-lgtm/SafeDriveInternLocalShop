import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';
import '../widgets/page_container.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive_grid.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Products', style: AppTheme.pageTitle),
          const SizedBox(height: 24),
          // Search, category, sort and saved only look right for now.
          // They start working in the next step.
          const _Filters(),
          const SizedBox(height: 24),
          ResponsiveGrid(
            minItemWidth: 240,
            maxColumns: 4,
            children: [for (final p in allProducts) ProductCard(product: p)],
          ),
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters();

  @override
  Widget build(BuildContext context) {
    // MediaQuery instead of LayoutBuilder: a TextField inside a LayoutBuilder
    // can crash during layout and leave a white page.
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final search = const _Labeled(
      label: 'Search by name',
      child: TextField(decoration: InputDecoration(hintText: 'Product name')),
    );

    final category = _Labeled(
      label: 'Category',
      child: DropdownButtonFormField<String>(
        initialValue: productCategories.first,
        isExpanded: true,
        items: [
          for (final c in productCategories)
            DropdownMenuItem(value: c, child: Text(c)),
        ],
        onChanged: (_) {},
      ),
    );

    final sort = _Labeled(
      label: 'Sort by price',
      child: DropdownButtonFormField<String>(
        initialValue: 'Low to high',
        isExpanded: true,
        items: const [
          DropdownMenuItem(value: 'Low to high', child: Text('Low to high')),
          DropdownMenuItem(value: 'High to low', child: Text('High to low')),
        ],
        onChanged: (_) {},
      ),
    );

    final saved = _Labeled(
      label: 'Saved items',
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () {},
          child: const Text('Show saved only'),
        ),
      ),
    );

    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: search),
          const SizedBox(width: 24),
          Expanded(child: category),
          const SizedBox(width: 24),
          Expanded(child: sort),
          const SizedBox(width: 24),
          Expanded(child: saved),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        search,
        const SizedBox(height: 16),
        category,
        const SizedBox(height: 16),
        sort,
        const SizedBox(height: 16),
        saved,
      ],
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
