import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/main_layout.dart';
import '../../../services/menu_data_service.dart';
import '../../../models/menu_item.dart';
import '../../auth/providers/auth_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final cartProvider = context.watch<CartProvider>();
    final favoriteIds = authProvider.user?.favoriteMenuItems ?? [];

    // Get all menu items and filter by favorites
    final allItems = MenuDataService.getMenuItems();
    final favoriteItems =
        allItems.where((item) => favoriteIds.contains(item.id)).toList();

    return MainLayout(
      currentIndex: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favorites'),
          elevation: 0,
          backgroundColor: AppConfig.primaryColor,
          foregroundColor: Colors.white,
        ),
        body: favoriteItems.isEmpty
            ? _buildEmptyState(context)
            : Column(
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${favoriteItems.length} ${favoriteItems.length == 1 ? 'Item' : 'Items'}',
                          style: const TextStyle(
                            fontSize: AppConfig.fontSizeMedium,
                            fontWeight: AppConfig.fontSemiBold,
                          ),
                        ),
                        Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 20,
                        ),
                      ],
                    ),
                  ),

                  // Favorites Grid
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(AppConfig.spaceRegular),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.70,
                        crossAxisSpacing: AppConfig.spaceRegular,
                        mainAxisSpacing: AppConfig.spaceRegular,
                      ),
                      itemCount: favoriteItems.length,
                      itemBuilder: (context, index) {
                        final item = favoriteItems[index];
                        return _buildFavoriteCard(
                            context, item, authProvider, cartProvider);
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildFavoriteCard(BuildContext context, MenuItem item,
      AuthProvider authProvider, CartProvider cartProvider) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.itemDetails,
          arguments: item,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Container
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppConfig.radiusMedium),
                    topRight: Radius.circular(AppConfig.radiusMedium),
                  ),
                  child: Container(
                    height: 140,
                    width: double.infinity,
                    color: Colors.grey[100],
                    child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppConfig.primaryColor.withOpacity(0.1),
                        child: const Icon(
                          Icons.restaurant,
                          size: 50,
                          color: AppConfig.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
                // Badge
                if (item.isNew || item.isPopular)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color:
                            item.isNew ? Colors.green : AppConfig.primaryColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: (item.isNew
                                    ? Colors.green
                                    : AppConfig.primaryColor)
                                .withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        item.isNew ? 'NEW' : 'POPULAR',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: AppConfig.fontBold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                // Favorite Button
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      authProvider.toggleFavorite(item.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Row(
                            children: [
                              Icon(Icons.heart_broken, color: Colors.white),
                              SizedBox(width: 8),
                              Text('Removed from favorites'),
                            ],
                          ),
                          backgroundColor: Colors.red,
                          behavior: SnackBarBehavior.floating,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite,
                        size: 18,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: AppConfig.fontBold,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Description
                    Text(
                      item.description,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    // Price and Add Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Price
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[500],
                              ),
                            ),
                            Text(
                              '${AppConfig.currency}${item.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: AppConfig.fontBold,
                                color: AppConfig.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        // Add to Cart Button
                        GestureDetector(
                          onTap: () {
                            _addToCart(context, item, cartProvider);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppConfig.primaryColor,
                              borderRadius:
                                  BorderRadius.circular(AppConfig.radiusSmall),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      AppConfig.primaryColor.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConfig.spaceLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Heart Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border,
                size: 60,
                color: Colors.red.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: AppConfig.spaceLarge),

            // Title
            Text(
              'No Favorites Yet',
              style: TextStyle(
                fontSize: AppConfig.fontSizeXLarge,
                fontWeight: AppConfig.fontBold,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: AppConfig.spaceSmall),

            // Description
            Text(
              'Start adding your favorite dishes\nto see them here',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppConfig.fontSizeMedium,
                color: Colors.grey[500],
                height: 1.5,
              ),
            ),
            const SizedBox(height: AppConfig.spaceLarge),

            // Action Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.home);
              },
              icon: const Icon(Icons.restaurant_menu),
              label: const Text('Browse Menu'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConfig.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConfig.spaceLarge,
                  vertical: AppConfig.spaceRegular,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart(
      BuildContext context, MenuItem item, CartProvider cartProvider) {
    try {
      // Check if item has required customizations
      final hasRequiredCustomizations =
          item.customizations.any((c) => c.isRequired);

      if (hasRequiredCustomizations) {
        // Navigate to item details for customization
        Navigator.pushNamed(
          context,
          AppRoutes.itemDetails,
          arguments: item,
        );
      } else {
        // Add directly to cart
        cartProvider.addItem(item, customizations: {});

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('${item.name} added to cart'),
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
                Navigator.pushNamed(context, AppRoutes.cart);
              },
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding item to cart: $e'),
          backgroundColor: AppConfig.errorColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
