import 'package:flutter/material.dart';
import '../../core/app_config.dart';

/// Reusable card component
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final VoidCallback? onTap;
  final double? borderRadius;
  final Border? border;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.elevation,
    this.onTap,
    this.borderRadius,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final card = Card(
      elevation: elevation ?? AppConfig.elevationLow,
      color: color,
      margin: margin ?? EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          borderRadius ?? AppConfig.radiusMedium,
        ),
        side: border != null ? border!.top : BorderSide.none,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppConfig.spaceRegular),
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          borderRadius ?? AppConfig.radiusMedium,
        ),
        child: card,
      );
    }

    return card;
  }
}
