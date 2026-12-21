import '../models/product.dart';

// ---------------------------------------------------------------
// ALL YOUR SHOP DETAILS LIVE IN THIS FILE.
// Later this data will come from shop.json and products.json.
// ---------------------------------------------------------------

class ShopInfo {
  static const name = 'shopshow';
  static const description =
      'Fresh bread, cakes and snacks, baked every morning.';
  static const address = '12, Main Road, Your Town, Tamil Nadu 600001';
  static const phone = '+91 98765 43210';
  static const phoneDial = '+919876543210'; // used by the Call us button

  // Opening hours text on the Contact page (the real open/closed check
  // is in utils/open_hours.dart: 8:00 AM to 8:00 PM)
  static const monSatHours = '8:00 AM to 8:00 PM';
  static const sunHours = '8:00 AM to 8:00 PM';

  // 1) PASTE YOUR HOME PAGE SHOP PHOTO LINK BETWEEN THE QUOTES
  static const heroImage = '';

  // 2) PASTE 6 PHOTO LINKS FOR THE ABOUT PAGE (one link in each quote)
  static const photos = ['', '', '', '', '', ''];

  // Sample story. Replace with your own words.
  static const story = [
    'shopshow is our bakery. We bake bread, cakes and snacks fresh every morning and sell them from our counter.',
    'Cakes can be ordered a day ahead, with a name or message written on top.',
    'Come in for a fresh loaf, or call us to place an order.',
  ];
}

const productCategories = ['All', 'Cakes', 'Breads', 'Cookies', 'Snacks'];

// 3) PASTE PRODUCT IMAGE LINKS INSIDE images: ['link1', 'link2', ...]
// The first link is the card photo. The product page shows up to 4.
// Example:  images: ['https://example.com/cake1.jpg', 'https://example.com/cake2.jpg'],
const allProducts = [
  Product(
    id: 1,
    name: 'Chocolate Cake (500 g)',
    category: 'Cakes',
    price: 550,
    inStock: true,
    description: 'Soft chocolate sponge layered with whipped cream. Order a day ahead if you want a name written on it.',
    images: [],
  ),
  Product(
    id: 2,
    name: 'Butter Cookies (250 g)',
    category: 'Cookies',
    price: 180,
    inStock: true,
    description: 'Crisp butter cookies with a hint of cardamom, packed fresh in a 250 g box.',
    images: [],
  ),
  Product(
    id: 3,
    name: 'Plum Cake (500 g)',
    category: 'Cakes',
    price: 320,
    inStock: false,
    description: 'Rich fruit cake with raisins and nuts. Baked in small batches, so it sells out quickly.',
    images: [],
  ),
  Product(
    id: 4,
    name: 'Milk Bread (400 g)',
    category: 'Breads',
    price: 45,
    inStock: true,
    description:
        'Soft white loaf baked every morning. Good for toast and sandwiches.',
    images: [],
  ),
  Product(
    id: 5,
    name: 'Whole Wheat Bread (400 g)',
    category: 'Breads',
    price: 60,
    inStock: true,
    description: 'A dense, slightly sweet whole wheat loaf that keeps well for a few days.',
    images: [],
  ),
  Product(
    id: 6,
    name: 'Nankhatai (250 g)',
    category: 'Cookies',
    price: 150,
    inStock: true,
    description: 'Crumbly ghee cookies with cardamom, sold by the 250 g box.',
    images: [],
  ),
  Product(
    id: 7,
    name: 'Veg Puff',
    category: 'Snacks',
    price: 25,
    inStock: true,
    description:
        'Flaky pastry filled with spiced potato and peas. Best eaten warm.',
    images: [],
  ),
  Product(
    id: 8,
    name: 'Paneer Puff',
    category: 'Snacks',
    price: 35,
    inStock: true,
    description:
        'Flaky pastry filled with spiced paneer. Baked fresh through the day.',
    images: [],
  ),
];

/// The 3 products shown on the Home page.
final featuredProducts = allProducts.take(3).toList();

/// Finds a product from the id in /product?id=12 (null if not found).
Product? findProduct(String? id) {
  final n = int.tryParse(id ?? '');
  for (final p in allProducts) {
    if (p.id == n) return p;
  }
  return null;
}
