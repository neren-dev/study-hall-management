import 'package:flutter/material.dart';

class SummaryCardData {
  const SummaryCardData({
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.iconFill = 0,
    this.borderColor,
    this.valueColor,
  });

  final String title;
  final String value;
  final String? subtitle;

  final IconData? icon;
  final double iconFill;

  final Color? borderColor;
  final Color? valueColor;
}
