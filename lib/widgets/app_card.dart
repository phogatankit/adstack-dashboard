import 'package:flutter/material.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../core/colors/app_colors.dart';
import '../core/constants/app_constants.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.color = AppColors.white,
    this.gradient,
    this.padding = const EdgeInsets.all(AppConstants.paddingM),
    this.radius = AppConstants.radiusL,
  });

  final Widget child;
  final Color color;
  final Gradient? gradient;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: ShapeDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        shape: SmoothRectangleBorder(
          smoothness: AppConstants.cardSmoothness,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      child: child,
    );
  }
}