import 'package:flutter/material.dart';
import '../models/data.dart'; // Import Product, Category, categories
import '../widgets/product_card.dart'; // Import ProductCard

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key); // [cite: 985]

  @override
  State<SearchScreen> createState() => _SearchScreenState(); // [cite: 986]
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> searchResults = [];
  bool isSearching = false; // [cite: 986]

  @override
  void initState() {
    super.initState();
    // Mendengarkan perubahan teks secara real-time
    _searchController.addListener(() {
      performSearch(_searchController.text);
    });
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        searchResults = [];
        isSearching = false; // [cite: 987]
      });
      return;
    }

    setState(() {
      isSearching = true;
      // Mencari di semua produk dari semua kategori
      searchResults = categories
          .expand((category) => category.products)
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()) ||
              product.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search products...',
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                performSearch('');
              },
            ),
          ),
          autofocus: true,
          onSubmitted: performSearch,
        ),
      ),
      body: isSearching
          ? searchResults.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 80, color: Colors.grey.shade300),
                      const SizedBox(height: 16),
                      Text(
                        'No products found',
                        style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: searchResults.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: searchResults[index]);
                  },
                )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search, size: 80, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text(
                    'Start searching',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
    );
  }
}