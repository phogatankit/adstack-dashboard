import 'package:flutter/material.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../core/colors/app_colors.dart';

class SearchBox extends StatelessWidget {
  const SearchBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: ShapeDecoration(
        color: AppColors.cardDark,
        shape: SmoothRectangleBorder(
          smoothness: 0.6,
          borderRadius: BorderRadius.circular(21),
        ),
      ),
      child: const TextField(
        style: TextStyle(color: Colors.white, fontSize: 12.5),
        cursorColor: Colors.white70,
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          hintText: 'Search',
          hintStyle: TextStyle(color: Colors.white54, fontSize: 12),
          suffixIcon: Icon(Icons.search_rounded, color: Colors.white70, size: 18),
          suffixIconConstraints: BoxConstraints(minWidth: 44),
        ),
      ),
    );
  }
}