import 'package:flutter/material.dart';

class CreatorModel {
  final String username;
  final String artworks;
  final double rating;
  final String initial;
  final Color color;

  const CreatorModel({
    required this.username,
    required this.artworks,
    required this.rating,
    required this.initial,
    required this.color,
  });
}