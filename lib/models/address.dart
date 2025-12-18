class Address {
  final String id;
  final String label; // Home, Work, Other
  final String fullAddress;
  final String? building;
  final String? floor;
  final String? apartment;
  final String? landmark;
  final String phoneNumber;
  final bool isDefault;

  Address({
    required this.id,
    required this.label,
    required this.fullAddress,
    this.building,
    this.floor,
    this.apartment,
    this.landmark,
    required this.phoneNumber,
    this.isDefault = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      label: json['label'],
      fullAddress: json['fullAddress'],
      building: json['building'],
      floor: json['floor'],
      apartment: json['apartment'],
      landmark: json['landmark'],
      phoneNumber: json['phoneNumber'],
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'fullAddress': fullAddress,
      'building': building,
      'floor': floor,
      'apartment': apartment,
      'landmark': landmark,
      'phoneNumber': phoneNumber,
      'isDefault': isDefault,
    };
  }
}
