import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../models/order.dart';
import '../../../models/cart_item.dart';
import '../../../routes/app_routes.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.id}'),
        elevation: 0,
        backgroundColor: AppConfig.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order Status Timeline
                  _buildStatusTimeline(),

                  const SizedBox(height: AppConfig.spaceRegular),

                  // Order Items Section
                  _buildSectionTitle('Order Items'),
                  _buildOrderItems(),

                  const SizedBox(height: AppConfig.spaceRegular),

                  // Delivery Address Section
                  _buildSectionTitle('Delivery Address'),
                  _buildDeliveryAddress(),

                  const SizedBox(height: AppConfig.spaceRegular),

                  // Payment Method Section
                  _buildSectionTitle('Payment Method'),
                  _buildPaymentMethod(),

                  const SizedBox(height: AppConfig.spaceRegular),

                  // Order Summary Section
                  _buildSectionTitle('Order Summary'),
                  _buildOrderSummary(),

                  const SizedBox(height: AppConfig.spaceXLarge),
                ],
              ),
            ),
          ),

          // Bottom Reorder Button
          _buildBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildStatusTimeline() {
    final statuses = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.ready,
      OrderStatus.pickedUp,
      OrderStatus.onTheWay,
      OrderStatus.delivered,
    ];

    final currentStatusIndex = statuses.indexOf(order.status);
    final isCancelled = order.status == OrderStatus.cancelled;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isCancelled)
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.cancel_outlined,
                    size: 64,
                    color: AppConfig.errorColor,
                  ),
                  const SizedBox(height: AppConfig.spaceSmall),
                  Text(
                    'Order Cancelled',
                    style: TextStyle(
                      fontSize: AppConfig.fontSizeXLarge,
                      fontWeight: AppConfig.fontBold,
                      color: AppConfig.errorColor,
                    ),
                  ),
                ],
              ),
            )
          else
            Column(
              children: statuses.asMap().entries.map((entry) {
                final index = entry.key;
                final status = entry.value;
                final isCompleted = index <= currentStatusIndex;
                final isCurrent = index == currentStatusIndex;

                return _buildTimelineStep(
                  _getStatusText(status),
                  _getStatusIcon(status),
                  isCompleted: isCompleted,
                  isCurrent: isCurrent,
                  isLast: index == statuses.length - 1,
                  time: isCurrent
                      ? DateFormat('hh:mm a').format(order.createdAt)
                      : null,
                );
              }).toList(),
            ),
          if (order.estimatedDeliveryTime != null && !isCancelled)
            Padding(
              padding: const EdgeInsets.only(top: AppConfig.spaceRegular),
              child: Container(
                padding: const EdgeInsets.all(AppConfig.spaceMedium),
                decoration: BoxDecoration(
                  color: AppConfig.successColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
                  border: Border.all(
                      color: AppConfig.successColor.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: AppConfig.successColor,
                      size: 20,
                    ),
                    const SizedBox(width: AppConfig.spaceSmall),
                    Text(
                      'Estimated Delivery: ${DateFormat('hh:mm a').format(order.estimatedDeliveryTime!)}',
                      style: TextStyle(
                        fontSize: AppConfig.fontSizeMedium,
                        fontWeight: AppConfig.fontMedium,
                        color: AppConfig.successColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(
    String title,
    IconData icon, {
    required bool isCompleted,
    required bool isCurrent,
    required bool isLast,
    String? time,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isCompleted ? AppConfig.primaryColor : Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCompleted ? Icons.check : icon,
                color: Colors.white,
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? AppConfig.primaryColor : Colors.grey[300],
              ),
          ],
        ),
        const SizedBox(width: AppConfig.spaceMedium),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: AppConfig.fontSizeMedium,
                    fontWeight:
                        isCurrent ? AppConfig.fontBold : AppConfig.fontRegular,
                    color: isCompleted ? Colors.black87 : Colors.grey[600],
                  ),
                ),
                if (time != null)
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: AppConfig.fontSizeSmall,
                      color: Colors.grey[600],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConfig.spaceRegular),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: AppConfig.fontSizeLarge,
          fontWeight: AppConfig.fontBold,
        ),
      ),
    );
  }

  Widget _buildOrderItems() {
    return Container(
      margin: const EdgeInsets.all(AppConfig.spaceRegular),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: order.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              _buildOrderItem(item),
              if (index < order.items.length - 1)
                Divider(color: Colors.grey[200], height: 1),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildOrderItem(CartItem item) {
    return Padding(
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item Image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConfig.radiusSmall),
            child: Container(
              width: 70,
              height: 70,
              color: Colors.grey[200],
              child: item.menuItem.imageUrl.startsWith('http')
                  ? Image.network(
                      item.menuItem.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.restaurant,
                          color: Colors.grey[400],
                        );
                      },
                    )
                  : Icon(
                      Icons.restaurant,
                      color: Colors.grey[400],
                    ),
            ),
          ),
          const SizedBox(width: AppConfig.spaceMedium),

          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menuItem.name,
                  style: const TextStyle(
                    fontSize: AppConfig.fontSizeMedium,
                    fontWeight: AppConfig.fontSemiBold,
                  ),
                ),
                const SizedBox(height: AppConfig.spaceXSmall),
                Text(
                  'Qty: ${item.quantity}',
                  style: TextStyle(
                    fontSize: AppConfig.fontSizeSmall,
                    color: Colors.grey[600],
                  ),
                ),
                if (item.specialInstructions != null) ...[
                  const SizedBox(height: AppConfig.spaceXSmall),
                  Text(
                    'Note: ${item.specialInstructions}',
                    style: TextStyle(
                      fontSize: AppConfig.fontSizeSmall,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Price
          Text(
            '${AppConfig.currency}${item.totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: AppConfig.fontSizeMedium,
              fontWeight: AppConfig.fontBold,
              color: AppConfig.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryAddress() {
    return Container(
      margin: const EdgeInsets.all(AppConfig.spaceRegular),
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppConfig.spaceSmall),
            decoration: BoxDecoration(
              color: AppConfig.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConfig.radiusSmall),
            ),
            child: Icon(
              Icons.location_on,
              color: AppConfig.primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: AppConfig.spaceMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.deliveryAddress.label,
                  style: const TextStyle(
                    fontSize: AppConfig.fontSizeMedium,
                    fontWeight: AppConfig.fontBold,
                  ),
                ),
                const SizedBox(height: AppConfig.spaceXSmall),
                Text(
                  order.deliveryAddress.fullAddress,
                  style: TextStyle(
                    fontSize: AppConfig.fontSizeSmall,
                    color: Colors.grey[600],
                  ),
                ),
                if (order.driverName != null) ...[
                  const SizedBox(height: AppConfig.spaceSmall),
                  Divider(color: Colors.grey[200]),
                  const SizedBox(height: AppConfig.spaceSmall),
                  Row(
                    children: [
                      Icon(Icons.delivery_dining,
                          size: 18, color: Colors.grey[600]),
                      const SizedBox(width: AppConfig.spaceXSmall),
                      Text(
                        'Driver: ${order.driverName}',
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeSmall,
                          fontWeight: AppConfig.fontMedium,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                  if (order.driverPhone != null)
                    Padding(
                      padding:
                          const EdgeInsets.only(top: AppConfig.spaceXSmall),
                      child: Text(
                        order.driverPhone!,
                        style: TextStyle(
                          fontSize: AppConfig.fontSizeSmall,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod() {
    return Container(
      margin: const EdgeInsets.all(AppConfig.spaceRegular),
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConfig.spaceSmall),
            decoration: BoxDecoration(
              color: AppConfig.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConfig.radiusSmall),
            ),
            child: Icon(
              _getPaymentIcon(order.paymentMethod),
              color: AppConfig.primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: AppConfig.spaceMedium),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getPaymentMethodText(order.paymentMethod),
                style: const TextStyle(
                  fontSize: AppConfig.fontSizeMedium,
                  fontWeight: AppConfig.fontBold,
                ),
              ),
              if (order.paymentMethod == PaymentMethod.creditCard ||
                  order.paymentMethod == PaymentMethod.debitCard)
                Text(
                  '•••• •••• •••• 4242',
                  style: TextStyle(
                    fontSize: AppConfig.fontSizeSmall,
                    color: Colors.grey[600],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      margin: const EdgeInsets.all(AppConfig.spaceRegular),
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', order.subtotal),
          const SizedBox(height: AppConfig.spaceSmall),
          _buildSummaryRow('Delivery Fee', order.deliveryFee),
          const SizedBox(height: AppConfig.spaceSmall),
          _buildSummaryRow('Tax', order.tax),
          if (order.discount > 0) ...[
            const SizedBox(height: AppConfig.spaceSmall),
            _buildSummaryRow('Discount', -order.discount,
                color: AppConfig.successColor),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConfig.spaceSmall),
            child: Divider(color: Colors.grey[300]),
          ),
          _buildSummaryRow(
            'Total',
            order.total,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    double amount, {
    bool isTotal = false,
    Color? color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize:
                isTotal ? AppConfig.fontSizeRegular : AppConfig.fontSizeMedium,
            fontWeight: isTotal ? AppConfig.fontBold : AppConfig.fontRegular,
            color: color ?? (isTotal ? Colors.black87 : Colors.grey[700]),
          ),
        ),
        Text(
          '${amount < 0 ? '-' : ''}${AppConfig.currency}${amount.abs().toStringAsFixed(2)}',
          style: TextStyle(
            fontSize:
                isTotal ? AppConfig.fontSizeLarge : AppConfig.fontSizeMedium,
            fontWeight: isTotal ? AppConfig.fontBold : AppConfig.fontMedium,
            color: color ?? (isTotal ? AppConfig.primaryColor : Colors.black87),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    if (order.status == OrderStatus.cancelled) {
      return Container();
    }

    return Container(
      padding: const EdgeInsets.all(AppConfig.spaceRegular),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: AppButton(
          text: 'Reorder',
          icon: Icons.refresh,
          onPressed: () {
            // Show success message
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Items added to cart!'),
                backgroundColor: AppConfig.successColor,
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pushNamed(context, AppRoutes.cart);
          },
        ),
      ),
    );
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Order Placed';
      case OrderStatus.confirmed:
        return 'Order Confirmed';
      case OrderStatus.preparing:
        return 'Preparing Food';
      case OrderStatus.ready:
        return 'Ready for Pickup';
      case OrderStatus.pickedUp:
        return 'Picked Up';
      case OrderStatus.onTheWay:
        return 'On The Way';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  IconData _getStatusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Icons.receipt;
      case OrderStatus.confirmed:
        return Icons.check_circle_outline;
      case OrderStatus.preparing:
        return Icons.restaurant;
      case OrderStatus.ready:
        return Icons.takeout_dining;
      case OrderStatus.pickedUp:
        return Icons.shopping_bag;
      case OrderStatus.onTheWay:
        return Icons.delivery_dining;
      case OrderStatus.delivered:
        return Icons.check_circle;
      case OrderStatus.cancelled:
        return Icons.cancel;
    }
  }

  String _getPaymentMethodText(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 'Cash on Delivery';
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
      case PaymentMethod.wallet:
        return 'Digital Wallet';
    }
  }

  IconData _getPaymentIcon(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return Icons.money;
      case PaymentMethod.creditCard:
      case PaymentMethod.debitCard:
        return Icons.credit_card;
      case PaymentMethod.wallet:
        return Icons.account_balance_wallet;
    }
  }
}
