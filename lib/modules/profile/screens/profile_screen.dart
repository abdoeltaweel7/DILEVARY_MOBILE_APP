import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/main_layout.dart';
import '../../auth/providers/auth_provider.dart';
import '../../profile/providers/theme_provider.dart';
import '../../profile/providers/language_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';

/// Profile Screen - Enhanced with animations and statistics
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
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
    _animController.dispose();
    super.dispose();
  }

  void _showLogoutDialog(AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await authProvider.signOut();
              if (context.mounted) {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              }
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final languageProvider = context.watch<LanguageProvider>();
    final cartProvider = context.watch<CartProvider>();
    final user = authProvider.user;

    return MainLayout(
      currentIndex: 4,
      child: Scaffold(
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: CustomScrollView(
              slivers: [
                // Enhanced App Bar with Gradient
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppConfig.primaryColor,
                            AppConfig.secondaryColor,
                          ],
                        ),
                      ),
                      child: SafeArea(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Hero(
                              tag: 'profile_avatar',
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 3),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 50,
                                  backgroundColor: Colors.white,
                                  child: const Icon(
                                    Icons.person,
                                    size: 50,
                                    color: AppConfig.primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              user?.name ?? 'Guest User',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            if (user != null)
                              Text(
                                user.email,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Content
                SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 20),

                    // Statistics Cards
                    if (user != null) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                icon: Icons.shopping_bag,
                                title: 'Orders',
                                value: '0',
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                icon: Icons.favorite,
                                title: 'Favorites',
                                value: user.favoriteMenuItems.length.toString(),
                                color: Colors.red,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                icon: Icons.shopping_cart,
                                title: 'In Cart',
                                value: cartProvider.itemCount.toString(),
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Settings Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Preferences',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  child: SwitchListTile(
                                    title: const Text('Dark Mode'),
                                    subtitle: const Text('Switch app theme'),
                                    value: themeProvider.isDarkMode,
                                    onChanged: (value) {
                                      themeProvider.toggleTheme();
                                    },
                                    secondary: AnimatedSwitcher(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      child: Icon(
                                        themeProvider.isDarkMode
                                            ? Icons.dark_mode
                                            : Icons.light_mode,
                                        key: ValueKey(themeProvider.isDarkMode),
                                      ),
                                    ),
                                    activeColor: AppConfig.primaryColor,
                                  ),
                                ),
                                const Divider(height: 1),
                                SwitchListTile(
                                  title: const Text('Arabic Language'),
                                  subtitle: const Text('التبديل إلى العربية'),
                                  value: languageProvider.isArabic,
                                  onChanged: (value) {
                                    languageProvider.toggleLanguage();
                                  },
                                  secondary: const Icon(Icons.language),
                                  activeColor: AppConfig.primaryColor,
                                ),
                                const Divider(height: 1),
                                SwitchListTile(
                                  title: const Text('Notifications'),
                                  subtitle: const Text('Receive order updates'),
                                  value: true,
                                  onChanged: (value) {
                                    // TODO: Implement notifications toggle
                                  },
                                  secondary: const Icon(Icons.notifications),
                                  activeColor: AppConfig.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Menu Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quick Access',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                _buildMenuTile(
                                  icon: Icons.history,
                                  title: 'Order History',
                                  subtitle: 'View past orders',
                                  onTap: () => Navigator.pushNamed(
                                      context, AppRoutes.orders),
                                ),
                                const Divider(height: 1),
                                _buildMenuTile(
                                  icon: Icons.location_on,
                                  title: 'Saved Addresses',
                                  subtitle: 'Manage delivery locations',
                                  onTap: () => Navigator.pushNamed(
                                      context, AppRoutes.addresses),
                                ),
                                const Divider(height: 1),
                                _buildMenuTile(
                                  icon: Icons.favorite,
                                  title: 'Favorites',
                                  subtitle:
                                      '${user?.favoriteMenuItems.length ?? 0} items',
                                  onTap: () => Navigator.pushNamed(
                                      context, AppRoutes.favorites),
                                ),
                                const Divider(height: 1),
                                _buildMenuTile(
                                  icon: Icons.payment,
                                  title: 'Payment Methods',
                                  subtitle: 'Manage cards',
                                  onTap: () => Navigator.pushNamed(
                                      context, AppRoutes.paymentMethods),
                                ),
                                const Divider(height: 1),
                                _buildMenuTile(
                                  icon: Icons.help_outline,
                                  title: 'Help & Support',
                                  subtitle: 'Get assistance',
                                  onTap: () {
                                    // TODO: Navigate to help
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // About Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            _buildMenuTile(
                              icon: Icons.info_outline,
                              title: 'About',
                              subtitle: AppConfig.restaurantName,
                              onTap: () {
                                // TODO: Show about dialog
                              },
                            ),
                            const Divider(height: 1),
                            _buildMenuTile(
                              icon: Icons.description,
                              title: 'Terms & Conditions',
                              subtitle: 'Read our terms',
                              onTap: () {
                                // TODO: Show terms
                              },
                            ),
                            const Divider(height: 1),
                            _buildMenuTile(
                              icon: Icons.privacy_tip,
                              title: 'Privacy Policy',
                              subtitle: 'Your data is safe',
                              onTap: () {
                                // TODO: Show privacy policy
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Logout Button
                    if (user != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: AppButton(
                          text: 'Logout',
                          onPressed: () => _showLogoutDialog(authProvider),
                          backgroundColor: AppConfig.errorColor,
                          icon: Icons.logout,
                          width: double.infinity,
                        ),
                      ),

                    const SizedBox(height: 24),

                    // App Version
                    Center(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppConfig.primaryColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.restaurant_menu,
                              color: AppConfig.primaryColor,
                              size: 32,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppConfig.restaurantName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Version ${AppConfig.appVersion}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, animValue, child) {
        return Transform.scale(
          scale: animValue,
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConfig.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConfig.primaryColor),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
