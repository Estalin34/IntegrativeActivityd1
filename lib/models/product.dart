
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rating;
  final int ratingCount;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  // Convierte los datos JSON en un objeto Product.
  factory Product.fromJson(Map<String, dynamic> json) {
    final ratingData = json['rating'];

    final Map<String, dynamic> ratingJson =
        ratingData is Map
            ? Map<String, dynamic>.from(ratingData)
            : <String, dynamic>{};

    return Product(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? 'Sin nombre',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      rating: (ratingJson['rate'] as num?)?.toDouble() ?? 0.0,
      ratingCount: (ratingJson['count'] as num?)?.toInt() ?? 0,
    );
  }

  // Convierte el producto en JSON para guardarlo localmente.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': {
        'rate': rating,
        'count': ratingCount,
      },
    };
  }
}
