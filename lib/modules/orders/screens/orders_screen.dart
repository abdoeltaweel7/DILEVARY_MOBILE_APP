import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../models/order.dart';
import '../../../models/cart_item.dart';
import '../../../models/menu_item.dart';
import '../../../routes/app_routes.dart';
import 'order_details_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = _getDemoOrders();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        elevation: 0,
        backgroundColor: AppConfig.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: orders.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return _OrderCard(
                  order: orders[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            OrderDetailsScreen(order: orders[index]),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 120,
            color: Colors.grey[300],
          ),
          const SizedBox(height: AppConfig.spaceLarge),
          Text(
            'No Orders Yet',
            style: TextStyle(
              fontSize: AppConfig.fontSizeXLarge,
              fontWeight: AppConfig.fontBold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: AppConfig.spaceSmall),
          Text(
            'Your order history will appear here',
            style: TextStyle(
              fontSize: AppConfig.fontSizeMedium,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: AppConfig.spaceLarge),
          AppButton(
            text: 'Start Shopping',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.home);
            },
            width: 200,
          ),
        ],
      ),
    );
  }

  List<Order> _getDemoOrders() {
    final now = DateTime.now();

    return [
      Order(
        id: 'ORD-001',
        userId: '1',
        items: [
          CartItem(
            id: '1',
            menuItem: MenuItem(
              id: '1',
              name: 'Margherita Pizza',
              description: 'Classic pizza with fresh mozzarella',
              price: 12.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '2',
            ),
            quantity: 2,
          ),
          CartItem(
            id: '2',
            menuItem: MenuItem(
              id: '3',
              name: 'Classic Cheeseburger',
              description: 'Juicy beef patty with cheddar',
              price: 10.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '3',
            ),
            quantity: 1,
          ),
        ],
        subtotal: 36.97,
        deliveryFee: 2.99,
        tax: 2.96,
        total: 42.92,
        status: OrderStatus.delivered,
        createdAt: now.subtract(const Duration(days: 2)),
        deliveryAddress: Address(
          id: '1',
          label: 'Home',
          street: '123 Main Street',
          city: 'New York',
          state: 'NY',
          zipCode: '10001',
        ),
        paymentMethod: PaymentMethod.creditCard,
      ),
      Order(
        id: 'ORD-002',
        userId: '1',
        items: [
          CartItem(
            id: '3',
            menuItem: MenuItem(
              id: '5',
              name: 'Spaghetti Carbonara',
              description: 'Creamy pasta with bacon',
              price: 13.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '4',
            ),
            quantity: 1,
          ),
          CartItem(
            id: '4',
            menuItem: MenuItem(
              id: '9',
              name: 'Chocolate Lava Cake',
              description: 'Warm chocolate cake',
              price: 6.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '6',
            ),
            quantity: 2,
          ),
        ],
        subtotal: 27.97,
        deliveryFee: 2.99,
        tax: 2.24,
        total: 33.20,
        status: OrderStatus.onTheWay,
        createdAt: now.subtract(const Duration(minutes: 25)),
        estimatedDeliveryTime: now.add(const Duration(minutes: 10)),
        deliveryAddress: Address(
          id: '1',
          label: 'Home',
          street: '123 Main Street',
          city: 'New York',
          state: 'NY',
          zipCode: '10001',
        ),
        paymentMethod: PaymentMethod.cash,
        driverName: 'Mike Johnson',
        driverPhone: '+1 555-0123',
      ),
      Order(
        id: 'ORD-003',
        userId: '1',
        items: [
          CartItem(
            id: '5',
            menuItem: MenuItem(
              id: '2',
              name: 'Pepperoni Pizza',
              description: 'Loaded with pepperoni',
              price: 14.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '2',
            ),
            quantity: 1,
          ),
          CartItem(
            id: '6',
            menuItem: MenuItem(
              id: '11',
              name: 'Fresh Lemonade',
              description: 'Homemade lemonade',
              price: 3.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '7',
            ),
            quantity: 2,
          ),
        ],
        subtotal: 22.97,
        deliveryFee: 2.99,
        tax: 1.84,
        total: 27.80,
        status: OrderStatus.preparing,
        createdAt: now.subtract(const Duration(minutes: 15)),
        estimatedDeliveryTime: now.add(const Duration(minutes: 25)),
        deliveryAddress: Address(
          id: '2',
          label: 'Office',
          street: '456 Business Ave',
          city: 'New York',
          state: 'NY',
          zipCode: '10002',
        ),
        paymentMethod: PaymentMethod.wallet,
      ),
      Order(
        id: 'ORD-004',
        userId: '1',
        items: [
          CartItem(
            id: '7',
            menuItem: MenuItem(
              id: '7',
              name: 'Caesar Salad',
              description: 'Romaine lettuce with Caesar dressing',
              price: 8.99,
              imageUrl: 'https://via.placeholder.com/300x200',
              categoryId: '5',
            ),
            quantity: 1,
          ),
        ],
        subtotal: 8.99,
        deliveryFee: 2.99,
        tax: 0.72,
        total: 12.70,
        status: OrderStatus.cancelled,
        createdAt: now.subtract(const Duration(days: 5)),
        deliveryAddress: Address(
          id: '1',
          label: 'Home',
          street: '123 Main Street',
          city: 'New York',
          state: 'NY',
          zipCode: '10001',
        ),
        paymentMethod: PaymentMethod.creditCard,
      ),
    ];
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const _OrderCard({
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConfig.spaceRegular),
      elevation: AppConfig.elevationLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.spaceRegular),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Order number and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order #${order.id}',
                    style: const TextStyle(
                      fontSize: AppConfig.fontSizeRegular,
                      fontWeight: AppConfig.fontBold,
                    ),
                  ),
                  _buildStatusBadge(order.status),
                ],
              ),
              const SizedBox(height: AppConfig.spaceSmall),

              // Date and time
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: AppConfig.spaceXSmall),
                  Text(
                    DateFormat('MMM dd, yyyy • hh:mm a')
                        .format(order.createdAt),
                    style: TextStyle(
                      fontSize: AppConfig.fontSizeSmall,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConfig.spaceMedium),

              // Item thumbnails and count
              Row(
                children: [
                  // Thumbnails
                  Expanded(
                    child: SizedBox(
                      height: 60,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            order.items.length > 3 ? 3 : order.items.length,
                        itemBuilder: (context, index) {
                          return Container(
                            width: 60,
                            height: 60,
                            margin: const EdgeInsets.only(
                                right: AppConfig.spaceSmall),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius:
                                  BorderRadius.circular(AppConfig.radiusSmall),
                              image: order.items[index].menuItem.imageUrl
                                      .startsWith('http')
                                  ? DecorationImage(
                                      image: NetworkImage(
                                        order.items[index].menuItem.imageUrl,
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: order.items[index].menuItem.imageUrl
                                    .startsWith('http')
                                ? null
                                : Icon(
                                    Icons.restaurant,
                                    color: Colors.grey[400],
                                  ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Items count
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.spaceMedium,
                      vertical: AppConfig.spaceSmall,
                    ),
                    decoration: BoxDecoration(
                      color: AppConfig.primaryColor.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(AppConfig.radiusSmall),
                    ),
                    child: Text(
                      '${_getTotalItemsCount()} items',
                      style: TextStyle(
                        fontSize: AppConfig.fontSizeSmall,
                        fontWeight: AppConfig.fontMedium,
                        color: AppConfig.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConfig.spaceMedium),

              // Divider
              Divider(color: Colors.grey[300]),
              const SizedBox(height: AppConfig.spaceSmall),

              // Total and view details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeSmall,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        '${AppConfig.currency}${order.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: AppConfig.fontSizeLarge,
                          fontWeight: AppConfig.fontBold,
                          color: AppConfig.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeMedium,
                          fontWeight: AppConfig.fontMedium,
                          color: AppConfig.primaryColor,
                        ),
                      ),
                      const SizedBox(width: AppConfig.spaceXSmall),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: AppConfig.primaryColor,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _getTotalItemsCount() {
    return order.items.fold(0, (sum, item) => sum + item.quantity);
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color color;
    String text;

    switch (status) {
      case OrderStatus.pending:
        color = Colors.orange;
        text = 'Pending';
        break;
      case OrderStatus.confirmed:
        color = Colors.blue;
        text = 'Confirmed';
        break;
      case OrderStatus.preparing:
        color = Colors.purple;
        text = 'Preparing';
        break;
      case OrderStatus.ready:
        color = Colors.green;
        text = 'Ready';
        break;
      case OrderStatus.pickedUp:
        color = Colors.teal;
        text = 'Picked Up';
        break;
      case OrderStatus.onTheWay:
        color = Colors.indigo;
        text = 'On The Way';
        break;
      case OrderStatus.delivered:
        color = AppConfig.successColor;
        text = 'Delivered';
        break;
      case OrderStatus.cancelled:
        color = AppConfig.errorColor;
        text = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConfig.spaceMedium,
        vertical: AppConfig.spaceXSmall,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConfig.radiusSmall),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: AppConfig.fontSizeSmall,
          fontWeight: AppConfig.fontSemiBold,
          color: color,
        ),
      ),
    );
  }
}
