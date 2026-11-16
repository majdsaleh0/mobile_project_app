import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// A rounded choice, pink when selected: the octave buttons on the tuner
// screen and the language buttons on the welcome screen.
class ChoicePill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final double height;

  const ChoicePill({
    super.key,
    required this.label,
    this.isSelected = false,
    this.height = 44,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.pinkSoft : AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.pink : AppColors.border,
          width: 1,
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12,
          height: 1.3,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? AppColors.pink : AppColors.textSecondary,
        ),
      ),
    );
  }
}
