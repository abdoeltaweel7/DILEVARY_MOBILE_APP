import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../cart/providers/cart_provider.dart';
import '../../../routes/app_routes.dart';
import '../../../models/order.dart';
import '../../orders/screens/track_order_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _deliveryMethod = 'delivery'; // delivery or pickup
  String _paymentMethod = 'cash'; // cash, card, wallet
  String? _selectedAddressId;
  String? _selectedSavedCard;

  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _promoController = TextEditingController();

  // Card payment fields
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  
  // Wallet payment fields
  final TextEditingController _walletPhoneController = TextEditingController();
  final TextEditingController _walletPinController = TextEditingController();
  String _selectedWallet = 'vodafone';

  // Demo saved cards
  final List<Map<String, String>> _savedCards = [
    {
      'id': '1',
      'type': 'Visa',
      'last4': '4532',
      'holder': 'John Doe',
      'expiry': '12/25',
    },
    {
      'id': '2',
      'type': 'Mastercard',
      'last4': '8765',
      'holder': 'John Doe',
      'expiry': '08/26',
    },
  ];

  // Demo saved addresses
  final List<Map<String, String>> _savedAddresses = [
    {
      'id': '1',
      'label': 'Home',
      'address': '123 Main Street, Apt 4B, New York, NY 10001',
      'phone': '+1 (555) 123-4567',
    },
    {
      'id': '2',
      'label': 'Work',
      'address': '456 Business Ave, New York, NY 10002',
      'phone': '+1 (555) 987-6543',
    },
  ];

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _noteController.dispose();
    _promoController.dispose();
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _walletPhoneController.dispose();
    _walletPinController.dispose();
    super.dispose();
  }

  void _selectSavedAddress(String addressId) {
    final address = _savedAddresses.firstWhere((a) => a['id'] == addressId);
    setState(() {
      _selectedAddressId = addressId;
      _addressController.text = address['address']!;
      _phoneController.text = address['phone']!;
    });
  }

  Future<void> _placeOrder(
      BuildContext context, CartProvider cartProvider) async {
    if (_deliveryMethod == 'delivery' &&
        _addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 8),
              Text('Please enter delivery address'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 8),
              Text('Please enter phone number'),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Validate card payment if selected
    if (_paymentMethod == 'card') {
      // Check if using saved card or new card
      if (_selectedSavedCard == null) {
        // Validate new card details
        if (_cardNumberController.text.trim().isEmpty ||
            _cardNumberController.text.replaceAll(' ', '').length < 13) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Please enter valid card number'),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
        if (_cardHolderController.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Please enter card holder name'),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
        if (_expiryController.text.trim().isEmpty ||
            _expiryController.text.length < 4) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Please enter expiry date (MMYY)'),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
        if (_cvvController.text.trim().isEmpty ||
            _cvvController.text.length < 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Please enter CVV'),
                ],
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }
      }

      // Show payment confirmation
      if (mounted) {
        final cardInfo = _selectedSavedCard != null
            ? _savedCards.firstWhere((c) => c['id'] == _selectedSavedCard)
            : {
                'type': _cardNumberController.text.startsWith('4')
                    ? 'Visa'
                    : 'Mastercard',
                'last4': _cardNumberController.text
                    .replaceAll(' ', '')
                    .substring(
                      _cardNumberController.text.replaceAll(' ', '').length - 4,
                    ),
              };

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                      'Payment authorized (${cardInfo['type']} •••• ${cardInfo['last4']})'),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } else if (_paymentMethod == 'wallet') {
      // Validate wallet payment
      if (_walletPhoneController.text.trim().isEmpty ||
          _walletPhoneController.text.length != 11) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 8),
                Text('Please enter valid phone number (11 digits)'),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }
      
      if (_walletPinController.text.trim().isEmpty ||
          _walletPinController.text.length != 4) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 8),
                Text('Please enter 4-digit PIN'),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }
      
      // Show wallet payment confirmation
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                      'Payment authorized ($_selectedWallet •••• ${_walletPhoneController.text.substring(7)})'),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }

    // Show order processing
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                const Text(
                  'Placing your order...',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Please wait',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // Simulate order placement delay
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    Navigator.pop(context); // Close processing dialog

    // Show success dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Order Placed Successfully!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: AppConfig.fontBold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Order #${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Total: ${AppConfig.currency}${cartProvider.total.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _deliveryMethod == 'delivery'
                  ? 'Your order will be delivered in 25-35 minutes'
                  : 'Your order will be ready for pickup in 15-20 minutes',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final orderId = DateTime.now().millisecondsSinceEpoch.toString().substring(7);
                  
                  // Create order object
                  final order = Order(
                    id: orderId,
                    userId: 'user_123', // Demo user ID
                    items: cartProvider.items,
                    subtotal: cartProvider.subtotal,
                    deliveryFee: _deliveryMethod == 'delivery' ? cartProvider.deliveryFee : 0,
                    tax: cartProvider.tax,
                    discount: cartProvider.discount,
                    total: cartProvider.total,
                    status: OrderStatus.preparing,
                    createdAt: DateTime.now(),
                    estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 30)),
                    deliveryAddress: Address(
                      id: '1',
                      label: 'Delivery Address',
                      street: _addressController.text.isNotEmpty 
                          ? _addressController.text 
                          : 'Pickup from restaurant',
                      city: 'City',
                      state: 'State',
                      zipCode: '00000',
                    ),
                    paymentMethod: _paymentMethod == 'cash' 
                        ? PaymentMethod.cash 
                        : _paymentMethod == 'card' 
                            ? PaymentMethod.creditCard 
                            : PaymentMethod.wallet,
                    promoCode: cartProvider.promoCode,
                    specialInstructions: _noteController.text.isNotEmpty ? _noteController.text : null,
                    driverName: _deliveryMethod == 'delivery' ? 'Ahmed Mohamed' : null,
                    driverPhone: _deliveryMethod == 'delivery' ? '+20 123 456 7890' : null,
                  );
                  
                  cartProvider.clear();
                  cartProvider.removePromoCode();
                  Navigator.of(context).pop(); // Close dialog
                  
                  // Navigate to track order screen
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => TrackOrderScreen(order: order),
                    ),
                  );
                },
                icon: const Icon(Icons.location_on),
                label: const Text('Track Order'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: AppConfig.primaryColor,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  cartProvider.clear();
                  cartProvider.removePromoCode();
                  Navigator.of(context).pop(); // Close dialog
                  Navigator.of(context).pop(); // Close checkout
                  Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: AppConfig.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        elevation: 0,
      ),
      body: cartProvider.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 100,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: 'Go Shopping',
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Delivery Method
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Delivery Method',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildDeliveryMethodCard(
                                'delivery',
                                Icons.delivery_dining,
                                'Delivery',
                                '25-35 min',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildDeliveryMethodCard(
                                'pickup',
                                Icons.store,
                                'Pickup',
                                '15-20 min',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Delivery Address
                  if (_deliveryMethod == 'delivery') ...[
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(AppConfig.spaceRegular),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Delivery Address',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: AppConfig.fontBold,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, AppRoutes.addresses);
                                },
                                icon: const Icon(Icons.add, size: 18),
                                label: const Text('Manage'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Saved Addresses
                          if (_savedAddresses.isNotEmpty) ...[
                            const Text(
                              'Saved Addresses',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...(_savedAddresses.map((address) {
                              final isSelected =
                                  _selectedAddressId == address['id'];
                              return GestureDetector(
                                onTap: () =>
                                    _selectSavedAddress(address['id']!),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected
                                          ? AppConfig.primaryColor
                                          : Colors.grey[300]!,
                                      width: isSelected ? 2 : 1,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                        AppConfig.radiusSmall),
                                    color: isSelected
                                        ? AppConfig.primaryColor
                                            .withOpacity(0.05)
                                        : null,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        address['label'] == 'Home'
                                            ? Icons.home
                                            : Icons.work,
                                        color: isSelected
                                            ? AppConfig.primaryColor
                                            : Colors.grey,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              address['label']!,
                                              style: TextStyle(
                                                fontWeight: AppConfig.fontBold,
                                                color: isSelected
                                                    ? AppConfig.primaryColor
                                                    : Colors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              address['address']!,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (isSelected)
                                        const Icon(
                                          Icons.check_circle,
                                          color: AppConfig.primaryColor,
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            })),
                            const SizedBox(height: 12),
                            const Divider(),
                            const SizedBox(height: 12),
                          ],
                          TextField(
                            controller: _addressController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              labelText: _savedAddresses.isEmpty
                                  ? 'Enter your complete address...'
                                  : 'Or enter a new address',
                              prefixIcon: const Icon(Icons.location_on),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppConfig.radiusMedium),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],

                  // Contact Information
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Contact Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: 'Phone number',
                            prefixIcon: const Icon(Icons.phone),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(AppConfig.radiusMedium),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Order Notes
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order Notes (Optional)',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _noteController,
                          maxLines: 2,
                          decoration: InputDecoration(
                            hintText: 'Any special instructions?',
                            prefixIcon: const Icon(Icons.note),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(AppConfig.radiusMedium),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Promo Code
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Promo Code',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _promoController,
                                decoration: InputDecoration(
                                  hintText: 'Enter promo code',
                                  prefixIcon: const Icon(Icons.local_offer),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        AppConfig.radiusMedium),
                                  ),
                                ),
                                textCapitalization:
                                    TextCapitalization.characters,
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () {
                                if (_promoController.text.isNotEmpty) {
                                  cartProvider
                                      .applyPromoCode(_promoController.text);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        cartProvider.promoCode != null
                                            ? 'Promo code applied!'
                                            : 'Invalid promo code',
                                      ),
                                      backgroundColor:
                                          cartProvider.promoCode != null
                                              ? Colors.green
                                              : Colors.red,
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppConfig.primaryColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 16,
                                ),
                              ),
                              child: const Text('Apply'),
                            ),
                          ],
                        ),
                        if (cartProvider.promoCode != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              border: Border.all(color: Colors.green),
                              borderRadius:
                                  BorderRadius.circular(AppConfig.radiusSmall),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle,
                                    color: Colors.green),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Promo code "${cartProvider.promoCode}" applied',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.green),
                                  onPressed: () {
                                    cartProvider.removePromoCode();
                                    _promoController.clear();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Payment Method
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Payment Method',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: AppConfig.fontBold,
                              ),
                            ),
                            if (_paymentMethod == 'card')
                              TextButton.icon(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, AppRoutes.paymentMethods);
                                },
                                icon: const Icon(Icons.credit_card, size: 18),
                                label: const Text('Manage Cards'),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildPaymentMethodTile(
                          'cash',
                          Icons.money,
                          'Cash on Delivery',
                          'Pay when you receive your order',
                        ),
                        _buildPaymentMethodTile(
                          'card',
                          Icons.credit_card,
                          'Credit/Debit Card',
                          'Pay securely with your card',
                        ),
                        _buildPaymentMethodTile(
                          'wallet',
                          Icons.account_balance_wallet,
                          'Digital Wallet',
                          'Pay using your e-wallet',
                        ),

                        // Show card fields when card is selected
                        if (_paymentMethod == 'card') ...[
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 16),

                          // Saved Cards
                          if (_savedCards.isNotEmpty) ...[
                            const Text(
                              'Saved Cards',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...(_savedCards.map((card) {
                              final isSelected =
                                  _selectedSavedCard == card['id'];
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedSavedCard = card['id'];
                                    _cardNumberController.clear();
                                    _cardHolderController.clear();
                                    _expiryController.clear();
                                    _cvvController.clear();
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected
                                          ? AppConfig.primaryColor
                                          : Colors.grey[300]!,
                                      width: isSelected ? 2 : 1,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                        AppConfig.radiusSmall),
                                    color: isSelected
                                        ? AppConfig.primaryColor
                                            .withOpacity(0.05)
                                        : null,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.credit_card,
                                        color: isSelected
                                            ? AppConfig.primaryColor
                                            : Colors.grey,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${card['type']} •••• ${card['last4']}',
                                              style: TextStyle(
                                                fontWeight: AppConfig.fontBold,
                                                color: isSelected
                                                    ? AppConfig.primaryColor
                                                    : Colors.black,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${card['holder']} • Expires ${card['expiry']}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (isSelected)
                                        const Icon(
                                          Icons.check_circle,
                                          color: AppConfig.primaryColor,
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            })),
                            const SizedBox(height: 12),
                            const Center(
                              child: Text(
                                '--- OR ---',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],

                          // New Card Form
                          Text(
                            _savedCards.isEmpty
                                ? 'Enter Card Details'
                                : 'Use a New Card',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _cardNumberController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Card Number',
                              hintText: '1234 5678 9012 3456',
                              prefixIcon: const Icon(Icons.credit_card),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppConfig.radiusMedium),
                              ),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(16),
                            ],
                            onChanged: (value) {
                              if (_selectedSavedCard != null) {
                                setState(() => _selectedSavedCard = null);
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _cardHolderController,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              labelText: 'Card Holder Name',
                              hintText: 'John Doe',
                              prefixIcon: const Icon(Icons.person),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppConfig.radiusMedium),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _expiryController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'MM/YY',
                                    prefixIcon:
                                        const Icon(Icons.calendar_today),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                          AppConfig.radiusMedium),
                                    ),
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(4),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: _cvvController,
                                  keyboardType: TextInputType.number,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'CVV',
                                    prefixIcon: const Icon(Icons.lock),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                          AppConfig.radiusMedium),
                                    ),
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(4),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                        
                        // Show wallet fields when wallet is selected
                        if (_paymentMethod == 'wallet') ...[
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 16),
                          
                          // Wallet Selection
                          const Text(
                            'Select Wallet Provider',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              ChoiceChip(
                                label: const Text('Vodafone Cash'),
                                avatar: const Icon(Icons.phone_android, size: 18),
                                selected: _selectedWallet == 'vodafone',
                                onSelected: (selected) {
                                  setState(() => _selectedWallet = 'vodafone');
                                },
                                selectedColor: AppConfig.primaryColor.withOpacity(0.2),
                              ),
                              ChoiceChip(
                                label: const Text('Orange Cash'),
                                avatar: const Icon(Icons.phone_android, size: 18),
                                selected: _selectedWallet == 'orange',
                                onSelected: (selected) {
                                  setState(() => _selectedWallet = 'orange');
                                },
                                selectedColor: AppConfig.primaryColor.withOpacity(0.2),
                              ),
                              ChoiceChip(
                                label: const Text('Etisalat Cash'),
                                avatar: const Icon(Icons.phone_android, size: 18),
                                selected: _selectedWallet == 'etisalat',
                                onSelected: (selected) {
                                  setState(() => _selectedWallet = 'etisalat');
                                },
                                selectedColor: AppConfig.primaryColor.withOpacity(0.2),
                              ),
                              ChoiceChip(
                                label: const Text('Fawry'),
                                avatar: const Icon(Icons.account_balance_wallet, size: 18),
                                selected: _selectedWallet == 'fawry',
                                onSelected: (selected) {
                                  setState(() => _selectedWallet = 'fawry');
                                },
                                selectedColor: AppConfig.primaryColor.withOpacity(0.2),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          
                          // Wallet Phone Number
                          TextField(
                            controller: _walletPhoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'Phone Number',
                              hintText: '01234567890',
                              prefixIcon: const Icon(Icons.phone),
                              prefixText: '+20 ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                              ),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(11),
                            ],
                          ),
                          const SizedBox(height: 12),
                          
                          // Wallet PIN
                          TextField(
                            controller: _walletPinController,
                            keyboardType: TextInputType.number,
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'Wallet PIN',
                              hintText: '****',
                              prefixIcon: const Icon(Icons.lock),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                              ),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(4),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Order Summary
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(AppConfig.spaceRegular),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: AppConfig.fontBold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildSummaryRow(
                            'Items', '${cartProvider.items.length}'),
                        _buildSummaryRow('Subtotal',
                            '${AppConfig.currency}${cartProvider.subtotal.toStringAsFixed(2)}'),
                        if (_deliveryMethod == 'delivery')
                          _buildSummaryRow('Delivery Fee',
                              '${AppConfig.currency}${cartProvider.deliveryFee.toStringAsFixed(2)}'),
                        _buildSummaryRow('Tax',
                            '${AppConfig.currency}${cartProvider.tax.toStringAsFixed(2)}'),
                        if (cartProvider.discount > 0)
                          _buildSummaryRow(
                            'Discount',
                            '-${AppConfig.currency}${cartProvider.discount.toStringAsFixed(2)}',
                            isDiscount: true,
                          ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: AppConfig.fontBold,
                              ),
                            ),
                            Text(
                              '${AppConfig.currency}${cartProvider.total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: AppConfig.fontBold,
                                color: AppConfig.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
      bottomNavigationBar: cartProvider.items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: AppButton(
                  text:
                      'Place Order - ${AppConfig.currency}${cartProvider.total.toStringAsFixed(2)}',
                  onPressed: () => _placeOrder(context, cartProvider),
                  width: double.infinity,
                ),
              ),
            ),
    );
  }

  Widget _buildDeliveryMethodCard(
      String value, IconData icon, String title, String time) {
    final isSelected = _deliveryMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _deliveryMethod = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppConfig.primaryColor : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
          color: isSelected ? AppConfig.primaryColor.withOpacity(0.05) : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? AppConfig.primaryColor : Colors.grey[600],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight:
                    isSelected ? AppConfig.fontBold : AppConfig.fontRegular,
                color: isSelected ? AppConfig.primaryColor : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              time,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodTile(
      String value, IconData icon, String title, String subtitle) {
    final isSelected = _paymentMethod == value;

    return RadioListTile<String>(
      value: value,
      groupValue: _paymentMethod,
      onChanged: (String? newValue) {
        if (newValue != null) {
          setState(() {
            _paymentMethod = newValue;
          });
        }
      },
      activeColor: AppConfig.primaryColor,
      title: Row(
        children: [
          Icon(
            icon,
            color: isSelected ? AppConfig.primaryColor : Colors.grey[600],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight:
                        isSelected ? AppConfig.fontBold : AppConfig.fontRegular,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: AppConfig.fontSemiBold,
              color: isDiscount ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
