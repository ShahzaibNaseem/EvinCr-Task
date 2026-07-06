import 'package:flutter/material.dart';

class WorkoutModel {
  final String title;
  final String type;
  final String duration;
  final Color themeColor;
  final Color backgroundColor;
  final IconData icon;

  const WorkoutModel({
    required this.title,
    required this.type,
    required this.duration,
    required this.themeColor,
    required this.backgroundColor,
    required this.icon,
  });
}
