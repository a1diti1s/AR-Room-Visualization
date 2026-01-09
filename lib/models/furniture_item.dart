
class FurnitureItem {
  final String id;
  final String name;
  final String category;
  // final double price;
  final String description;
  final String imageUrl;
  final String modelUrl;
  final List<String> colors;
  final Map<String, double> dimensions;

  FurnitureItem({
    required this.id,
    required this.name,
    required this.category,
    // required this.price,
    required this.description,
    required this.imageUrl,
    required this.modelUrl,
    required this.colors,
    required this.dimensions,
  });

  factory FurnitureItem.fromJson(Map<String, dynamic> json) {
    return FurnitureItem(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      // price: json['price'].toDouble(),
      description: json['description'],
      imageUrl: json['imageUrl'],
      modelUrl: json['modelUrl'],
      colors: List<String>.from(json['colors']),
      dimensions: Map<String, double>.from(json['dimensions']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      // 'price': price,
      'description': description,
      'imageUrl': imageUrl,
      'modelUrl': modelUrl,
      'colors': colors,
      'dimensions': dimensions,
    };
  }
}