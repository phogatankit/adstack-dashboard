import 'package:flutter/material.dart';

import '../core/colors/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.label,
    this.size = 40,
    this.background = AppColors.primaryPurple,
    this.labelColor = Colors.white,
    this.ringColor,
    this.ringWidth = 2.5,
  });

  final String label;
  final double size;
  final Color background;
  final Color labelColor;
  final Color? ringColor;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ringColor != null ? 2.5 : 0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: ringColor != null
            ? Border.all(color: ringColor!, width: ringWidth)
            : null,
      ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: background),
        child: Text(
          label,
          style: TextStyle(
            fontSize: size * 0.4,
            color: labelColor,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
      ),
    );
  }
}