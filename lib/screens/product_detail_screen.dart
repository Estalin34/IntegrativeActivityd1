
import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../services/favorites_controller.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final FavoritesController favoritesController;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.favoritesController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del producto'),

        actions: [
          AnimatedBuilder(
            animation: favoritesController,
            builder: (context, child) {
              final favorite =
                  favoritesController.isFavorite(product);

              return IconButton(
                onPressed: () {
                  favoritesController.toggleFavorite(product);
                },
                icon: Icon(
                  favorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: favorite ? Colors.red : null,
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen.
              Center(
                child: Image.network(
                  product.image,
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 260,
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 60,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Nombre.
              Text(
                product.title,
                style: Theme.of(context)
                    .textTheme.headlineSmall,
              ),

              const SizedBox(height: 12),

              // Precio.
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: Theme.of(context)
                    .textTheme.headlineMedium
                    ?.copyWith(
                      color: Theme.of(context)
                          .colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),

              const SizedBox(height: 12),

              // Categoría.
              Chip(
                label: Text(product.category),
              ),

              const SizedBox(height: 12),

              // Calificación.
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    '${product.rating.toStringAsFixed(1)} '
                    '(${product.ratingCount} valoraciones)',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Text(
                'Descripción del producto',
                style: Theme.of(context)
                    .textTheme.titleLarge,
              ),

              const SizedBox(height: 10),

              Text(
                product.description,
                style: const TextStyle(height: 1.6),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    favoritesController.toggleFavorite(product);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Se actualizó la lista de favoritos',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.favorite),
                  label: const Text(
                    'Agregar o quitar de favoritos',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
