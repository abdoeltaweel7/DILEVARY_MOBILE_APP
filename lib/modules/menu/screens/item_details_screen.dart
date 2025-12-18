import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/quantity_selector.dart';
import '../../../models/menu_item.dart';
import '../../auth/providers/auth_provider.dart';
import '../../cart/providers/cart_provider.dart';

class ItemDetailsScreen extends StatefulWidget {
  final MenuItem menuItem;

  const ItemDetailsScreen({
    super.key,
    required this.menuItem,
  });

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  int _quantity = 1;
  final Map<String, List<String>> _selectedCustomizations = {};
  final TextEditingController _instructionsController = TextEditingController();

  @override
  void dispose() {
    _instructionsController.dispose();
    super.dispose();
  }

  double get _totalPrice {
    double basePrice = widget.menuItem.price;

    // Add customization prices
    for (var customization in widget.menuItem.customizations) {
      for (var option in customization.options) {
        if (_selectedCustomizations[customization.name]
                ?.contains(option.name) ??
            false) {
          basePrice += option.additionalPrice;
        }
      }
    }

    return basePrice * _quantity;
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final cartProvider = context.watch<CartProvider>();
    final isFavorite = authProvider.isFavorite(widget.menuItem.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    widget.menuItem.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppConfig.primaryColor.withOpacity(0.1),
                      child: const Icon(
                        Icons.restaurant,
                        size: 100,
                        color: AppConfig.primaryColor,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () =>
                    authProvider.toggleFavorite(widget.menuItem.id),
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Price
                Padding(
                  padding: const EdgeInsets.all(AppConfig.spaceRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.menuItem.name,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: AppConfig.fontBold,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppConfig.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${AppConfig.currency}${widget.menuItem.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: AppConfig.fontBold,
                                color: AppConfig.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          if (widget.menuItem.isPopular)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                '🔥 Popular',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (widget.menuItem.isNew)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                '✨ New',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          const Spacer(),
                          const Icon(Icons.access_time,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.menuItem.preparationTime} min',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Description
                Padding(
                  padding: const EdgeInsets.all(AppConfig.spaceRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: AppConfig.fontBold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.menuItem.description,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[700],
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Tags
                if (widget.menuItem.tags.isNotEmpty) ...[
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tags',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: widget.menuItem.tags.map((tag) {
                            return Chip(
                              label: Text(tag),
                              backgroundColor:
                                  AppConfig.primaryColor.withOpacity(0.1),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],

                // Customizations
                if (widget.menuItem.customizations.isNotEmpty) ...[
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Customize Your Order',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...widget.menuItem.customizations.map((customization) {
                          return _buildCustomizationSection(customization);
                        }).toList(),
                      ],
                    ),
                  ),
                ],

                // Special Instructions
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(AppConfig.spaceRegular),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Special Instructions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: AppConfig.fontBold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _instructionsController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'e.g., No onions, extra sauce...',
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(AppConfig.radiusMedium),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100), // Space for bottom bar
              ],
            ),
          ),
        ],
      ),

      // Bottom Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppConfig.spaceRegular),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Quantity Selector
              QuantitySelector(
                quantity: _quantity,
                onIncrement: () {
                  setState(() {
                    _quantity++;
                  });
                },
                onDecrement: () {
                  if (_quantity > 1) {
                    setState(() {
                      _quantity--;
                    });
                  }
                },
              ),
              const SizedBox(width: 16),
              // Add to Cart Button
              Expanded(
                child: AppButton(
                  text:
                      'Add to Cart - ${AppConfig.currency}${_totalPrice.toStringAsFixed(2)}',
                  onPressed: () {
                    cartProvider.addItem(
                      widget.menuItem,
                      customizations: _selectedCustomizations,
                      specialInstructions:
                          _instructionsController.text.isNotEmpty
                              ? _instructionsController.text
                              : null,
                    );

                    // Update quantity in cart
                    final addedItem = cartProvider.items.last;
                    cartProvider.updateQuantity(addedItem.id, _quantity);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.check_circle,
                                color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child:
                                  Text('${widget.menuItem.name} added to cart'),
                            ),
                          ],
                        ),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        margin: const EdgeInsets.all(16),
                        duration: const Duration(seconds: 2),
                        action: SnackBarAction(
                          label: 'VIEW',
                          textColor: Colors.white,
                          onPressed: () {
                            Navigator.pushNamed(context, '/cart');
                          },
                        ),
                      ),
                    );

                    Navigator.pop(context);
                  },
                  width: double.infinity,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomizationSection(MenuItemCustomization customization) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          customization.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: AppConfig.fontSemiBold,
          ),
        ),
        if (customization.isRequired)
          const Text(
            'Required',
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        const SizedBox(height: 8),
        ...customization.options.map((option) {
          final isSelected = _selectedCustomizations[customization.name]
                  ?.contains(option.name) ??
              false;

          // Use radio buttons for single selection (like sizes)
          if (customization.type == CustomizationType.single) {
            return RadioListTile<String>(
              title: Text(option.name),
              subtitle: option.additionalPrice > 0
                  ? Text(
                      '+${AppConfig.currency}${option.additionalPrice.toStringAsFixed(2)}')
                  : null,
              value: option.name,
              groupValue:
                  _selectedCustomizations[customization.name]?.firstOrNull,
              onChanged: (String? value) {
                setState(() {
                  if (value != null) {
                    _selectedCustomizations[customization.name] = [value];
                  }
                });
              },
              activeColor: AppConfig.primaryColor,
            );
          } else {
            // Use checkboxes for multiple selection
            return CheckboxListTile(
              title: Text(option.name),
              subtitle: option.additionalPrice > 0
                  ? Text(
                      '+${AppConfig.currency}${option.additionalPrice.toStringAsFixed(2)}')
                  : null,
              value: isSelected,
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _selectedCustomizations[customization.name] = [
                      ...(_selectedCustomizations[customization.name] ?? []),
                      option.name
                    ];
                  } else {
                    _selectedCustomizations[customization.name]
                        ?.remove(option.name);
                  }
                });
              },
              activeColor: AppConfig.primaryColor,
            );
          }
        }).toList(),
        const SizedBox(height: 16),
      ],
    );
  }
}
