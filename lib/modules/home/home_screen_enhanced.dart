import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/menu_item_card.dart';
import '../../../services/menu_data_service.dart';
import '../../../models/menu_item.dart';
import '../auth/providers/auth_provider.dart';
import '../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

enum SortOption {
  none,
  priceLowToHigh,
  priceHighToLow,
  nameAZ,
  nameZA,
  popular
}

class HomeScreenEnhanced extends StatefulWidget {
  const HomeScreenEnhanced({super.key});

  @override
  State<HomeScreenEnhanced> createState() => _HomeScreenEnhancedState();
}

class _HomeScreenEnhancedState extends State<HomeScreenEnhanced>
    with SingleTickerProviderStateMixin {
  String? _selectedCategoryId;
  final TextEditingController _searchController = TextEditingController();
  List<MenuItem> _searchResults = [];
  bool _isSearching = false;
  SortOption _sortOption = SortOption.none;
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _animController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animController.dispose();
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

  List<MenuItem> _getSortedItems(List<MenuItem> items) {
    final sorted = List<MenuItem>.from(items);

    switch (_sortOption) {
      case SortOption.priceLowToHigh:
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighToLow:
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.nameAZ:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.nameZA:
        sorted.sort((a, b) => b.name.compareTo(a.name));
        break;
      case SortOption.popular:
        sorted.sort((a, b) {
          if (a.isPopular && !b.isPopular) return -1;
          if (!a.isPopular && b.isPopular) return 1;
          return 0;
        });
        break;
      case SortOption.none:
        break;
    }

    return sorted;
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppConfig.spaceLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sort By',
              style: TextStyle(
                fontSize: AppConfig.fontSizeLarge,
                fontWeight: AppConfig.fontBold,
              ),
            ),
            const SizedBox(height: AppConfig.spaceRegular),
            _buildSortOption('Default', SortOption.none, Icons.sort),
            _buildSortOption('Price: Low to High', SortOption.priceLowToHigh,
                Icons.arrow_upward),
            _buildSortOption('Price: High to Low', SortOption.priceHighToLow,
                Icons.arrow_downward),
            _buildSortOption(
                'Name: A-Z', SortOption.nameAZ, Icons.sort_by_alpha),
            _buildSortOption(
                'Name: Z-A', SortOption.nameZA, Icons.sort_by_alpha),
            _buildSortOption('Popular First', SortOption.popular, Icons.star),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String title, SortOption option, IconData icon) {
    final isSelected = _sortOption == option;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppConfig.primaryColor : Colors.grey,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? AppConfig.fontBold : AppConfig.fontRegular,
          color: isSelected ? AppConfig.primaryColor : Colors.black,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppConfig.primaryColor)
          : null,
      onTap: () {
        setState(() {
          _sortOption = option;
        });
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = MenuDataService.getCategories();
    final popularItems = _getSortedItems(MenuDataService.getPopularItems());
    final newItems = _getSortedItems(MenuDataService.getNewItems());
    final cartProvider = context.watch<CartProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppConfig.restaurantName,
              style: TextStyle(
                fontSize: AppConfig.fontSizeLarge,
                fontWeight: AppConfig.fontBold,
              ),
            ),
            Text(
              AppConfig.restaurantTagline,
              style: TextStyle(
                fontSize: AppConfig.fontSizeSmall,
                fontWeight: AppConfig.fontRegular,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          // Sort Button
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showSortOptions,
            tooltip: 'Sort',
          ),
          // Cart Badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.cart);
                },
              ),
              if (cartProvider.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppConfig.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cartProvider.itemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: AppConfig.fontBold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Restaurant Banner with Animation
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppConfig.primaryColor.withOpacity(0.8),
                        AppConfig.secondaryColor.withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: AppConfig.spaceRegular,
                        left: AppConfig.spaceRegular,
                        right: AppConfig.spaceRegular,
                        child: Container(
                          padding: const EdgeInsets.all(AppConfig.spaceRegular),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(AppConfig.radiusMedium),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                AppConfig.rating.toString(),
                                style: const TextStyle(
                                    fontWeight: AppConfig.fontBold),
                              ),
                              const SizedBox(width: AppConfig.spaceLarge),
                              const Icon(Icons.delivery_dining,
                                  color: AppConfig.primaryColor, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                '${AppConfig.currency}${AppConfig.deliveryFee.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: AppConfig.fontSemiBold),
                              ),
                              const SizedBox(width: AppConfig.spaceLarge),
                              const Icon(Icons.access_time,
                                  color: Colors.grey, size: 20),
                              const SizedBox(width: 4),
                              Text(
                                AppConfig.deliveryTime,
                                style: const TextStyle(
                                    fontWeight: AppConfig.fontRegular),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppConfig.spaceRegular),

                // Search Bar with Animation
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceRegular),
                  child: Hero(
                    tag: 'search_bar',
                    child: Material(
                      child: TextField(
                        controller: _searchController,
                        onChanged: _handleSearch,
                        decoration: InputDecoration(
                          hintText: 'Search for dishes...',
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
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(AppConfig.radiusMedium),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppConfig.spaceLarge),

                // Categories with Animation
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
                        if (_sortOption != SortOption.none)
                          Chip(
                            label: const Text('Sorted'),
                            avatar: const Icon(Icons.check, size: 16),
                            backgroundColor:
                                AppConfig.primaryColor.withOpacity(0.1),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConfig.spaceRegular),
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppConfig.spaceRegular),
                      itemCount: categories.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.only(
                                right: AppConfig.spaceSmall),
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
                          padding: const EdgeInsets.only(
                              right: AppConfig.spaceSmall),
                          child: AnimatedScale(
                            scale:
                                _selectedCategoryId == category.id ? 1.05 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: CategoryChip(
                              label: category.name,
                              icon: category.icon,
                              isSelected: _selectedCategoryId == category.id,
                              onTap: () {
                                setState(() {
                                  _selectedCategoryId = category.id;
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],

                const SizedBox(height: AppConfig.spaceLarge),

                // Content Based on State
                if (_isSearching)
                  _buildSearchResults()
                else if (_selectedCategoryId != null)
                  _buildCategoryItems()
                else ...[
                  _buildPopularItems(popularItems, cartProvider, authProvider),
                  const SizedBox(height: AppConfig.spaceLarge),
                  _buildNewItems(newItems, cartProvider, authProvider),
                ],

                const SizedBox(height: AppConfig.spaceLarge * 2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(AppConfig.spaceLarge * 2),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.grey),
              SizedBox(height: AppConfig.spaceRegular),
              Text(
                'No items found',
                style: TextStyle(
                  fontSize: AppConfig.fontSizeMedium,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppConfig.spaceRegular,
          mainAxisSpacing: AppConfig.spaceRegular,
          childAspectRatio: 0.75,
        ),
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final item = _searchResults[index];
          return _buildAnimatedMenuItem(item, index);
        },
      ),
    );
  }

  Widget _buildCategoryItems() {
    final items = _getSortedItems(
      MenuDataService.getItemsByCategory(_selectedCategoryId!),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Items in this category',
            style: const TextStyle(
              fontSize: AppConfig.fontSizeLarge,
              fontWeight: AppConfig.fontBold,
            ),
          ),
          const SizedBox(height: AppConfig.spaceRegular),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppConfig.spaceRegular,
              mainAxisSpacing: AppConfig.spaceRegular,
              childAspectRatio: 0.75,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _buildAnimatedMenuItem(item, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPopularItems(List<MenuItem> items, CartProvider cartProvider,
      AuthProvider authProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
          child: Row(
            children: [
              const Icon(Icons.local_fire_department, color: Colors.orange),
              const SizedBox(width: AppConfig.spaceSmall),
              const Text(
                'Popular Items',
                style: TextStyle(
                  fontSize: AppConfig.fontSizeLarge,
                  fontWeight: AppConfig.fontBold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConfig.spaceRegular),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding:
                const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.only(right: AppConfig.spaceRegular),
                child: SizedBox(
                  width: 200,
                  child: _buildAnimatedMenuItem(item, index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNewItems(List<MenuItem> items, CartProvider cartProvider,
      AuthProvider authProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
          child: Row(
            children: [
              const Icon(Icons.fiber_new, color: AppConfig.accentColor),
              const SizedBox(width: AppConfig.spaceSmall),
              const Text(
                'New Items',
                style: TextStyle(
                  fontSize: AppConfig.fontSizeLarge,
                  fontWeight: AppConfig.fontBold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConfig.spaceRegular),
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppConfig.spaceRegular,
              mainAxisSpacing: AppConfig.spaceRegular,
              childAspectRatio: 0.75,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _buildAnimatedMenuItem(item, index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedMenuItem(MenuItem item, int index) {
    final cartProvider = context.watch<CartProvider>();
    final authProvider = context.watch<AuthProvider>();

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: MenuItemCard(
              menuItem: item,
              isFavorite: authProvider.isFavorite(item.id),
              onFavoriteTap: () => authProvider.toggleFavorite(item.id),
              onAddToCart: () {
                cartProvider.addItem(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${item.name} added to cart'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                    action: SnackBarAction(
                      label: 'View Cart',
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.cart);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
