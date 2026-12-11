import 'package:flutter_test/flutter_test.dart';
import 'package:store_catalog/models/product.dart';
import 'package:store_catalog/utils/product_sort.dart';

Product product(int id, double price, double rating) => Product(
  id: id,
  title: 'Producto $id',
  price: price,
  description: '',
  category: 'Prueba',
  image: '',
  rating: rating,
  ratingCount: 1,
);

List<int> ids(List<Product> products) => products.map((p) => p.id).toList();

void main() {
  late List<Product> products;

  setUp(() {
    products = [product(3, 30, 4.2), product(1, 10, 4.8), product(2, 20, 3.5)];
  });

  test('Conserva el orden original de los productos', () {
    expect(ids(sortProducts(products, ProductSort.original)), [3, 1, 2]);
  });

  test('Ordena de menor a mayor precio sin modificar la lista original', () {
    expect(ids(sortProducts(products, ProductSort.priceAscending)), [1, 2, 3]);
    expect(ids(products), [3, 1, 2]);
  });

  test('Ordena de mayor a menor precio', () {
    expect(ids(sortProducts(products, ProductSort.priceDescending)), [3, 2, 1]);
  });

  test('Ordena por mejor calificación', () {
    expect(ids(sortProducts(products, ProductSort.ratingDescending)), [1, 3, 2]);
  });

  test('Resuelve empates de precio o calificación por identificador', () {
    final tied = [product(8, 15, 4), product(4, 15, 4)];
    expect(ids(sortProducts(tied, ProductSort.priceAscending)), [4, 8]);
    expect(ids(sortProducts(tied, ProductSort.ratingDescending)), [4, 8]);
  });

  test('Ordena únicamente los productos del resultado filtrado', () {
    final filtered = products.where((p) => p.id != 3).toList();
    expect(ids(sortProducts(filtered, ProductSort.priceAscending)), [1, 2]);
  });

  test('Admite una lista vacía', () {
    expect(sortProducts([], ProductSort.priceDescending), isEmpty);
  });
}
