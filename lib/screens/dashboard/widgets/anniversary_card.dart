import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../../../core/colors/app_colors.dart';
import '../../../data/dummy_data.dart';
import '../../../widgets/app_card.dart';
import '../../../widgets/profile_avatar.dart';
import '../../../widgets/stat_card.dart';

class AnniversaryCard extends StatelessWidget {
  const AnniversaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.celebrationCard,
      radius: 18,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: const [
              Icon(Icons.auto_awesome, size: 15, color: AppColors.gold),
              Expanded(
                child: Center(
                  child: Text(
                    'Anniversary',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Icon(Icons.auto_awesome, size: 15, color: AppColors.gold),
            ],
          ),
          const Gap(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: DummyData.anniversaryAvatars
                .map(
                  (emoji) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: ProfileAvatar(
                  size: 46,
                  label: emoji,
                  background: AppColors.avatarDarkBg,
                ),
              ),
            )
                .toList(),
          ),
          const Gap(16),
          StatCard(
            label: 'Total',
            value: DummyData.anniversaryAvatars.length.toString(),
          ),
          const Gap(16),
          SizedBox(
            height: 36,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lavenderButton,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: SmoothRectangleBorder(
                  smoothness: 0.6,
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              icon: const Icon(Icons.card_giftcard_rounded, size: 14),
              label: const Text(
                'Anniversary Wishing',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}