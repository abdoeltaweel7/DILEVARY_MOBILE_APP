import 'package:flutter/material.dart';
import '../../core/app_config.dart';
import '../../theme/app_colors.dart';

/// Category chip component
class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final IconData? icon;

  const CategoryChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConfig.animationFast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConfig.spaceRegular,
          vertical: AppConfig.spaceSmall,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppConfig.primaryColor
              : AppColors.getSurface(context),
          borderRadius: BorderRadius.circular(AppConfig.radiusCircular),
          border: Border.all(
            color: isSelected
                ? AppConfig.primaryColor
                : AppColors.getDivider(context),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isSelected
                    ? Colors.white
                    : AppColors.getTextSecondary(context),
              ),
              const SizedBox(width: AppConfig.spaceSmall),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : AppColors.getTextPrimary(context),
                fontWeight:
                    isSelected ? AppConfig.fontSemiBold : AppConfig.fontRegular,
                fontSize: AppConfig.fontSizeSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
