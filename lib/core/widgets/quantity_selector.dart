import 'package:flutter/material.dart';
import '../../core/app_config.dart';
import '../../theme/app_colors.dart';

/// Quantity selector component
class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final int minQuantity;
  final int maxQuantity;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    this.minQuantity = 1,
    this.maxQuantity = 99,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.getDivider(context),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppConfig.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildButton(
            context,
            icon: Icons.remove,
            onPressed: quantity > minQuantity ? onDecrement : null,
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConfig.spaceRegular,
            ),
            child: Text(
              quantity.toString(),
              style: TextStyle(
                fontSize: AppConfig.fontSizeRegular,
                fontWeight: AppConfig.fontSemiBold,
                color: AppColors.getTextPrimary(context),
              ),
            ),
          ),
          _buildButton(
            context,
            icon: Icons.add,
            onPressed: quantity < maxQuantity ? onIncrement : null,
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context, {
    required IconData icon,
    VoidCallback? onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(AppConfig.spaceSmall),
        child: Icon(
          icon,
          size: 20,
          color: onPressed != null
              ? AppConfig.primaryColor
              : AppColors.getTextSecondary(context),
        ),
      ),
    );
  }
}
