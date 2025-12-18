import 'package:flutter/foundation.dart';
import '../../../models/cart_item.dart';
import '../../../models/menu_item.dart';
import '../../../core/app_config.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  String? _promoCode;
  double _discount = 0;

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  String? get promoCode => _promoCode;
  double get discount => _discount;

  double get subtotal {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  double get deliveryFee {
    if (subtotal >= AppConfig.minimumOrderAmount) {
      return AppConfig.deliveryFee;
    }
    return 0;
  }

  double get tax {
    return subtotal * AppConfig.taxRate;
  }

  double get total {
    return subtotal + deliveryFee + tax - _discount;
  }

  bool get meetsMinimumOrder {
    return subtotal >= AppConfig.minimumOrderAmount;
  }

  void addItem(
    MenuItem menuItem, {
    Map<String, List<String>>? customizations,
    String? specialInstructions,
  }) {
    final itemId = DateTime.now().millisecondsSinceEpoch.toString();

    _items.add(CartItem(
      id: itemId,
      menuItem: menuItem,
      quantity: 1,
      selectedCustomizations: customizations ?? {},
      specialInstructions: specialInstructions,
    ));

    notifyListeners();
  }

  void removeItem(String cartItemId) {
    _items.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
  }

  void updateQuantity(String cartItemId, int quantity) {
    if (quantity <= 0) {
      removeItem(cartItemId);
      return;
    }

    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }

  void incrementQuantity(String cartItemId) {
    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String cartItemId) {
    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        removeItem(cartItemId);
      }
      notifyListeners();
    }
  }

  void applyPromoCode(String code) {
    // Dummy promo code logic - Replace with real API
    if (code.toUpperCase() == 'SAVE10') {
      _promoCode = code;
      _discount = subtotal * 0.1; // 10% discount
      notifyListeners();
    } else if (code.toUpperCase() == 'FREESHIP') {
      _promoCode = code;
      _discount = deliveryFee;
      notifyListeners();
    }
  }

  void removePromoCode() {
    _promoCode = null;
    _discount = 0;
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _promoCode = null;
    _discount = 0;
    notifyListeners();
  }

  bool isItemInCart(String menuItemId) {
    return _items.any((item) => item.menuItem.id == menuItemId);
  }
}
