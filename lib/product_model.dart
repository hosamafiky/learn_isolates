class Product {
  final String id;
  final String title;
  final String description;
  final String category;
  final double price;
  final String imageUrl;

  const Product({required this.id, required this.title, required this.description, required this.category, required this.price, required this.imageUrl});

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'].toString(),
      title: map['title'],
      description: map['description'],
      category: map['category'],
      price: (map['price'] as num).toDouble(),
      imageUrl: map['image'],
    );
  }
}
