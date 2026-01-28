import 'location.dart';

enum UserRole {
  consumer,
  shopOwner,
}

class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final Location? location;
  final List<UserRole> roles;
  final String? profileImage;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    this.location,
    required this.roles,
    this.profileImage,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'address': address,
        'location': location?.toJson(),
        'roles': roles.map((r) => r.name).toList(),
        'profileImage': profileImage,
        'createdAt': createdAt.toIso8601String(),
      };

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        phone: json['phone'] ?? '',
        address: json['address'] ?? '',
        location: json['location'] != null
            ? Location.fromJson(json['location'])
            : null,
        roles: (json['roles'] as List<dynamic>?)
                ?.map((r) => UserRole.values.firstWhere(
                      (role) => role.name == r,
                      orElse: () => UserRole.consumer,
                    ))
                .toList() ??
            [],
        profileImage: json['profileImage'],
        createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      );
}
