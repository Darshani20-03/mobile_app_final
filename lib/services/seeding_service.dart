import 'package:firebase_auth/firebase_auth.dart';
import '../services/product_service.dart';

class SeedingService {
  static final ProductService _productService = ProductService();

  static Future<void> seedApp() async {
    // Check if user is logged in (required by rules)
    if (FirebaseAuth.instance.currentUser == null) {
      throw Exception('You must be logged in to seed the database. Please sign up or log in first.');
    }
    final List<Map<String, dynamic>> products = [
      // Ladies Category
      {
        'name': 'Baazir Elegant Gown',
        'description': 'A premium elegant gown for special occasions. Features intricate patterns and high-quality fabric.',
        'price': 149.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/baazir.jpg',
        'brand': 'Baazir',
        'isPopular': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Boojori Summer Dress',
        'description': 'Lightweight and stylish summer dress. Perfect for casual outings and beach days.',
        'price': 89.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/boojori.jpg',
        'brand': 'Boojori',
        'isPopular': false,
        'sizes': ['XS', 'S', 'M', 'L'],
      },
      {
        'name': 'Elorah Evening Wear',
        'description': 'Sophisticated evening wear that exudes luxury. Handcrafted with premium silk.',
        'price': 199.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/Elorah.jpg',
        'brand': 'Elorah',
        'isPopular': true,
        'sizes': ['S', 'M', 'L'],
      },
      {
        'name': 'Hijaabi Modest Dress',
        'description': 'Elegant and modest dress design. Features a comfortable fit and beautiful draping.',
        'price': 129.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/hijaabi.jpg',
        'brand': 'Hijaabi',
        'isPopular': false,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Jihaadhikah Traditional',
        'description': 'Beautiful traditional attire with modern touches. High-quality craftsmanship.',
        'price': 159.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/jihaadhikah.jpg',
        'brand': 'Jihaadhikah',
        'isPopular': true,
        'sizes': ['M', 'L', 'XL'],
      },
      {
        'name': 'Quuirfko Classic',
        'description': 'Classic style for the modern woman. Versatile and timeless design.',
        'price': 110.00,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/Quuirfko.jpg',
        'brand': 'Quuirfko',
        'isPopular': false,
        'sizes': ['XS', 'S', 'M', 'L'],
      },
      {
        'name': 'Wedtrend Vintage Tea Dress',
        'description': 'Vintage tea dress perfect for cocktail parties, work, or church events.',
        'price': 79.99,
        'category': 'Ladies',
        'assetPath': 'assets/ladeis/Wedtrend Women\'s Vintage Tea Dress, Short Sleeve Cocktail Party Dress Work Church Casual Dress.jpg',
        'brand': 'Wedtrend',
        'isPopular': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      
      // Perfumes Category
      {
        'name': 'ELLOWA Fragrance',
        'description': 'A captivating scent that lasts all day. Notes of vanilla, jasmine, and sandalwood.',
        'price': 79.99,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/ELLOWA.jpg',
        'brand': 'ELLOWA',
        'isPopular': true,
      },
      {
        'name': 'Gemoga Intense',
        'description': 'Deep and mysterious fragrance for bold personalities. Premium concentrated scent.',
        'price': 145.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/gemoga.jpg',
        'brand': 'Gemoga',
        'isPopular': false,
      },
      {
        'name': 'GIBBAHI Pure Scent',
        'description': 'Luxury fragrance for the modern woman. Elegant bottle design and premium scent.',
        'price': 120.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/GIBBAHI.jpg',
        'brand': 'GIBBAHI',
        'isPopular': false,
      },
      {
        'name': 'Kokoloya Blossom',
        'description': 'Floral and fresh scent perfect for spring. Light and airy notes.',
        'price': 65.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/kokoloya.jpg',
        'brand': 'Kokoloya',
        'isPopular': true,
      },
      {
        'name': 'Perfume of Gifi',
        'description': 'Unique and artistic fragrance. A true signature scent for the sophisticated.',
        'price': 180.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/perfume of gifi.jpg',
        'brand': 'Gifi',
        'isPopular': true,
      },
      {
        'name': 'Timeless Charm Pink',
        'description': 'Captured in pink, this timeless charm fragrance is delicate and feminine.',
        'price': 89.99,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/Timeless charm,captured in pink.jpg',
        'brand': 'Timeless',
        'isPopular': false,
      },
      {
        'name': 'Visual Experience',
        'description': 'A well-crafted fragrance that brings a unique sensory and visual experience.',
        'price': 155.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/Use a well-crafted picture to bring you a unique visual experience_.jpg',
        'brand': 'Experience',
        'isPopular': true,
      },
      {
        'name': 'Welwoh Essence',
        'description': 'The essence of elegance. A balanced fragrance for any time of day.',
        'price': 99.00,
        'category': 'Perfumes',
        'assetPath': 'assets/perfume/welwoh.jpg',
        'brand': 'Welwoh',
        'isPopular': false,
      },
      
      // Shoes Category
      {
        'name': 'Metallic Point Toe Heels',
        'description': 'Stunning metallic point toe stiletto heels. Adds a touch of glamour to any outfit.',
        'price': 110.00,
        'category': 'Shoes',
        'assetPath': 'assets/shoes/Metallic Point Toe Stiletto Heeled Court Pumps.jpg',
        'brand': 'Designer',
        'isPopular': true,
        'sizes': ['36', '37', '38', '39', '40'],
      },
      {
        'name': 'Shiny Strap Stiletto',
        'description': 'Shiny strap contoured stiletto heels for maximum comfort and style.',
        'price': 95.00,
        'category': 'Shoes',
        'assetPath': 'assets/shoes/Shiny Strap Contoured Stiletto Heels - Silver 9_5cm Heel _ 39.jpg',
        'brand': 'Luxury',
        'isPopular': true,
        'sizes': ['37', '38', '39', '40'],
      },
      {
        'name': 'Sobah Evening Shoes',
        'description': 'Elegant evening shoes for formal events. Comfortable enough for dancing.',
        'price': 130.00,
        'category': 'Shoes',
        'assetPath': 'assets/shoes/sobah.jpg',
        'brand': 'Sobah',
        'isPopular': false,
        'sizes': ['36', '38', '39', '41'],
      },
      {
        'name': 'Wiyodah Classic Pumps',
        'description': 'Classic pumps that never go out of style. Perfect for the office or evening.',
        'price': 85.00,
        'category': 'Shoes',
        'assetPath': 'assets/shoes/wiyodah.jpg',
        'brand': 'Wiyodah',
        'isPopular': false,
        'sizes': ['37', '38', '39', '40'],
      },
      {
        'name': 'Women Pointed High Heels',
        'description': 'Sharp and sophisticated pointed high heels for the confident woman.',
        'price': 120.00,
        'category': 'Shoes',
        'assetPath': 'assets/shoes/Women Pointed High Heels.jpg',
        'brand': 'Premium',
        'isPopular': true,
        'sizes': ['36', '37', '38', '39', '40', '41'],
      },
    ];

    await _productService.seedProducts(products);
  }
}
