import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// A small rounded label, like "Reference: 440 Hz".
class InfoBadge extends StatelessWidget {
  final String text;

  const InfoBadge({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Text(text, style: TextStyle(fontSize: 12, color: AppColors.pink)),
    );
  }
}
