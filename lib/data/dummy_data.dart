import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/creator_model.dart';
import '../models/project_model.dart';

class DummyData {
  DummyData._();

  static const List<ProjectModel> projects = [
    ProjectModel(
      title: 'Technology behind the Blockchain',
      subtitle: 'Project #1',
      isSelected: true,
    ),
    ProjectModel(
      title: 'Technology behind the Blockchain',
      subtitle: 'Project #1',
    ),
    ProjectModel(
      title: 'Technology behind the Blockchain',
      subtitle: 'Project #1',
    ),
  ];

  static const List<CreatorModel> creators = [
    CreatorModel(
      username: '@maddison_c21',
      artworks: '9821',
      rating: 0.9,
      initial: 'M',
      color: Color(0xFF8E6CEF),
    ),
    CreatorModel(
      username: '@karl.will02',
      artworks: '7032',
      rating: 0.72,
      initial: 'K',
      color: Color(0xFF35D0BA),
    ),
    CreatorModel(
      username: '@maddison_c21',
      artworks: '9821',
      rating: 0.55,
      initial: 'M',
      color: Color(0xFFF2A93B),
    ),
    CreatorModel(
      username: '@maddison_c21',
      artworks: '9821',
      rating: 0.38,
      initial: 'M',
      color: Color(0xFFF06A8C),
    ),
  ];

  static const List<String> birthdayAvatars = ['🥳', '😄'];
  static const List<String> anniversaryAvatars = ['🧔', '👨', '👩'];

  static const List<FlSpot> pendingDoneSpots = [
    FlSpot(0, 27),
    FlSpot(0.55, 38),
    FlSpot(1.1, 28),
    FlSpot(1.7, 15),
    FlSpot(2.3, 21),
    FlSpot(2.9, 42),
    FlSpot(3.4, 46),
    FlSpot(3.9, 30),
    FlSpot(4.4, 26),
    FlSpot(5, 43),
  ];

  static const List<FlSpot> projectDoneSpots = [
    FlSpot(0, 21),
    FlSpot(0.55, 13),
    FlSpot(1.15, 19),
    FlSpot(1.75, 11),
    FlSpot(2.35, 25),
    FlSpot(2.95, 41),
    FlSpot(3.45, 43),
    FlSpot(3.95, 22),
    FlSpot(4.45, 17),
    FlSpot(5, 33),
  ];
}