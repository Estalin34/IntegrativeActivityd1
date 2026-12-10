
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  static const String baseUrl =
      'https://fakestoreapi.com';

  Future<List<Product>> getProducts() async {
    final url = Uri.parse('$baseUrl/products');

    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    // Comprueba si el servidor respondió correctamente.
    if (response.statusCode != 200) {
      throw Exception(
        'Error al consultar los productos: ${response.statusCode}',
      );
    }

    // Convierte el JSON recibido.
    final decoded = jsonDecode(
      utf8.decode(response.bodyBytes),
    );

    if (decoded is! List) {
      throw const FormatException(
        'La respuesta de la API no es una lista.',
      );
    }

    // Convierte cada elemento en un objeto Product.
    return decoded.map((item) {
      return Product.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }
}
