class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.inStock,
    required this.description,
    this.images = const [],
  });

  final int id;
  final String name;
  final String category;
  final int price; // rupees
  final bool inStock;
  final String description; // max 200 characters
  final List<String> images; // image links. The first one is the card photo.

  /// The photo shown on the product card, or null if there is no link yet.
  String? get coverImage => images.isEmpty ? null : images.first;
}
