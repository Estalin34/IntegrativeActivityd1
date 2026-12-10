
import 'package:material_ui/material_ui.dart';

import 'screens/main_screen.dart';

import 'services/favorites_controller.dart';

import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final themeController = ThemeController();

  final favoritesController = FavoritesController();

  // Recuperar el tema guardado.
  await themeController.load();

  // Recuperar los productos favoritos.
  await favoritesController.load();

  runApp(
    CatalogoApp(
      themeController: themeController,
      favoritesController: favoritesController,
    ),
  );
}


class CatalogoApp extends StatelessWidget {
  final ThemeController themeController;
  final FavoritesController favoritesController;

  const CatalogoApp({
    super.key,
    required this.themeController,
    required this.favoritesController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          title: 'Mi Tienda',

          // Tema claro.
          theme: AppTheme.light,

          // Tema oscuro.
          darkTheme: AppTheme.dark,

          // Selección actual.
          themeMode: themeController.themeMode,

          home: MainScreen(
            themeController: themeController,
            favoritesController: favoritesController,
          ),
        );
      },
    );
  }
}
