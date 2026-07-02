import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../../core/colors/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/custom_sidebar.dart';
import 'widgets/anniversary_card.dart';
import 'widgets/banner_card.dart';
import 'widgets/birthday_card.dart';
import 'widgets/calendar_widget.dart';
import 'widgets/creator_table.dart';
import 'widgets/performance_chart.dart';
import 'widgets/project_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizing) {
        final double width = sizing.screenSize.width;
        final bool isDesktop = width >= AppConstants.desktopBreakpoint;
        final bool isMobile = width < AppConstants.mobileBreakpoint;

        return Scaffold(
          backgroundColor: AppColors.background,
          drawer: isMobile
              ? const Drawer(
            backgroundColor: AppColors.sidebarBg,
            child: CustomSidebar(width: double.infinity),
          )
              : null,
          body: SafeArea(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isMobile) const CustomSidebar(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    child: Column(
                      children: [
                        CustomAppBar(showMenuButton: isMobile),
                        const Gap(18),
                        Expanded(
                          child: isDesktop
                              ? const _DesktopBody()
                              : const _StackedBody(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DesktopBody extends StatelessWidget {
  const _DesktopBody();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                BannerCard(),
                Gap(20),
                _ProjectsCreatorsRow(),
                Gap(20),
                PerformanceChart(),
              ],
            ),
          ),
        ),
        const Gap(20),
        const SizedBox(
          width: AppConstants.rightPanelWidth,
          child: _RightPanel(fillHeight: true),
        ),
      ],
    );
  }
}

class _StackedBody extends StatelessWidget {
  const _StackedBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          BannerCard(),
          Gap(20),
          _ProjectsCreatorsRow(),
          Gap(20),
          PerformanceChart(),
          Gap(20),
          _RightPanel(fillHeight: false),
        ],
      ),
    );
  }
}

class _ProjectsCreatorsRow extends StatelessWidget {
  const _ProjectsCreatorsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 620) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              ProjectList(),
              Gap(20),
              CreatorTable(),
            ],
          );
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              Expanded(flex: 11, child: ProjectList()),
              Gap(20),
              Expanded(flex: 10, child: CreatorTable()),
            ],
          ),
        );
      },
    );
  }
}

class _RightPanel extends StatelessWidget {
  const _RightPanel({required this.fillHeight});

  final bool fillHeight;

  @override
  Widget build(BuildContext context) {
    const Widget panelContent = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Gap(6),
        Text(
          AppConstants.generalTiming,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        Gap(16),
        CalendarWidget(),
        Gap(16),
        BirthdayCard(),
        Gap(16),
        AnniversaryCard(),
        Gap(4),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: ShapeDecoration(
        color: AppColors.panelDark,
        shape: SmoothRectangleBorder(
          smoothness: 0.6,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      child: fillHeight
          ? const SingleChildScrollView(child: panelContent)
          : panelContent,
    );
  }
}