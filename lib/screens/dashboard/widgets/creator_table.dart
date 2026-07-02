import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/colors/app_colors.dart';
import '../../../data/dummy_data.dart';
import '../../../models/creator_model.dart';
import '../../../widgets/app_card.dart';
import '../../../widgets/profile_avatar.dart';

class CreatorTable extends StatelessWidget {
  const CreatorTable({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.cardDark,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Top Creators',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(18),
          Row(
            children: const [
              Expanded(flex: 5, child: _HeaderText('Name')),
              Expanded(flex: 3, child: _HeaderText('Artworks')),
              Expanded(flex: 3, child: _HeaderText('Rating')),
            ],
          ),
          const Gap(14),
          ...DummyData.creators.map(
                (creator) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _CreatorRow(creator: creator),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textGrey,
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _CreatorRow extends StatelessWidget {
  const _CreatorRow({required this.creator});

  final CreatorModel creator;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Row(
            children: [
              ProfileAvatar(
                size: 26,
                background: creator.color,
                label: creator.initial,
              ),
              const Gap(8),
              Flexible(
                child: Text(
                  creator.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            creator.artworks,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(right: 6),
            child: _RatingBar(value: creator.rating),
          ),
        ),
      ],
    );
  }
}

class _RatingBar extends StatelessWidget {
  const _RatingBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      decoration: BoxDecoration(
        color: AppColors.ratingTrack,
        borderRadius: BorderRadius.circular(4),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: const LinearGradient(
              colors: [AppColors.primaryPurple, AppColors.lavenderButton],
            ),
          ),
        ),
      ),
    );
  }
}