class Product {
  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final String description;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.description,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'] ?? "",
      thumbnail: json['thumbnail'] ?? "",
      price: (json['price'] as num).toDouble(),
      description: json['description'] ?? "",
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "thumbnail": thumbnail,
      "price": price,
      "description": description,
      "rating": rating,
    };
  }
}
