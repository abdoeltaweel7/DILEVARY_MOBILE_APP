class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String categoryId;
  final List<String> tags;
  final bool isAvailable;
  final bool isPopular;
  final bool isNew;
  final int preparationTime; // in minutes
  final List<MenuItemCustomization> customizations;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    this.tags = const [],
    this.isAvailable = true,
    this.isPopular = false,
    this.isNew = false,
    this.preparationTime = 15,
    this.customizations = const [],
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      categoryId: json['categoryId'],
      tags: List<String>.from(json['tags'] ?? []),
      isAvailable: json['isAvailable'] ?? true,
      isPopular: json['isPopular'] ?? false,
      isNew: json['isNew'] ?? false,
      preparationTime: json['preparationTime'] ?? 15,
      customizations: (json['customizations'] as List?)
              ?.map((c) => MenuItemCustomization.fromJson(c))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'tags': tags,
      'isAvailable': isAvailable,
      'isPopular': isPopular,
      'isNew': isNew,
      'preparationTime': preparationTime,
      'customizations': customizations.map((c) => c.toJson()).toList(),
    };
  }
}

class MenuItemCustomization {
  final String id;
  final String name;
  final CustomizationType type;
  final List<CustomizationOption> options;
  final bool isRequired;

  MenuItemCustomization({
    required this.id,
    required this.name,
    required this.type,
    required this.options,
    this.isRequired = false,
  });

  factory MenuItemCustomization.fromJson(Map<String, dynamic> json) {
    return MenuItemCustomization(
      id: json['id'],
      name: json['name'],
      type: CustomizationType.values.firstWhere(
        (t) => t.toString() == 'CustomizationType.${json['type']}',
        orElse: () => CustomizationType.single,
      ),
      options: (json['options'] as List)
          .map((o) => CustomizationOption.fromJson(o))
          .toList(),
      isRequired: json['isRequired'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.toString().split('.').last,
      'options': options.map((o) => o.toJson()).toList(),
      'isRequired': isRequired,
    };
  }
}

class CustomizationOption {
  final String id;
  final String name;
  final double additionalPrice;

  CustomizationOption({
    required this.id,
    required this.name,
    this.additionalPrice = 0,
  });

  factory CustomizationOption.fromJson(Map<String, dynamic> json) {
    return CustomizationOption(
      id: json['id'],
      name: json['name'],
      additionalPrice: (json['additionalPrice'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'additionalPrice': additionalPrice,
    };
  }
}

enum CustomizationType {
  single, // Radio buttons - select one
  multiple, // Checkboxes - select multiple
}
