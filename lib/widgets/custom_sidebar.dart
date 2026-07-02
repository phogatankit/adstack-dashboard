import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../core/colors/app_colors.dart';
import '../core/constants/app_constants.dart';
import 'dashboard_tile.dart';
import 'profile_avatar.dart';

class CustomSidebar extends StatelessWidget {
  const CustomSidebar({super.key, this.width});

  final double? width;

  static const String _logoSwoosh =
      '<svg width="74" height="8" viewBox="0 0 74 8" xmlns="http://www.w3.org/2000/svg">'
      '<path d="M2 6 C 22 -2, 52 -2, 72 6" stroke="#E23636" stroke-width="2.4" fill="none" stroke-linecap="round"/>'
      '</svg>';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? AppConstants.sidebarWidth,
      color: AppColors.sidebarBg,
      child: Column(
        children: [
          const Gap(24),
          _buildLogo(),
          const Gap(18),
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.divider,
            indent: 20,
            endIndent: 20,
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const Gap(22),
                _buildProfile(),
                const Gap(26),
                const DashboardTile(
                    icon: Icons.home_rounded, label: 'Home', isSelected: true),
                const DashboardTile(
                    icon: Icons.people_alt_outlined, label: 'Employees'),
                const DashboardTile(
                    icon: Icons.fact_check_outlined, label: 'Attendance'),
                const DashboardTile(
                    icon: Icons.event_note_outlined, label: 'Summary'),
                const DashboardTile(
                    icon: Icons.info_outline_rounded, label: 'Information'),
                const Gap(18),
                _buildWorkspacesHeader(),
                _buildWorkspaceItem('Adstacks'),
                _buildWorkspaceItem('Finance'),
                const Gap(12),
              ],
            ),
          ),
          const DashboardTile(icon: Icons.settings_outlined, label: 'Setting'),
          const DashboardTile(icon: Icons.logout_rounded, label: 'Logout'),
          const Gap(20),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'A',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: AppColors.logoRed,
                height: 1,
              ),
            ),
            Transform.translate(
              offset: const Offset(-4, 0),
              child: const Text(
                'S',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: AppColors.logoBlue,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
        const Gap(2),
        const Text(
          AppConstants.appName,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.logoRed,
            letterSpacing: 0.5,
          ),
        ),
        const Gap(2),
        SvgPicture.string(_logoSwoosh),
      ],
    );
  }

  Widget _buildProfile() {
    return Column(
      children: [
        const ProfileAvatar(
          size: 64,
          label: '👩',
          background: Color(0xFFFFE3C2),
          ringColor: AppColors.orangeRing,
          ringWidth: 3,
        ),
        const Gap(10),
        const Text(
          AppConstants.userName,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const Gap(8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFDCDCE4)),
          ),
          child: const Text(
            AppConstants.userRole,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWorkspacesHeader() {
    return Container(
      color: AppColors.workspacesBg,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: const [
          Text(
            'WORKSPACES',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              letterSpacing: 0.6,
            ),
          ),
          Spacer(),
          Icon(Icons.add, size: 18, color: AppColors.textDark),
        ],
      ),
    );
  }

  Widget _buildWorkspaceItem(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(34, 12, 22, 2),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          const Icon(Icons.keyboard_arrow_down_rounded,
              size: 18, color: AppColors.textGrey),
        ],
      ),
    );
  }
}