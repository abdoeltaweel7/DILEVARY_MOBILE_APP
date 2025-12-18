import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/main_layout.dart';
import '../../../services/menu_data_service.dart';
import '../../../models/menu_item.dart';
import '../auth/providers/auth_provider.dart';
import '../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<MenuItem> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
    } else {
      setState(() {
        _isSearching = true;
        _searchResults = MenuDataService.searchItems(query);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = MenuDataService.getCategories();
    final popularItems = MenuDataService.getPopularItems();
    final newItems = MenuDataService.getNewItems();

    final cartProvider = context.watch<CartProvider>();
    final authProvider = context.watch<AuthProvider>();

    return MainLayout(
      currentIndex: 0,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            AppConfig.restaurantName,
            style: TextStyle(
              fontSize: AppConfig.fontSizeLarge,
              fontWeight: AppConfig.fontBold,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Restaurant Banner - Enhanced
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppConfig.primaryColor,
                      AppConfig.primaryColor.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    // Decorative circles
                    Positioned(
                      top: -50,
                      right: -50,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -30,
                      left: -30,
                      child: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(AppConfig.spaceRegular),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            '🍔 Delicious Food,',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: AppConfig.fontBold,
                              color: Colors.white,
                            ),
                          ),
                          const Text(
                            'Delivered Fast!',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: AppConfig.fontBold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Order your favorite meals now',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Info cards row
                          Row(
                            children: [
                              _buildInfoChip(Icons.star, '4.8'),
                              const SizedBox(width: 12),
                              _buildInfoChip(
                                Icons.delivery_dining,
                                '${AppConfig.currency}${AppConfig.deliveryFee.toStringAsFixed(2)}',
                              ),
                              const SizedBox(width: 12),
                              _buildInfoChip(Icons.access_time, '25-35 min'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppConfig.spaceRegular),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConfig.spaceRegular),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _handleSearch,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Search for dishes...',
                      hintStyle:
                          TextStyle(fontSize: 14, color: Colors.grey[500]),
                      prefixIcon:
                          Icon(Icons.search, color: Colors.grey[600], size: 22),
                      suffixIcon: _isSearching
                          ? IconButton(
                              icon: const Icon(Icons.clear, size: 20),
                              onPressed: () {
                                _searchController.clear();
                                _handleSearch('');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppConfig.spaceRegular),

              // Sort and Filter Row
              if (!_isSearching) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceRegular),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeLarge,
                          fontWeight: AppConfig.fontBold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.menu);
                        },
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                ),
              ],

              // Categories - Horizontal Scroll
              if (!_isSearching) ...[
                const SizedBox(height: AppConfig.spaceSmall),
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppConfig.spaceRegular),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.menu,
                            arguments: category.id,
                          );
                        },
                        child: Container(
                          width: 75,
                          margin: const EdgeInsets.only(right: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 65,
                                height: 65,
                                decoration: BoxDecoration(
                                  color:
                                      AppConfig.primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                      AppConfig.radiusMedium),
                                ),
                                child: Center(
                                  child: Text(
                                    category.icon,
                                    style: const TextStyle(fontSize: 30),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                category.name,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: AppConfig.fontMedium,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppConfig.spaceLarge),
              ],

              // Search Results or Content
              if (_isSearching) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceRegular),
                  child: Text(
                    'Search Results (${_searchResults.length})',
                    style: const TextStyle(
                      fontSize: AppConfig.fontSizeLarge,
                      fontWeight: AppConfig.fontBold,
                    ),
                  ),
                ),
                const SizedBox(height: AppConfig.spaceRegular),
                if (_searchResults.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConfig.spaceLarge),
                      child: Text(
                        'No items found',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: AppConfig.spaceRegular,
                      mainAxisSpacing: AppConfig.spaceRegular,
                    ),
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final item = _searchResults[index];
                      return _buildMenuItem(item, authProvider, cartProvider);
                    },
                  ),
              ] else ...[
                // Popular Items
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceRegular),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Popular Items',
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeLarge,
                          fontWeight: AppConfig.fontBold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.menu);
                        },
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConfig.spaceRegular),
                if (popularItems.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConfig.spaceLarge),
                      child: Column(
                        children: [
                          Icon(Icons.restaurant,
                              size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'No items in this category',
                            style: TextStyle(
                                color: Colors.grey[600], fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppConfig.spaceRegular),
                      itemCount: popularItems.length,
                      itemBuilder: (context, index) {
                        final item = popularItems[index];
                        return SizedBox(
                          width: 200,
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: AppConfig.spaceRegular),
                            child: _buildMenuItem(
                                item, authProvider, cartProvider),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: AppConfig.spaceLarge),

                // New Items
                if (newItems.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppConfig.spaceRegular),
                    child: Text(
                      'New Items',
                      style: TextStyle(
                        fontSize: AppConfig.fontSizeLarge,
                        fontWeight: AppConfig.fontBold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConfig.spaceRegular),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: AppConfig.spaceRegular,
                      mainAxisSpacing: AppConfig.spaceRegular,
                    ),
                    itemCount: newItems.length,
                    itemBuilder: (context, index) {
                      final item = newItems[index];
                      return _buildMenuItem(item, authProvider, cartProvider);
                    },
                  ),
                ],
              ],

              const SizedBox(height: AppConfig.spaceLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      MenuItem item, AuthProvider authProvider, CartProvider cartProvider) {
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
                      child: Icon(
                        authProvider.isFavorite(item.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 18,
                        color: authProvider.isFavorite(item.id)
                            ? Colors.red
                            : Colors.grey[600],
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
                            cartProvider.addItem(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle,
                                      color: Colors.white,
                                      size: 20,
                                    ),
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
                                    Navigator.pushNamed(
                                        context, AppRoutes.cart);
                                  },
                                ),
                              ),
                            );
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
}
