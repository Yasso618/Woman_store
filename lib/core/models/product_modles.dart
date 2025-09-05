class ProductModles {
  String? id;
  String? image;
  String? title;
  String? description;
  double? price;
  bool isFeatured;
  bool isPopular;

  ProductModles({
    this.id,
    this.image,
    this.title,
    this.description,
    this.price,
    this.isFeatured = false,
    this.isPopular = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'price': price,
      'isFeatured': isFeatured,
      'isPopular': isPopular,
    };
  }

  factory ProductModles.fromMap(Map<String, dynamic> map) {
    return ProductModles(
      image: map['imageUrl'],
      title: map['title'],
      description: map['description'],
      price: map['price']?.toDouble(),
      isFeatured: map['isFeatured'] ?? false,
      isPopular: map['isPopular'] ?? false,
    );
  }
}
