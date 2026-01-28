import 'location.dart';

class BusinessHours {
  final String open;
  final String close;
  final bool isClosed;

  BusinessHours({
    required this.open,
    required this.close,
    required this.isClosed,
  });

  Map<String, dynamic> toJson() => {
        'open': open,
        'close': close,
        'isClosed': isClosed,
      };

  factory BusinessHours.fromJson(Map<String, dynamic> json) => BusinessHours(
        open: json['open'] ?? '',
        close: json['close'] ?? '',
        isClosed: json['isClosed'] ?? false,
      );

  BusinessHours copyWith({
    String? open,
    String? close,
    bool? isClosed,
  }) =>
      BusinessHours(
        open: open ?? this.open,
        close: close ?? this.close,
        isClosed: isClosed ?? this.isClosed,
      );
}

class Shop {
  final String id;
  final String ownerId;
  final String shopName;
  final String licenseNumber;
  final String category;
  final String address;
  final Location location;
  final double deliveryRadius;
  final double baseDeliveryCharge;
  final double perKmCharge;
  final double minOrderAmount;
  final bool isVerified;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isOpen;
  final bool deliveryAvailable;
  final Map<String, BusinessHours> businessHours;

  Shop({
    required this.id,
    required this.ownerId,
    required this.shopName,
    required this.licenseNumber,
    required this.category,
    required this.address,
    required this.location,
    required this.deliveryRadius,
    required this.baseDeliveryCharge,
    required this.perKmCharge,
    required this.minOrderAmount,
    required this.isVerified,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.isOpen,
    required this.deliveryAvailable,
    required this.businessHours,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'ownerId': ownerId,
        'shopName': shopName,
        'licenseNumber': licenseNumber,
        'category': category,
        'address': address,
        'location': location.toJson(),
        'deliveryRadius': deliveryRadius,
        'baseDeliveryCharge': baseDeliveryCharge,
        'perKmCharge': perKmCharge,
        'minOrderAmount': minOrderAmount,
        'isVerified': isVerified,
        'rating': rating,
        'reviewCount': reviewCount,
        'imageUrl': imageUrl,
        'isOpen': isOpen,
        'deliveryAvailable': deliveryAvailable,
        'businessHours': businessHours.map(
          (key, value) => MapEntry(key, value.toJson()),
        ),
      };

  factory Shop.fromJson(Map<String, dynamic> json) {
    final hoursMap = json['businessHours'] as Map<String, dynamic>? ?? {};
    return Shop(
      id: json['id'] ?? '',
      ownerId: json['ownerId'] ?? '',
      shopName: json['shopName'] ?? '',
      licenseNumber: json['licenseNumber'] ?? '',
      category: json['category'] ?? '',
      address: json['address'] ?? '',
      location: Location.fromJson(json['location'] ?? {}),
      deliveryRadius: (json['deliveryRadius'] ?? 0).toDouble(),
      baseDeliveryCharge: (json['baseDeliveryCharge'] ?? 0).toDouble(),
      perKmCharge: (json['perKmCharge'] ?? 0).toDouble(),
      minOrderAmount: (json['minOrderAmount'] ?? 0).toDouble(),
      isVerified: json['isVerified'] ?? false,
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      isOpen: json['isOpen'] ?? true,
      deliveryAvailable: json['deliveryAvailable'] ?? true,
      businessHours: hoursMap.map(
        (key, value) => MapEntry(
          key,
          BusinessHours.fromJson(value as Map<String, dynamic>),
        ),
      ),
    );
  }

  Shop copyWith({
    String? id,
    String? ownerId,
    String? shopName,
    String? licenseNumber,
    String? category,
    String? address,
    Location? location,
    double? deliveryRadius,
    double? baseDeliveryCharge,
    double? perKmCharge,
    double? minOrderAmount,
    bool? isVerified,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    bool? isOpen,
    bool? deliveryAvailable,
    Map<String, BusinessHours>? businessHours,
  }) =>
      Shop(
        id: id ?? this.id,
        ownerId: ownerId ?? this.ownerId,
        shopName: shopName ?? this.shopName,
        licenseNumber: licenseNumber ?? this.licenseNumber,
        category: category ?? this.category,
        address: address ?? this.address,
        location: location ?? this.location,
        deliveryRadius: deliveryRadius ?? this.deliveryRadius,
        baseDeliveryCharge: baseDeliveryCharge ?? this.baseDeliveryCharge,
        perKmCharge: perKmCharge ?? this.perKmCharge,
        minOrderAmount: minOrderAmount ?? this.minOrderAmount,
        isVerified: isVerified ?? this.isVerified,
        rating: rating ?? this.rating,
        reviewCount: reviewCount ?? this.reviewCount,
        imageUrl: imageUrl ?? this.imageUrl,
        isOpen: isOpen ?? this.isOpen,
        deliveryAvailable: deliveryAvailable ?? this.deliveryAvailable,
        businessHours: businessHours ?? Map.from(this.businessHours),
      );
}
