import 'package:flutter/material.dart';
import '../models/data.dart'; // Import Category dan Product
import '../widgets/product_card.dart'; // Import ProductCard

class ProductListScreen extends StatefulWidget {
  final Category category; // [cite: 892]
  const ProductListScreen({Key? key, required this.category}) : super(key: key); // [cite: 893]

  @override
  State<ProductListScreen> createState() => _ProductListScreenState(); // [cite: 893]
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _sortBy = 'name'; // [cite: 894]
  
  // Getter untuk produk yang sudah disortir
  List<Product> get sortedProducts {
    List<Product> products = List.from(widget.category.products);
    switch (_sortBy) { // [cite: 895]
      case 'price_low':
        // Catatan: Membandingkan string harga mungkin tidak akurat, 
        // idealnya data harga harus diubah ke double/int untuk sorting yang benar.
        // Asumsi format string harga memungkinkan perbandingan leksikografi sederhana.
        products.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_high':
        products.sort((a, b) => b.price.compareTo(a.price));
        break; // [cite: 895]
      case 'rating':
        products.sort((a, b) => b.rating.compareTo(a.rating)); // [cite: 896]
        break;
      default:
        products.sort((a, b) => a.name.compareTo(b.name));
    }
    return products; // [cite: 896]
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                _sortBy = value; // [cite: 897]
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'name', child: Text('Sort by Name')),
              const PopupMenuItem(value: 'price_low', child: Text('Price: Low to High')),
              const PopupMenuItem(value: 'price_high', child: Text('Price: High to Low')), // [cite: 897]
              const PopupMenuItem(value: 'rating', child: Text('Highest Rating')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: widget.category.color.withOpacity(0.1),
            child: Row(
              children: [
                Icon(widget.category.icon, color: widget.category.color),
                const SizedBox(width: 12),
                Text(
                  '${sortedProducts.length} Products Available', // [cite: 897]
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: widget.category.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16), // [cite: 898]
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: sortedProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(product: sortedProducts[index]); // [cite: 899]
              },
            ),
          ),
        ],
      ),
    );
  }
}