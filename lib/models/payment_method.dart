enum PaymentType {
  card,
  wallet,
}

class PaymentMethod {
  final String id;
  final PaymentType type;
  final String name; // Card holder name or wallet name
  final String lastFourDigits; // Last 4 digits of card or wallet ID
  final String? expiryDate; // For cards only (MM/YY)
  final String? cardType; // Visa, Mastercard, etc.
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.name,
    required this.lastFourDigits,
    this.expiryDate,
    this.cardType,
    this.isDefault = false,
  });

  String get displayName {
    if (type == PaymentType.card) {
      return '${cardType ?? 'Card'} •••• $lastFourDigits';
    } else {
      return '$name •••• $lastFourDigits';
    }
  }

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      id: json['id'],
      type: PaymentType.values.firstWhere(
        (t) => t.toString() == 'PaymentType.${json['type']}',
      ),
      name: json['name'],
      lastFourDigits: json['lastFourDigits'],
      expiryDate: json['expiryDate'],
      cardType: json['cardType'],
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString().split('.').last,
      'name': name,
      'lastFourDigits': lastFourDigits,
      'expiryDate': expiryDate,
      'cardType': cardType,
      'isDefault': isDefault,
    };
  }
}
