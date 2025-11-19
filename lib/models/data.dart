import 'package:flutter/material.dart';

// Models
class Category {
  final String name;
  final IconData icon;
  final Color color;
  final List<Product> products; // [cite: 810]

  Category({
    required this.name,
    required this.icon,
    required this.color,
    required this.products,
  }); // [cite: 811]
}

class Product {
  final String name;
  final IconData icon;
  final String price; // [cite: 812]
  final String description;
  final double rating;
  final int reviews;
  final List<String> features;
  bool isFavorite; // [cite: 812]

  Product({
    required this.name,
    required this.icon,
    required this.price,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.features,
    this.isFavorite = false,
  }); // [cite: 813]
}

class CartItem {
  final Product product;
  int quantity; // [cite: 814]

  CartItem({required this.product, this.quantity = 1});
}

// Global State
class AppState {
  static List<Product> favorites = []; // [cite: 815]
  static List<CartItem> cart = [];
  static String userName = "Guest User"; // [cite: 816]
  static String userEmail = "guest@myshop.com";
}

// Data
final List<Category> categories = [
  Category(
    name: 'Makanan',
    icon: Icons.fastfood,
    color: Colors.orange,
    products: [
      Product(
        name: 'Nasi Goreng',
        icon: Icons.rice_bowl,
        price: 'Rp 25.000',
        description: 'Nasi goreng spesial dengan telur, ayam, dan bumbu rahasia yang menggugah selera',
        rating: 4.8,
        reviews: 245, // [cite: 829]
        features: ['Pedas Level 2', 'Termasuk Kerupuk', 'Pakai Telur'],
      ),
      Product(
        name: 'Mie Ayam',
        icon: Icons.ramen_dining,
        price: 'Rp 20.000',
        description: 'Mie ayam bakso dengan kuah kaldu yang lezat dan pangsit goreng',
        rating: 4.6,
        reviews: 189,
        features: ['Kuah Gurih', 'Ayam Cincang', 'Pangsit Goreng'], // [cite: 829]
      ),
      Product(
        name: 'Bakso',
        icon: Icons.soup_kitchen,
        price: 'Rp 18.000',
        description: 'Bakso sapi asli dengan kuah kaldu sapi yang kaya rasa',
        rating: 4.7,
        reviews: 312,
        features: ['Bakso Jumbo', 'Kuah Original', 'Mie Tambahan'], // [cite: 830]
      ),
      Product(
        name: 'Sate Ayam',
        icon: Icons.kebab_dining,
        price: 'Rp 30.000',
        description: 'Sate ayam bakar dengan bumbu kacang khas dan lontong',
        rating: 4.9,
        reviews: 421,
        features: ['20 Tusuk', 'Bumbu Kacang', 'Lontong'],
      ),
      Product(
        name: 'Gado-gado',
        icon: Icons.set_meal,
        price: 'Rp 15.000',
        description: 'Salad sayuran Indonesia dengan saus kacang dan kerupuk',
        rating: 4.5,
        reviews: 156,
        features: ['Sayuran Segar', 'Saus Kacang', 'Kerupuk Udang'],
      ),
      Product(
        name: 'Rendang',
        icon: Icons.dinner_dining,
        price: 'Rp 35.000',
        description: 'Daging sapi rendang dengan bumbu rempah yang kaya dan nasi putih',
        rating: 5.0,
        reviews: 578,
        features: ['Daging Premium', 'Bumbu Tradisional', 'Porsi Besar'], // [cite: 836]
      ),
    ],
  ),
  Category(
    name: 'Minuman',
    icon: Icons.local_drink,
    color: Colors.blue,
    products: [
      Product(
        name: 'Es Teh Manis',
        icon: Icons.local_cafe,
        price: 'Rp 5.000',
        description: 'Es teh manis segar dengan gula aren pilihan',
        rating: 4.3,
        reviews: 892,
        features: ['Gula Aren', 'Es Batu', 'Cup Besar'],
      ),
      Product(
        name: 'Jus Jeruk',
        icon: Icons.local_bar,
        price: 'Rp 12.000',
        description: 'Jus jeruk segar tanpa gula tambahan, 100% buah asli',
        rating: 4.6,
        reviews: 445,
        features: ['100% Fresh', 'Tanpa Gula', 'Vitamin C Tinggi'],
      ),
      Product(
        name: 'Kopi Latte',
        icon: Icons.coffee,
        price: 'Rp 15.000',
        description: 'Kopi latte dengan espresso pilihan dan susu premium', // [cite: 837]
        rating: 4.8,
        reviews: 667,
        features: ['Espresso Shot', 'Susu Full Cream', 'Latte Art'],
      ),
      Product(
        name: 'Es Campur',
        icon: Icons.icecream,
        price: 'Rp 18.000',
        description: 'Es campur dengan berbagai buah, jelly, dan sirup manis',
        rating: 4.7,
        reviews: 334,
        features: ['Buah Segar', 'Jelly Warna', 'Sirup Spesial'],
      ),
      Product(
        name: 'Smoothie Bowl',
        icon: Icons.blender,
        price: 'Rp 20.000',
        description: 'Smoothie mangga dengan topping granola dan buah segar',
        rating: 4.9,
        reviews: 289,
        features: ['Mixed Berry', 'Granola', 'Chia Seeds'],
      ),
      Product(
        name: 'Air Mineral',
        icon: Icons.water_drop,
        price: 'Rp 3.000',
        description: 'Air mineral kemasan 600ml dari pegunungan',
        rating: 4.2,
        reviews: 1023,
        features: ['600ml', 'Mineral Alami', 'BPA Free'], // [cite: 838]
      ),
    ],
  ),
  Category(
    name: 'Elektronik',
    icon: Icons.devices,
    color: Colors.deepPurple,
    products: [
      Product(
        name: 'Smartphone Pro',
        icon: Icons.phone_android,
        price: 'Rp 3.000.000',
        description: 'Smartphone dengan kamera 48MP, RAM 8GB, dan baterai 5000mAh',
        rating: 4.7,
        reviews: 1245,
        features: ['8GB RAM', '128GB Storage', 'Fast Charging'], // [cite: 838]
      ),
      Product(
        name: 'Laptop Gaming',
        icon: Icons.laptop,
        price: 'Rp 7.500.000',
        description: 'Laptop gaming dengan prosesor i7, GPU RTX, dan layar 144Hz',
        rating: 4.9,
        reviews: 678,
        features: ['Intel i7', 'RTX 3060', '144Hz Display'],
      ),
      Product(
        name: 'Headphone Pro',
        icon: Icons.headphones,
        price: 'Rp 500.000',
        description: 'Headphone wireless dengan noise cancelling dan bass premium',
        rating: 4.6,
        reviews: 892,
        features: ['Active ANC', 'Wireless', '40H Battery'], // [cite: 839]
      ),
      Product(
        name: 'Smartwatch',
        icon: Icons.watch,
        price: 'Rp 2.000.000',
        description: 'Smartwatch dengan monitor kesehatan dan GPS',
        rating: 4.8,
        reviews: 534,
        features: ['Heart Rate', 'GPS Tracker', 'Waterproof'], // [cite: 839]
      ),
      Product(
        name: 'Tablet Pro',
        icon: Icons.tablet,
        price: 'Rp 4.000.000',
        description: 'Tablet 10 inci dengan stylus pen dan keyboard support',
        rating: 4.7,
        reviews: 423,
        features: ['10.5 inch', 'Stylus Pen', 'Keyboard Ready'], // [cite: 852]
      ),
      Product(
        name: 'Bluetooth Speaker',
        icon: Icons.speaker,
        price: 'Rp 800.000',
        description: 'Speaker portable dengan suara 360 derajat dan bass mendalam',
        rating: 4.5,
        reviews: 756,
        features: ['360° Sound', 'Waterproof', '12H Playtime'], // [cite: 852]
      ),
    ],
  ),
];