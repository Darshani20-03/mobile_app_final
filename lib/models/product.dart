class Product {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double? originalPrice;
  final List<String> images;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final double rating;
  final int reviewCount;
  final bool isFeatured;
  final bool isNew;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.images,
    required this.category,
    required this.sizes,
    required this.colors,
    required this.rating,
    required this.reviewCount,
    this.isFeatured = false,
    this.isNew = false,
  });

  double? get discountPercent {
    if (originalPrice == null) return null;
    return ((originalPrice! - price) / originalPrice! * 100).roundToDouble();
  }
}

// ── Dummy Data ──────────────────────────────────────────────
final List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'Elorah Elegant Dress',
    brand: 'Elorah',
    description: 'A beautiful elegant dress perfect for any occasion. Made with premium fabric for all-day comfort.',
    price: 49.99,
    originalPrice: 79.99,
    images: [
      'assets/ladeis/Elorah.jpg',
    ],
    category: 'Dresses',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['Floral Pink', 'Blue', 'White'],
    rating: 4.5,
    reviewCount: 128,
    isFeatured: true,
    isNew: true,
  ),
  Product(
    id: '2',
    name: 'Metallic Point Toe Heels',
    brand: 'Designer',
    description: 'Elegant metallic point toe stiletto heels perfect for special occasions.',
    price: 89.99,
    originalPrice: 110.00,
    images: [
      'assets/shoes/Metallic Point Toe Stiletto Heeled Court Pumps.jpg',
    ],
    category: 'Shoes',
    sizes: ['36', '37', '38', '39', '40', '41', '42'],
    colors: ['Silver', 'Black'],
    rating: 4.8,
    reviewCount: 256,
    isFeatured: true,
  ),
  Product(
    id: '3',
    name: 'Quuirfko Classic Dress',
    brand: 'Quuirfko',
    description: 'Chic classic dress for a bold, fashion-forward look. Perfect for office or casual outings.',
    price: 65.00,
    images: [
      'assets/ladeis/Quuirfko.jpg',
    ],
    category: 'Dresses',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['Beige', 'Black', 'Grey'],
    rating: 4.3,
    reviewCount: 89,
    isNew: true,
  ),
  Product(
    id: '4',
    name: 'Shiny Strap Stiletto Heels',
    brand: 'Luxury',
    description: 'Classic shiny strap stiletto heels that flatter every figure. Premium design for maximum comfort.',
    price: 59.99,
    originalPrice: 80.00,
    images: [
      'assets/shoes/Shiny Strap Contoured Stiletto Heels - Silver 9_5cm Heel _ 39.jpg',
    ],
    category: 'Shoes',
    sizes: ['24', '25', '26', '27', '28', '29', '30'],
    colors: ['Silver', 'Black', 'Blue'],
    rating: 4.6,
    reviewCount: 312,
    isFeatured: true,
  ),
  Product(
    id: '5',
    name: 'Wedtrend Vintage Dress',
    brand: 'Wedtrend',
    description: 'Elegant vintage tea dress for evening events. Minimalist design with a luxurious feel.',
    price: 79.99,
    images: [
      'assets/ladeis/Wedtrend Women\'s Vintage Tea Dress, Short Sleeve Cocktail Party Dress Work Church Casual Dress.jpg',
    ],
    category: 'Dresses',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['Champagne', 'Black', 'Dusty Rose'],
    rating: 4.7,
    reviewCount: 174,
    isNew: true,
  ),
  Product(
    id: '6',
    name: 'GIBBAHI Perfume',
    brand: 'GIBBAHI',
    description: 'Premium perfume with elegant notes. Perfect for daily wear and special occasions.',
    price: 129.99,
    originalPrice: 180.00,
    images: [
      'assets/perfume/GIBBAHI.jpg',
    ],
    category: 'Accessories',
    sizes: ['One Size'],
    colors: ['Gold', 'Silver', 'Black'],
    rating: 4.9,
    reviewCount: 203,
    isFeatured: true,
  ),
  Product(
    id: '7',
    name: 'Boojori Fashion Dress',
    brand: 'Boojori',
    description: 'Flowing fashion dress perfect for summer days. Features a beautiful design and comfortable fit.',
    price: 35.99,
    originalPrice: 69.99,
    images: [
      'assets/ladeis/boojori.jpg',
    ],
    category: 'Dresses',
    sizes: ['XS', 'S', 'M', 'L', 'XL'],
    colors: ['Floral', 'Blue', 'White'],
    rating: 4.4,
    reviewCount: 156,
    isFeatured: true,
  ),
  Product(
    id: '8',
    name: 'ELLOWA Perfume',
    brand: 'ELLOWA',
    description: 'Elegant perfume for special occasions. Features a premium scent and beautiful packaging.',
    price: 45.99,
    originalPrice: 89.99,
    images: [
      'assets/perfume/ELLOWA.jpg',
    ],
    category: 'Accessories',
    sizes: ['XS', 'S', 'M', 'L'],
    colors: ['Pink', 'Red', 'Navy'],
    rating: 4.6,
    reviewCount: 92,
    isFeatured: true,
  ),
  Product(
    id: '9',
    name: 'Baazir Elegant Dress',
    brand: 'Baazir',
    description: 'Elegant dress with intricate patterns. Perfect for festivals and casual outings.',
    price: 39.99,
    originalPrice: 75.00,
    images: [
      'assets/ladeis/baazir.jpg',
    ],
    category: 'Dresses',
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['Multi', 'Brown', 'Cream'],
    rating: 4.3,
    reviewCount: 78,
    isFeatured: true,
  ),
];

final List<String> categories = [
  'All',
  'Dresses',
  'Tops',
  'Bottoms',
  'Shoes',
  'Bags',
  'Accessories',
];