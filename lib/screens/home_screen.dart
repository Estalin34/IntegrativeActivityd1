
import 'package:material_ui/material_ui.dart';
import 'package:store_catalog/widgest/product_card.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../services/favorites_controller.dart';


import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final ProductService productService;
  final FavoritesController favoritesController;

  const HomeScreen({
    super.key,
    required this.productService,
    required this.favoritesController,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _searchController = TextEditingController();

  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  String _activeSearchQuery = '';

  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Descarga los productos desde la API.
  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final products =
          await widget.productService.getProducts();

      if (!mounted) return;

      setState(() {
        _allProducts = products;
        _filteredProducts = _filterProducts(
          products,
          _activeSearchQuery.toLowerCase(),
        );
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.toString();
        _isLoading = false;
      });
    }
  }

  // Busca por nombre o categoría.
  void _searchProducts() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final query = _searchController.text.trim();

    setState(() {
      _activeSearchQuery = query;
      _filteredProducts = _filterProducts(
        _allProducts,
        query.toLowerCase(),
      );
    });
  }

  List<Product> _filterProducts(List<Product> products, String query) {
    if (query.isEmpty) return products;

    return products.where((product) {
      return product.title.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
    }).toList();
  }

  // Limpia el buscador.
  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _activeSearchQuery = '';
      _filteredProducts = _allProducts;
    });

    _formKey.currentState?.reset();
  }

  // Abre los detalles del producto.
  void _openDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          product: product,
          favoritesController: widget.favoritesController,
        ),
      ),
    );
  }

  // Construye los resultados.
  Widget _buildResults() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off,
                size: 55,
              ),

              const SizedBox(height: 12),

              const Text(
                'No se pudieron cargar los productos.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                _error!,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),

              const SizedBox(height: 10),

              FilledButton.icon(
                onPressed: _loadProducts,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredProducts.isEmpty) {
      return Center(
        child: Text(
          _activeSearchQuery.isEmpty
              ? 'No se encontraron productos.'
              : 'No se encontraron productos para "$_activeSearchQuery".',
          textAlign: TextAlign.center,
        ),
      );
    }

    return AnimatedBuilder(
      animation: widget.favoritesController,
      builder: (context, child) {
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: _filteredProducts.length,
          itemBuilder: (context, index) {
            final product = _filteredProducts[index];

            return ProductCard(
              product: product,
              isFavorite: widget.favoritesController
                  .isFavorite(product),
              onTap: () => _openDetails(product),
              onFavoritePressed: () {
                widget.favoritesController
                    .toggleFavorite(product);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bienvenido a Mi Tienda',
            style: Theme.of(context)
                .textTheme.headlineSmall,
          ),

          const SizedBox(height: 6),

          const Text(
            'Encuentra tus productos favoritos.',
          ),

          const SizedBox(height: 18),

          // Formulario de búsqueda.
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _searchController,

                  decoration: const InputDecoration(
                    labelText: 'Buscar producto',
                    hintText: 'Ej. Backpack',
                    prefixIcon: Icon(Icons.search),
                  ),

                  textInputAction: TextInputAction.search,

                  validator: (value) {
                    // Primera validación.
                    if (value == null ||
                        value.trim().isEmpty) {
                      return 'Escribe un producto';
                    }

                    // Segunda validación.
                    if (value.trim().length < 3) {
                      return 'Escribe al menos 3 caracteres';
                    }

                    return null;
                  },

                  onFieldSubmitted: (_) => _searchProducts(),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _searchProducts,
                        icon: const Icon(Icons.search),
                        label: const Text('Buscar'),
                      ),
                    ),

                    const SizedBox(width: 8),

                    IconButton(
                      onPressed: _clearSearch,
                      icon: const Icon(Icons.clear),
                      tooltip: 'Limpiar búsqueda',
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Catálogo de productos',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 10),

          Expanded(
            child: _buildResults(),
          ),
        ],
      ),
    );
  }
}
