class ProductModel {
  final int id;
  final String title;
  final double price;
  final String thumbnail;
  final String description;
  final String? brand;
  final double rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.description,
    required this.rating,
    this.brand,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      description: json['description'],
      brand: json['brand'],
      rating: (json['rating'] as num).toDouble(),
    );
  }
}