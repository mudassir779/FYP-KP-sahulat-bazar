import 'location.dart';

OrderStatus _parseOrderStatus(String status) {
  switch (status) {
    case 'placed':
      return OrderStatus.placed;
    case 'confirmed':
      return OrderStatus.confirmed;
    case 'preparing':
      return OrderStatus.preparing;
    case 'out_for_delivery':
      return OrderStatus.outForDelivery;
    case 'delivered':
      return OrderStatus.delivered;
    case 'cancelled':
      return OrderStatus.cancelled;
    default:
      return OrderStatus.placed;
  }
}

enum OrderStatus {
  placed,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

class OrderItem {
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final double subtotal;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.subtotal,
  });

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'productName': productName,
        'quantity': quantity,
        'price': price,
        'subtotal': subtotal,
      };

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        productId: json['productId'] ?? '',
        productName: json['productName'] ?? '',
        quantity: json['quantity'] ?? 0,
        price: (json['price'] ?? 0).toDouble(),
        subtotal: (json['subtotal'] ?? 0).toDouble(),
      );
}

class Order {
  final String id;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String shopId;
  final String shopName;
  final List<OrderItem> items;
  final double itemsTotal;
  final double deliveryCharge;
  final double totalAmount;
  final String deliveryAddress;
  final Location deliveryLocation;
  final double distance;
  final String specialInstructions;
  final String paymentMethod;
  final OrderStatus status;
  final DateTime orderDate;
  final DateTime? confirmedDate;
  final DateTime? deliveryDate;
  final String estimatedDeliveryTime;
  final double? rating;
  final String? review;

  Order({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.shopId,
    required this.shopName,
    required this.items,
    required this.itemsTotal,
    required this.deliveryCharge,
    required this.totalAmount,
    required this.deliveryAddress,
    required this.deliveryLocation,
    required this.distance,
    required this.specialInstructions,
    required this.paymentMethod,
    required this.status,
    required this.orderDate,
    this.confirmedDate,
    this.deliveryDate,
    required this.estimatedDeliveryTime,
    this.rating,
    this.review,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'customerId': customerId,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'shopId': shopId,
        'shopName': shopName,
        'items': items.map((i) => i.toJson()).toList(),
        'itemsTotal': itemsTotal,
        'deliveryCharge': deliveryCharge,
        'totalAmount': totalAmount,
        'deliveryAddress': deliveryAddress,
        'deliveryLocation': deliveryLocation.toJson(),
        'distance': distance,
        'specialInstructions': specialInstructions,
        'paymentMethod': paymentMethod,
        'status': status.name,
        'orderDate': orderDate.toIso8601String(),
        'confirmedDate': confirmedDate?.toIso8601String(),
        'deliveryDate': deliveryDate?.toIso8601String(),
        'estimatedDeliveryTime': estimatedDeliveryTime,
        'rating': rating,
        'review': review,
      };

  Order copyWith({
    String? id,
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? shopId,
    String? shopName,
    List<OrderItem>? items,
    double? itemsTotal,
    double? deliveryCharge,
    double? totalAmount,
    String? deliveryAddress,
    Location? deliveryLocation,
    double? distance,
    String? specialInstructions,
    String? paymentMethod,
    OrderStatus? status,
    DateTime? orderDate,
    DateTime? confirmedDate,
    DateTime? deliveryDate,
    String? estimatedDeliveryTime,
    double? rating,
    String? review,
  }) {
    return Order(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
      items: items ?? this.items,
      itemsTotal: itemsTotal ?? this.itemsTotal,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      distance: distance ?? this.distance,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      orderDate: orderDate ?? this.orderDate,
      confirmedDate: confirmedDate ?? this.confirmedDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      estimatedDeliveryTime: estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      rating: rating ?? this.rating,
      review: review ?? this.review,
    );
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    final statusStr = json['status'] ?? 'placed';
    return Order(
      id: json['id'] ?? '',
      customerId: json['customerId'] ?? '',
      customerName: json['customerName'] ?? '',
      customerPhone: json['customerPhone'] ?? '',
      shopId: json['shopId'] ?? '',
      shopName: json['shopName'] ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((i) => OrderItem.fromJson(i as Map<String, dynamic>))
              .toList() ??
          [],
      itemsTotal: (json['itemsTotal'] ?? 0).toDouble(),
      deliveryCharge: (json['deliveryCharge'] ?? 0).toDouble(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      deliveryAddress: json['deliveryAddress'] ?? '',
      deliveryLocation: Location.fromJson(json['deliveryLocation'] ?? {}),
      distance: (json['distance'] ?? 0).toDouble(),
      specialInstructions: json['specialInstructions'] ?? '',
      paymentMethod: json['paymentMethod'] ?? '',
      status: _parseOrderStatus(statusStr),
      orderDate: DateTime.parse(json['orderDate'] ?? DateTime.now().toIso8601String()),
      confirmedDate: json['confirmedDate'] != null
          ? DateTime.parse(json['confirmedDate'])
          : null,
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'])
          : null,
      estimatedDeliveryTime: json['estimatedDeliveryTime'] ?? '',
      rating: json['rating']?.toDouble(),
      review: json['review'],
    );
  }
}
