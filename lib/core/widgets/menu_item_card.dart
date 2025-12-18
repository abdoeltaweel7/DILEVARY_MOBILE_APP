import 'package:flutter/material.dart';
import '../../core/app_config.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';

/// Menu item card component
class MenuItemCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String description;
  final double price;
  final VoidCallback? onTap;
  final VoidCallback? onAddPressed;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;
  final String? badge;

  const MenuItemCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
    this.onTap,
    this.onAddPressed,
    this.isFavorite = false,
    this.onFavoritePressed,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: AppConfig.elevationLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
        ),
        child: Row(
          children: [
            // Square Image on the left
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(AppConfig.radiusMedium),
                  ),
                  child: Container(
                    height: 120,
                    width: 120,
                    color: AppColors.getDivider(context),
                    child: imageUrl.startsWith('http')
                        ? Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return _buildPlaceholder(context);
                            },
                          )
                        : _buildPlaceholder(context),
                  ),
                ),
                // Badge
                if (badge != null)
                  Positioned(
                    top: AppConfig.spaceSmall,
                    left: AppConfig.spaceSmall,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConfig.spaceSmall,
                        vertical: AppConfig.spaceXSmall,
                      ),
                      decoration: BoxDecoration(
                        color: AppConfig.primaryColor,
                        borderRadius:
                            BorderRadius.circular(AppConfig.radiusSmall),
                      ),
                      child: Text(
                        badge!,
                        style: AppTypography.caption.copyWith(
                          color: Colors.white,
                          fontWeight: AppConfig.fontBold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Content on the right
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppConfig.spaceMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: AppTypography.headline4.copyWith(
                              color: AppColors.getTextPrimary(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        // Favorite button
                        if (AppConfig.enableFavorites)
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? Colors.red
                                  : AppColors.getTextSecondary(context),
                              size: 20,
                            ),
                            onPressed: onFavoritePressed,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppConfig.spaceXSmall),
                    Text(
                      description,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.getTextSecondary(context),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppConfig.spaceSmall),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${AppConfig.currency}${price.toStringAsFixed(2)}',
                          style: AppTypography.priceSmall,
                        ),
                        if (onAddPressed != null)
                          InkWell(
                            onTap: onAddPressed,
                            child: Container(
                              padding:
                                  const EdgeInsets.all(AppConfig.spaceSmall),
                              decoration: BoxDecoration(
                                color: AppConfig.primaryColor,
                                borderRadius: BorderRadius.circular(
                                  AppConfig.radiusSmall,
                                ),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
      color: AppColors.getDivider(context),
      child: Center(
        child: Icon(
          Icons.restaurant,
          size: 40,
          color: AppColors.getTextSecondary(context),
        ),
      ),
    );
  }
}
