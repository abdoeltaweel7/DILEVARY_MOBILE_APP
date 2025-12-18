import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/price_section.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/quantity_selector.dart';
import '../../../core/widgets/main_layout.dart';
import '../providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

/// Cart Screen - Shows items in cart with pricing
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen>
    with SingleTickerProviderStateMixin {
  final _promoController = TextEditingController();
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _promoController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _showClearDialog(CartProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cart?'),
        content: const Text('Are you sure you want to remove all items?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.clear();
              Navigator.pop(context);
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return MainLayout(
      currentIndex: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Cart'),
          actions: [
            if (cartProvider.itemCount > 0)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _showClearDialog(cartProvider),
                tooltip: 'Clear Cart',
              ),
          ],
        ),
        body: cartProvider.items.isEmpty
            ? const EmptyStateWidget(
                icon: Icons.shopping_cart_outlined,
                title: 'Your cart is empty',
                message: 'Add some delicious items to get started!',
              )
            : Column(
                children: [
                  // Cart Items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppConfig.spaceRegular),
                      itemCount: cartProvider.items.length,
                      itemBuilder: (context, index) {
                        final item = cartProvider.items[index];
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(
                              bottom: AppConfig.spaceRegular),
                          child: Dismissible(
                            key: Key(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(
                                    AppConfig.radiusMedium),
                              ),
                              child:
                                  const Icon(Icons.delete, color: Colors.white),
                            ),
                            onDismissed: (_) {
                              cartProvider.removeItem(item.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('${item.menuItem.name} removed'),
                                  action: SnackBarAction(
                                    label: 'Undo',
                                    onPressed: () {
                                      cartProvider.addItem(item.menuItem);
                                    },
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    AppConfig.radiusMedium),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(
                                    AppConfig.spaceRegular),
                                child: Row(
                                  children: [
                                    // Item Image
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: AppConfig.primaryColor
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(
                                            AppConfig.radiusSmall),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                            AppConfig.radiusSmall),
                                        child: Image.network(
                                          item.menuItem.imageUrl,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              const Icon(
                                            Icons.restaurant,
                                            size: 40,
                                            color: AppConfig.primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                        width: AppConfig.spaceRegular),
                                    // Item Details
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.menuItem.name,
                                            style: const TextStyle(
                                              fontSize:
                                                  AppConfig.fontSizeMedium,
                                              fontWeight:
                                                  AppConfig.fontSemiBold,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(
                                              height: AppConfig.spaceSmall),
                                          Text(
                                            '${AppConfig.currency}${item.menuItem.price.toStringAsFixed(2)}',
                                            style: const TextStyle(
                                              fontSize:
                                                  AppConfig.fontSizeMedium,
                                              fontWeight: AppConfig.fontBold,
                                              color: AppConfig.primaryColor,
                                            ),
                                          ),
                                          const SizedBox(
                                              height: AppConfig.spaceSmall),
                                          // Quantity Selector
                                          QuantitySelector(
                                            quantity: item.quantity,
                                            onIncrement: () => cartProvider
                                                .incrementQuantity(item.id),
                                            onDecrement: () => cartProvider
                                                .decrementQuantity(item.id),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Total Price
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${AppConfig.currency}${item.totalPrice.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                            fontSize: AppConfig.fontSizeLarge,
                                            fontWeight: AppConfig.fontBold,
                                            color: AppConfig.primaryColor,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        IconButton(
                                          icon:
                                              const Icon(Icons.close, size: 20),
                                          onPressed: () =>
                                              cartProvider.removeItem(item.id),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Price Summary
                  Container(
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        PriceSection(
                          subtotal: cartProvider.subtotal,
                          deliveryFee: cartProvider.deliveryFee,
                          tax: cartProvider.tax,
                          discount: cartProvider.discount,
                        ),
                        const SizedBox(height: AppConfig.spaceLarge),
                        AppButton(
                          text:
                              'Proceed to Checkout (${AppConfig.currency}${cartProvider.total.toStringAsFixed(2)})',
                          onPressed: cartProvider.meetsMinimumOrder
                              ? () {
                                  Navigator.pushNamed(
                                      context, AppRoutes.checkout);
                                }
                              : null,
                          width: double.infinity,
                        ),
                        if (!cartProvider.meetsMinimumOrder)
                          Padding(
                            padding: const EdgeInsets.only(
                                top: AppConfig.spaceSmall),
                            child: Text(
                              'Minimum order: ${AppConfig.currency}${AppConfig.minimumOrderAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: AppConfig.errorColor,
                                fontSize: AppConfig.fontSizeSmall,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
