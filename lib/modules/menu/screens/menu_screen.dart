import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/menu_item_card.dart';
import '../../../core/widgets/main_layout.dart';
import '../../../services/menu_data_service.dart';
import '../../../models/menu_item.dart';
import '../../auth/providers/auth_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

class MenuScreen extends StatefulWidget {
  final String? initialCategoryId;

  const MenuScreen({super.key, this.initialCategoryId});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String? _selectedCategoryId;
  String _sortBy = 'popularity';
  final TextEditingController _searchController = TextEditingController();
  List<MenuItem> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId;
  }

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
        _searchResults = _sortItems(MenuDataService.searchItems(query));
      });
    }
  }

  List<MenuItem> _sortItems(List<MenuItem> items) {
    final sortedItems = List<MenuItem>.from(items);

    switch (_sortBy) {
      case 'name':
        sortedItems.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'price_low':
        sortedItems.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_high':
        sortedItems.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'popularity':
      default:
        sortedItems.sort((a, b) {
          if (a.isPopular && !b.isPopular) return -1;
          if (!a.isPopular && b.isPopular) return 1;
          return 0;
        });
        break;
    }

    return sortedItems;
  }

  List<MenuItem> _filterByCategory(List<MenuItem> items) {
    if (_selectedCategoryId == null) return items;
    return items
        .where((item) => item.categoryId == _selectedCategoryId)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final categories = MenuDataService.getCategories();
    final allItems = MenuDataService.getMenuItems();
    final filteredItems = _filterByCategory(_sortItems(allItems));
    final cartProvider = context.watch<CartProvider>();
    final authProvider = context.watch<AuthProvider>();

    return MainLayout(
      currentIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menu'),
          elevation: 0,
        ),
        body: Column(
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              color: Colors.white,
              child: TextField(
                controller: _searchController,
                onChanged: _handleSearch,
                decoration: InputDecoration(
                  hintText: 'Search menu items...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _isSearching
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _handleSearch('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Sort and Filter Row
            if (!_isSearching)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConfig.spaceRegular,
                  vertical: 12,
                ),
                color: Colors.white,
                child: Row(
                  children: [
                    // Sort Dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppConfig.primaryColor),
                        borderRadius:
                            BorderRadius.circular(AppConfig.radiusSmall),
                      ),
                      child: DropdownButton<String>(
                        value: _sortBy,
                        underline: const SizedBox(),
                        icon: const Icon(Icons.arrow_drop_down,
                            color: AppConfig.primaryColor),
                        style: const TextStyle(
                          color: AppConfig.primaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        items: const [
                          DropdownMenuItem(
                              value: 'popularity', child: Text('Popular')),
                          DropdownMenuItem(value: 'name', child: Text('Name')),
                          DropdownMenuItem(
                              value: 'price_low',
                              child: Text('Price: Low to High')),
                          DropdownMenuItem(
                              value: 'price_high',
                              child: Text('Price: High to Low')),
                        ],
                        onChanged: (String? value) {
                          if (value != null) {
                            setState(() {
                              _sortBy = value;
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Filter by Category Text
                    Text(
                      '${filteredItems.length} items',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            // Categories
            if (!_isSearching)
              Container(
                height: 50,
                color: Colors.white,
                padding: const EdgeInsets.only(bottom: 8),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceRegular),
                  itemCount: categories.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding:
                            const EdgeInsets.only(right: AppConfig.spaceSmall),
                        child: CategoryChip(
                          label: 'All',
                          isSelected: _selectedCategoryId == null,
                          onTap: () {
                            setState(() {
                              _selectedCategoryId = null;
                            });
                          },
                        ),
                      );
                    }
                    final category = categories[index - 1];
                    return Padding(
                      padding:
                          const EdgeInsets.only(right: AppConfig.spaceSmall),
                      child: CategoryChip(
                        label: category.name,
                        isSelected: _selectedCategoryId == category.id,
                        onTap: () {
                          setState(() {
                            _selectedCategoryId =
                                _selectedCategoryId == category.id
                                    ? null
                                    : category.id;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

            const Divider(height: 1),

            // Menu Items Grid
            Expanded(
              child: _isSearching
                  ? _buildSearchResults(authProvider, cartProvider)
                  : _buildMenuGrid(filteredItems, authProvider, cartProvider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(
      AuthProvider authProvider, CartProvider cartProvider) {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No items found',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        childAspectRatio: 3.0,
        mainAxisSpacing: AppConfig.spaceRegular,
      ),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final item = _searchResults[index];
        return _buildMenuItem(item, authProvider, cartProvider);
      },
    );
  }

  Widget _buildMenuGrid(List<MenuItem> items, AuthProvider authProvider,
      CartProvider cartProvider) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No items in this category',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        childAspectRatio: 3.0,
        mainAxisSpacing: AppConfig.spaceRegular,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildMenuItem(item, authProvider, cartProvider);
      },
    );
  }

  Widget _buildMenuItem(
      MenuItem item, AuthProvider authProvider, CartProvider cartProvider) {
    return MenuItemCard(
      imageUrl: item.imageUrl,
      name: item.name,
      description: item.description,
      price: item.price,
      badge: item.isNew ? 'NEW' : (item.isPopular ? 'POPULAR' : null),
      isFavorite: authProvider.isFavorite(item.id),
      onFavoritePressed: () {
        authProvider.toggleFavorite(item.id);
      },
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.itemDetails,
          arguments: item,
        );
      },
      onAddPressed: () {
        cartProvider.addItem(item);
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
      },
    );
  }
}
