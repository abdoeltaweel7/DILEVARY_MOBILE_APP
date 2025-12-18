import 'package:flutter/material.dart';
import '../modules/splash/splash_screen.dart';
import '../modules/onboarding/onboarding_screen.dart';
import '../modules/auth/screens/login_screen.dart';
import '../modules/auth/screens/signup_screen.dart';
import '../modules/home/home_screen.dart';
import '../modules/cart/screens/cart_screen.dart';
import '../modules/profile/screens/profile_screen.dart';
import '../modules/menu/screens/item_details_screen.dart';
import '../modules/checkout/screens/checkout_screen.dart';
import '../modules/orders/screens/orders_screen.dart';
import '../modules/orders/screens/order_details_screen.dart';
import '../modules/favorites/screens/favorites_screen.dart';
import '../modules/settings/screens/settings_screen.dart';
import '../modules/addresses/screens/addresses_screen.dart';
import '../modules/payment/screens/payment_methods_screen.dart';
import '../modules/menu/screens/menu_screen.dart';
import '../models/menu_item.dart';
import '../models/order.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String menu = '/menu';
  static const String itemDetails = '/item-details';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderTracking = '/order-tracking';
  static const String profile = '/profile';
  static const String orders = '/orders';
  static const String orderDetails = '/order-details';
  static const String addresses = '/addresses';
  static const String paymentMethods = '/payment-methods';
  static const String settings = '/settings';
  static const String favorites = '/favorites';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case menu:
        final categoryId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => MenuScreen(initialCategoryId: categoryId),
        );
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      case itemDetails:
        final menuItem = settings.arguments as MenuItem?;
        if (menuItem != null) {
          return MaterialPageRoute(
            builder: (_) => ItemDetailsScreen(menuItem: menuItem),
          );
        }
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Menu item not found')),
          ),
        );
      case orders:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      case orderDetails:
        final order = settings.arguments as Order?;
        if (order != null) {
          return MaterialPageRoute(
            builder: (_) => OrderDetailsScreen(order: order),
          );
        }
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Order not found')),
          ),
        );
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case addresses:
        return MaterialPageRoute(builder: (_) => const AddressesScreen());
      case paymentMethods:
        return MaterialPageRoute(builder: (_) => const PaymentMethodsScreen());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      // Placeholder routes
      case orderTracking:
      case forgotPassword:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Coming Soon')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.construction,
                      size: 64, color: Colors.orange),
                  const SizedBox(height: 16),
                  Text(
                    'This page is under construction',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Route: ${settings.name}',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Page Not Found')),
            body: const Center(
              child: Text('Route not implemented yet'),
            ),
          ),
        );
    }
  }
}
