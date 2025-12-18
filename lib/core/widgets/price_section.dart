import 'package:flutter/material.dart';
import '../../core/app_config.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';

/// Price section component for displaying price breakdowns
class PriceSection extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double? discount;
  final bool showTotal;

  const PriceSection({
    super.key,
    required this.subtotal,
    this.deliveryFee = 0,
    this.tax = 0,
    this.discount,
    this.showTotal = true,
  });

  double get total => subtotal + deliveryFee + tax - (discount ?? 0);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(
          context,
          'Subtotal',
          subtotal,
          false,
        ),
        const SizedBox(height: AppConfig.spaceSmall),
        _buildRow(
          context,
          'Delivery Fee',
          deliveryFee,
          false,
        ),
        const SizedBox(height: AppConfig.spaceSmall),
        _buildRow(
          context,
          'Tax',
          tax,
          false,
        ),
        if (discount != null && discount! > 0) ...[
          const SizedBox(height: AppConfig.spaceSmall),
          _buildRow(
            context,
            'Discount',
            -discount!,
            false,
            color: AppConfig.successColor,
          ),
        ],
        if (showTotal) ...[
          const Divider(height: AppConfig.spaceRegular * 2),
          _buildRow(
            context,
            'Total',
            total,
            true,
          ),
        ],
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    String label,
    double amount,
    bool isBold, {
    Color? color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: (isBold ? AppTypography.headline4 : AppTypography.bodyMedium)
              .copyWith(
            color: color ?? AppColors.getTextPrimary(context),
          ),
        ),
        Text(
          '${AppConfig.currency}${amount.abs().toStringAsFixed(2)}',
          style: (isBold ? AppTypography.priceMedium : AppTypography.bodyMedium)
              .copyWith(
            color: color ??
                (isBold
                    ? AppConfig.primaryColor
                    : AppColors.getTextPrimary(context)),
          ),
        ),
      ],
    );
  }
}
