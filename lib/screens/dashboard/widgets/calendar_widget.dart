import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/colors/app_colors.dart';
import '../../../widgets/app_card.dart';

enum _DayState { normal, muted, selected, range }

class CalendarWidget extends StatelessWidget {
  const CalendarWidget({super.key});

  static const _DayState _n = _DayState.normal;
  static const _DayState _m = _DayState.muted;
  static const _DayState _s = _DayState.selected;
  static const _DayState _r = _DayState.range;

  static const List<String> _weekDays = [
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
    'Su',
  ];

  static const List<List<(int, _DayState)>> _weeks = [
    [(29, _m), (30, _m), (31, _m), (1, _n), (2, _n), (3, _n), (4, _n)],
    [(5, _n), (6, _n), (7, _n), (8, _n), (9, _n), (10, _n), (11, _n)],
    [(12, _n), (13, _n), (14, _n), (15, _n), (16, _n), (17, _n), (18, _n)],
    [(19, _n), (20, _n), (21, _n), (22, _n), (23, _n), (24, _n), (25, _n)],
    [(26, _n), (27, _s), (28, _r), (29, _r), (30, _s), (1, _m), (2, _m)],
    [(3, _m), (4, _m), (5, _m), (6, _m), (7, _m), (8, _m), (9, _m)],
  ];

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.white,
      radius: 16,
      padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMonthSelector(),
          const Gap(14),
          Row(
            children: _weekDays
                .map(
                  (day) => Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ),
            )
                .toList(),
          ),
          const Gap(6),
          ..._weeks.map(
                (week) => Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Row(children: week.map(_buildDay).toList()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 4, 6, 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.deepPurple, width: 1.2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'OCT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepPurple,
                  letterSpacing: 0.4,
                ),
              ),
              Gap(2),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 14,
                color: AppColors.deepPurple,
              ),
            ],
          ),
        ),
        const Gap(14),
        const Text(
          '2023',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textGrey,
          ),
        ),
        const Icon(
          Icons.keyboard_arrow_down_rounded,
          size: 14,
          color: AppColors.textGrey,
        ),
      ],
    );
  }

  Widget _buildDay((int, _DayState) data) {
    final (day, state) = data;

    final (Color background, Color foreground) = switch (state) {
      _DayState.selected => (AppColors.deepPurple, Colors.white),
      _DayState.range => (AppColors.lavenderLight, AppColors.deepPurple),
      _DayState.muted => (Colors.transparent, const Color(0xFFC7C7D1)),
      _DayState.normal => (Colors.transparent, AppColors.textDark),
    };

    return Expanded(
      child: Center(
        child: Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: background),
          child: Text(
            '$day',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ),
      ),
    );
  }
}