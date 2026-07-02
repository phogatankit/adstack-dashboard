import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../core/colors/app_colors.dart';
import '../core/utils/responsive.dart';
import 'profile_avatar.dart';
import 'search_box.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.showMenuButton = false});

  final bool showMenuButton;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      children: [
        Row(
          children: [
            if (showMenuButton) ...[
              Builder(
                builder: (ctx) => IconButton(
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                  icon: const Icon(Icons.menu_rounded,
                      color: AppColors.textDark),
                ),
              ),
              const Gap(4),
            ],
            const Text(
              'Home',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: AppColors.titleGrey,
              ),
            ),
            const Spacer(),
            if (!isMobile) ...[
              Flexible(
                flex: 2,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: const SearchBox(),
                ),
              ),
              const Gap(20),
            ],
            const Icon(Icons.chat_outlined, size: 20, color: AppColors.textDark),
            const Gap(18),
            const _NotificationBell(),
            const Gap(18),
            const Icon(Icons.power_settings_new_rounded,
                size: 20, color: AppColors.textDark),
            const Gap(18),
            const ProfileAvatar(
              size: 38,
              label: '👩',
              background: AppColors.cardDark,
            ),
          ],
        ),
        if (isMobile) ...[
          const Gap(14),
          const SearchBox(),
        ],
      ],
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: const [
        Icon(Icons.notifications_none_rounded,
            size: 21, color: AppColors.textDark),
        Positioned(
          top: -1,
          right: 1,
          child: CircleAvatar(radius: 3.5, backgroundColor: AppColors.projectRed),
        ),
      ],
    );
  }
}