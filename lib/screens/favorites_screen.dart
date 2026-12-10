
import 'package:material_ui/material_ui.dart';
import 'package:store_catalog/widgest/product_card.dart';

import '../services/favorites_controller.dart';


import 'product_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final FavoritesController favoritesController;

  const FavoritesScreen({
    super.key,
    required this.favoritesController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: favoritesController,
      builder: (context, child) {
        final products = favoritesController.favorites;

        if (products.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 65,
                ),

                SizedBox(height: 12),

                Text(
                  'Todavía no tienes productos favoritos.',
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            return ProductCard(
              product: product,
              isFavorite: true,

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      product: product,
                      favoritesController: favoritesController,
                    ),
                  ),
                );
              },

              onFavoritePressed: () {
                favoritesController.toggleFavorite(product);
              },
            );
          },
        );
      },
    );
  }
}
