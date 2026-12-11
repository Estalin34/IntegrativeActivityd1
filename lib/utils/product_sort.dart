import '../models/product.dart';

enum ProductSort { original, priceAscending, priceDescending, ratingDescending }

// Ordena una copia para conservar el orden original de la API.
List<Product> sortProducts(List<Product> products, ProductSort order) {
  final result = List<Product>.of(products);
  if (order == ProductSort.original) return result;

  result.sort((a, b) {
    final comparison = switch (order) {
      ProductSort.original => 0,
      ProductSort.priceAscending => a.price.compareTo(b.price),
      ProductSort.priceDescending => b.price.compareTo(a.price),
      ProductSort.ratingDescending => b.rating.compareTo(a.rating),
    };
    // Si dos productos tienen el mismo valor, se ordenan por identificador.
    return comparison == 0 ? a.id.compareTo(b.id) : comparison;
  });
  return result;
}
