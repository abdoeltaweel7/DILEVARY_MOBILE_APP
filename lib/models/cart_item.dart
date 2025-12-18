import 'menu_item.dart';

class CartItem {
  final String id;
  final MenuItem menuItem;
  int quantity;
  final Map<String, List<String>> selectedCustomizations;
  final String? specialInstructions;

  CartItem({
    required this.id,
    required this.menuItem,
    this.quantity = 1,
    this.selectedCustomizations = const {},
    this.specialInstructions,
  });

  double get totalPrice {
    double customizationPrice = 0;

    for (var customizationName in selectedCustomizations.keys) {
      final customization = menuItem.customizations.firstWhere(
        (c) => c.name == customizationName,
        orElse: () => menuItem.customizations.first,
      );

      for (var optionName in selectedCustomizations[customizationName]!) {
        final option = customization.options.firstWhere(
          (o) => o.name == optionName,
          orElse: () => customization.options.first,
        );
        customizationPrice += option.additionalPrice;
      }
    }

    return (menuItem.price + customizationPrice) * quantity;
  }

  CartItem copyWith({
    String? id,
    MenuItem? menuItem,
    int? quantity,
    Map<String, List<String>>? selectedCustomizations,
    String? specialInstructions,
  }) {
    return CartItem(
      id: id ?? this.id,
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? this.quantity,
      selectedCustomizations:
          selectedCustomizations ?? this.selectedCustomizations,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'menuItem': menuItem.toJson(),
      'quantity': quantity,
      'selectedCustomizations': selectedCustomizations,
      'specialInstructions': specialInstructions,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      menuItem: MenuItem.fromJson(json['menuItem']),
      quantity: json['quantity'],
      selectedCustomizations: Map<String, List<String>>.from(
        json['selectedCustomizations'] ?? {},
      ),
      specialInstructions: json['specialInstructions'],
    );
  }
}
