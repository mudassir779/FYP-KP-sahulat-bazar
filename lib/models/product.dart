class Product {
  final String id;
  final String shopId;
  final String productName;
  final String category;
  final double price;
  final double? governmentPrice;
  final String unit;
  final String description;
  final String imageUrl;
  final int stock;
  final bool isAvailable;

  Product({
    required this.id,
    required this.shopId,
    required this.productName,
    required this.category,
    required this.price,
    this.governmentPrice,
    required this.unit,
    required this.description,
    required this.imageUrl,
    required this.stock,
    required this.isAvailable,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'shopId': shopId,
        'productName': productName,
        'category': category,
        'price': price,
        'governmentPrice': governmentPrice,
        'unit': unit,
        'description': description,
        'imageUrl': imageUrl,
        'stock': stock,
        'isAvailable': isAvailable,
      };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] ?? '',
        shopId: json['shopId'] ?? '',
        productName: json['productName'] ?? '',
        category: json['category'] ?? '',
        price: (json['price'] ?? 0).toDouble(),
        governmentPrice: json['governmentPrice']?.toDouble(),
        unit: json['unit'] ?? '',
        description: json['description'] ?? '',
        imageUrl: json['imageUrl'] ?? '',
        stock: json['stock'] ?? 0,
        isAvailable: json['isAvailable'] ?? true,
      );

  Product copyWith({
    String? id,
    String? shopId,
    String? productName,
    String? category,
    double? price,
    double? governmentPrice,
    String? unit,
    String? description,
    String? imageUrl,
    int? stock,
    bool? isAvailable,
  }) =>
      Product(
        id: id ?? this.id,
        shopId: shopId ?? this.shopId,
        productName: productName ?? this.productName,
        category: category ?? this.category,
        price: price ?? this.price,
        governmentPrice: governmentPrice ?? this.governmentPrice,
        unit: unit ?? this.unit,
        description: description ?? this.description,
        imageUrl: imageUrl ?? this.imageUrl,
        stock: stock ?? this.stock,
        isAvailable: isAvailable ?? this.isAvailable,
      );
}
