
import 'package:material_ui/material_ui.dart';

import '../services/product_service.dart';
import '../services/favorites_controller.dart';
import '../theme/theme_controller.dart';

import 'home_screen.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  final ThemeController themeController;
  final FavoritesController favoritesController;

  const MainScreen({
    super.key,
    required this.themeController,
    required this.favoritesController,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final ProductService _productService;

  final List<String> _titles = [
    'Mi Tienda',
    'Mis Favoritos',
    'Ajustes',
  ];

  @override
  void initState() {
    super.initState();
    _productService = ProductService();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        productService: _productService,
        favoritesController: widget.favoritesController,
      ),

      FavoritesScreen(
        favoritesController: widget.favoritesController,
      ),

      SettingsScreen(
        themeController: widget.themeController,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store),
            label: 'Inicio',
          ),

          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}
