import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../../../core/colors/app_colors.dart';
import '../../../data/dummy_data.dart';
import '../../../models/project_model.dart';
import '../../../widgets/app_card.dart';

class ProjectList extends StatelessWidget {
  const ProjectList({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.cardDark,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Projects',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(16),
          ...DummyData.projects.map(
                (project) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ProjectTile(project: project),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile({required this.project});

  final ProjectModel project;

  @override
  Widget build(BuildContext context) {
    final selected = project.isSelected;
    final subColor = selected ? Colors.white70 : AppColors.textGrey;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: selected ? AppColors.projectRed : AppColors.cardDarkLight,
        shape: SmoothRectangleBorder(
          smoothness: 0.6,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        children: [
          SmoothClipRRect(
            smoothness: 0.6,
            borderRadius: BorderRadius.circular(9),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4A6CF7), Color(0xFF8E6CEF)],
                ),
              ),
              child: const Icon(Icons.view_in_ar_rounded,
                  color: Colors.white, size: 20),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(3),
                Text.rich(
                  TextSpan(
                    text: '${project.subtitle}  •  ',
                    style: TextStyle(color: subColor, fontSize: 9.5),
                    children: [
                      TextSpan(
                        text: 'See project details',
                        style: TextStyle(
                          color: subColor,
                          fontSize: 9.5,
                          decoration: TextDecoration.underline,
                          decorationColor: subColor,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const Gap(8),
          Icon(
            Icons.edit_outlined,
            size: 15,
            color: selected ? Colors.white : Colors.white70,
          ),
        ],
      ),
    );
  }
}