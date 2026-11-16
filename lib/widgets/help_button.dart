import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The labelled help button: "Tap here to learn how to use it".
// In a later milestone, tapping it will open the help.
class HelpButton extends StatelessWidget {
  final String label;

  const HelpButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.pinkSoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.pink, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 16, color: AppColors.pink),
          SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.pink,
            ),
          ),
        ],
      ),
    );
  }
}
