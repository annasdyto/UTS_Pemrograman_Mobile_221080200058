import 'package:flutter/material.dart';
import '../models/data.dart'; // Import model Category
import '../screens/product_list_screen.dart'; // Import ProductListScreen

class CategoryCard extends StatelessWidget {
  final Category category; // [cite: 890]
  const CategoryCard({Key? key, required this.category}) : super(key: key); // [cite: 891]

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductListScreen(category: category), // [cite: 891]
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                category.color.withOpacity(0.7),
                category.color,
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                category.icon,
                size: 60,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${category.products.length} items',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white70, // [cite: 892]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}