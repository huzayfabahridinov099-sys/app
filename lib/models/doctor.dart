import 'package:app/models/review.dart';
import 'package:flutter/material.dart';

class Doctor {
  final String id;
  final String name;
  final String specialization;
  final double rating;
  final int fee;
  final String time;
  final Color avatarColor;
  final String initial;
  final String imagePath; // e.g. 'assets/images/hamza.jpg'
  final String about;
  final int experience;
  final int patients;
  final List<Review> reviews;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.fee,
    required this.time,
    required this.avatarColor,
    required this.initial,
    required this.imagePath,
    required this.about,
    required this.experience,
    required this.patients,
    required this.reviews,
  });
}
