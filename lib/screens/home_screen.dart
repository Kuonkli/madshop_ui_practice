import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';
import '../widgets/product_card.dart';
import 'product_screen.dart';
import '../data/favorites_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> products = [
    {
      'id': 1,
      'name': 'Nike Air Max 270',
      'price': '\$129.99',
      'image': 'assets/images/nike_air_max.jpg',
      'description': 'Comfortable running shoes with advanced cushioning technology.',
    },
    {
      'id': 2,
      'name': 'Adidas Ultraboost',
      'price': '\$149.99',
      'image': 'assets/images/adidas_ultraboost.jpg',
      'description': 'High-performance running shoes with responsive cushioning.',
    },
    {
      'id': 3,
      'name': 'Puma RS-X',
      'price': '\$119.99',
      'image': 'assets/images/puma_rsx.jpg',
      'description': 'Stylish sneakers with retro design and modern comfort.',
    },
    {
      'id': 4,
      'name': 'New Balance 574',
      'price': '\$89.99',
      'image': 'assets/images/new_balance_574.jpg',
      'description': 'Classic lifestyle sneakers with superior comfort.',
    },
  ];

  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    'Shop',
                    style: AppTextStyles.title,
                  ),
                  const SizedBox(width: 32),
                  Expanded(
                    child: TextField(
                      style: const TextStyle(fontSize: 20),
                      controller: searchController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.primary.withAlpha(50),
                        labelStyle: const TextStyle(fontSize: 16, color: AppColors.primary),
                        labelText: 'Clothing',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Consumer<FavoritesProvider>(
                  builder: (context, favoritesProvider, child) {
                    return GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.68,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        final isFavorite = favoritesProvider.isFavorite(product['id']);

                        return ProductCard(
                          productId: product['id'],
                          name: product['name'],
                          price: product['price'],
                          description: product['description'],
                          isFavorite: isFavorite,
                          imageUrl: product['image'],
                          onFavoriteToggle: (productId) {
                            favoritesProvider.toggleFavorite(product);
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductScreen(product: product),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}