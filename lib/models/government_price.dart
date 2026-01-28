class GovernmentPrice {
  final String id;
  final String itemName;
  final String category;
  final String unit;
  final double officialPrice;
  final double previousPrice;
  final String imageUrl;
  final String lastUpdated;

  GovernmentPrice({
    required this.id,
    required this.itemName,
    required this.category,
    required this.unit,
    required this.officialPrice,
    required this.previousPrice,
    required this.imageUrl,
    required this.lastUpdated,
  });

  double get priceChange => officialPrice - previousPrice;
  bool get hasIncreased => priceChange > 0;
  bool get hasDecreased => priceChange < 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'itemName': itemName,
        'category': category,
        'unit': unit,
        'officialPrice': officialPrice,
        'previousPrice': previousPrice,
        'imageUrl': imageUrl,
        'lastUpdated': lastUpdated,
      };

  factory GovernmentPrice.fromJson(Map<String, dynamic> json) => GovernmentPrice(
        id: json['id'] ?? '',
        itemName: json['itemName'] ?? '',
        category: json['category'] ?? '',
        unit: json['unit'] ?? '',
        officialPrice: (json['officialPrice'] ?? 0).toDouble(),
        previousPrice: (json['previousPrice'] ?? 0).toDouble(),
        imageUrl: json['imageUrl'] ?? '',
        lastUpdated: json['lastUpdated'] ?? '',
      );
}
