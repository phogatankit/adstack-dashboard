import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../../../core/colors/app_colors.dart';
import '../../../widgets/app_card.dart';

class BannerCard extends StatelessWidget {
  const BannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 22,
      padding: const EdgeInsets.fromLTRB(26, 26, 20, 26),
      gradient: const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          AppColors.bannerPink,
          AppColors.bannerPurple,
          AppColors.bannerViolet,
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showShapes = constraints.maxWidth > 470;
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'ETHEREUM 2.0',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                    const Gap(10),
                    const Text(
                      'Top Rating\nProject',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    const Gap(10),
                    const Text(
                      'Trending project and high rating\nProject Created by team.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11.5,
                        height: 1.5,
                      ),
                    ),
                    const Gap(18),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.cardDark,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 22, vertical: 13),
                        shape: SmoothRectangleBorder(
                          smoothness: 0.6,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('Learn More.'),
                    ),
                  ],
                ),
              ),
              if (showShapes)
                const SizedBox(width: 220, height: 168, child: _BannerShapes()),
            ],
          );
        },
      ),
    );
  }
}

class _BannerShapes extends StatelessWidget {
  const _BannerShapes();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: -4,
          right: 30,
          child: Transform.rotate(
            angle: 0.5,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF17143A), width: 20),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 6,
          right: 8,
          child: Transform.rotate(
            angle: 0.8,
            child: Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFB16CF0), Color(0xFF6C3FE0)],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 58,
          left: 6,
          child: Transform.rotate(
            angle: -0.7,
            child: Container(
              width: 58,
              height: 22,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFF6FD8F2), Color(0xFF3D7BF5)],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          left: 40,
          child: Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF35D0BA),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 44,
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0x59FFFFFF),
            ),
          ),
        ),
      ],
    );
  }
}