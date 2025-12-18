import 'order.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImage;
  final DateTime createdAt;
  final List<Address> addresses;
  final List<String> favoriteMenuItems;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImage,
    required this.createdAt,
    this.addresses = const [],
    this.favoriteMenuItems = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profileImage'],
      createdAt: DateTime.parse(json['createdAt']),
      addresses: (json['addresses'] as List?)
              ?.map((a) => Address.fromJson(a))
              .toList() ??
          [],
      favoriteMenuItems: List<String>.from(json['favoriteMenuItems'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'createdAt': createdAt.toIso8601String(),
      'addresses': addresses.map((a) => a.toJson()).toList(),
      'favoriteMenuItems': favoriteMenuItems,
    };
  }
}
