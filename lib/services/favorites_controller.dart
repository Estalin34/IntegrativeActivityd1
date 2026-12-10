
import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';

class FavoritesController extends ChangeNotifier {
  final SharedPreferencesAsync _preferences =
      SharedPreferencesAsync();

  static const String _storageKey = 'favorite_products';

  List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);

  // Comprueba si un producto está guardado.
  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }

  // Recupera los favoritos guardados.
  Future<void> load() async {
    final saved =
        await _preferences.getStringList(_storageKey) ?? [];

    final loaded = <Product>[];

    for (final item in saved) {
      try {
        final decoded = jsonDecode(item);

        loaded.add(
          Product.fromJson(
            Map<String, dynamic>.from(decoded as Map),
          ),
        );
      } catch (_) {
        // Ignora elementos dañados.
      }
    }

    _favorites = loaded;
  }

  // Agrega o elimina un producto.
  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product)) {
      _favorites.removeWhere(
        (item) => item.id == product.id,
      );
    } else {
      _favorites.add(product);
    }

    notifyListeners();

    final saved = _favorites.map((item) {
      return jsonEncode(item.toJson());
    }).toList();

    await _preferences.setStringList(
      _storageKey,
      saved,
    );
  }
}
