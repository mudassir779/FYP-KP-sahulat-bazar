import 'location.dart';

ComplaintStatus _parseComplaintStatus(String status) {
  switch (status) {
    case 'pending':
      return ComplaintStatus.pending;
    case 'under_review':
      return ComplaintStatus.underReview;
    case 'resolved':
      return ComplaintStatus.resolved;
    default:
      return ComplaintStatus.pending;
  }
}

enum ComplaintStatus {
  pending,
  underReview,
  resolved,
}

class Complaint {
  final String id;
  final String userId;
  final String userName;
  final String userPhone;
  final String productName;
  final String productId;
  final double officialPrice;
  final double chargedPrice;
  final double priceDifference;
  final String shopName;
  final ShopLocation shopLocation;
  final List<String> photoUrls;
  final Location userLocation;
  final String description;
  final ComplaintStatus status;
  final DateTime filedDate;
  final DateTime? reviewDate;
  final DateTime? resolvedDate;
  final String? adminResponse;
  final String? actionTaken;

  Complaint({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.productName,
    required this.productId,
    required this.officialPrice,
    required this.chargedPrice,
    required this.priceDifference,
    required this.shopName,
    required this.shopLocation,
    required this.photoUrls,
    required this.userLocation,
    required this.description,
    required this.status,
    required this.filedDate,
    this.reviewDate,
    this.resolvedDate,
    this.adminResponse,
    this.actionTaken,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'userName': userName,
        'userPhone': userPhone,
        'productName': productName,
        'productId': productId,
        'officialPrice': officialPrice,
        'chargedPrice': chargedPrice,
        'priceDifference': priceDifference,
        'shopName': shopName,
        'shopLocation': shopLocation.toJson(),
        'photoUrls': photoUrls,
        'userLocation': userLocation.toJson(),
        'description': description,
        'status': status.name,
        'filedDate': filedDate.toIso8601String(),
        'reviewDate': reviewDate?.toIso8601String(),
        'resolvedDate': resolvedDate?.toIso8601String(),
        'adminResponse': adminResponse,
        'actionTaken': actionTaken,
      };

  factory Complaint.fromJson(Map<String, dynamic> json) {
    final statusStr = json['status'] ?? 'pending';
    return Complaint(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userPhone: json['userPhone'] ?? '',
      productName: json['productName'] ?? '',
      productId: json['productId'] ?? '',
      officialPrice: (json['officialPrice'] ?? 0).toDouble(),
      chargedPrice: (json['chargedPrice'] ?? 0).toDouble(),
      priceDifference: (json['priceDifference'] ?? 0).toDouble(),
      shopName: json['shopName'] ?? '',
      shopLocation: ShopLocation.fromJson(json['shopLocation'] ?? {}),
      photoUrls: (json['photoUrls'] as List<dynamic>?)
              ?.map((p) => p.toString())
              .toList() ??
          [],
      userLocation: Location.fromJson(json['userLocation'] ?? {}),
      description: json['description'] ?? '',
      status: _parseComplaintStatus(statusStr),
      filedDate: DateTime.parse(json['filedDate'] ?? DateTime.now().toIso8601String()),
      reviewDate: json['reviewDate'] != null
          ? DateTime.parse(json['reviewDate'])
          : null,
      resolvedDate: json['resolvedDate'] != null
          ? DateTime.parse(json['resolvedDate'])
          : null,
      adminResponse: json['adminResponse'],
      actionTaken: json['actionTaken'],
    );
  }
}

class ShopLocation {
  final double lat;
  final double lng;
  final String address;

  ShopLocation({
    required this.lat,
    required this.lng,
    required this.address,
  });

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'address': address,
      };

  factory ShopLocation.fromJson(Map<String, dynamic> json) => ShopLocation(
        lat: json['lat']?.toDouble() ?? 0.0,
        lng: json['lng']?.toDouble() ?? 0.0,
        address: json['address'] ?? '',
      );
}
