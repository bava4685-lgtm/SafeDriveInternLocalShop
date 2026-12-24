/// The name used for "show every category".
const kAllCategory = 'All';

/// One product, exactly as in products.json
/// (id, name, category, price, image, inStock, description).
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.inStock,
    required this.description,
  });

  final int id;
  final String name;
  final String category;
  final num price; // in rupees
  final String image; // path or link to the photo
  final bool inStock;
  final String description;

  String get coverImage => image;
  String get priceText => formatPrice(price);

  /// Throws if a required field is missing or has the wrong type.
  /// The loader skips such a product instead of breaking the whole list.
  factory Product.fromJson(Map<String, dynamic> j) {
    final name = (j['name'] as String).trim();
    if (name.isEmpty) throw const FormatException('name is empty');
    return Product(
      id: (j['id'] as num).toInt(),
      name: name,
      category: ((j['category'] as String?) ?? '').trim(),
      price: j['price'] as num,
      image: ((j['image'] as String?) ?? '').trim(),
      inStock: (j['inStock'] as bool?) ?? true,
      description: ((j['description'] as String?) ?? '').trim(),
    );
  }
}

/// 450 -> "450", 99.5 -> "99.50"
String formatPrice(num p) =>
    p == p.roundToDouble() ? p.toInt().toString() : p.toStringAsFixed(2);
