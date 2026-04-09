import 'package:flutter/material.dart';

class Review {
  final String name;
  final String date;
  final int stars;
  final String text;
  final Color avatarColor;

  const Review({
    required this.name,
    required this.date,
    required this.stars,
    required this.text,
    required this.avatarColor,
  });
}