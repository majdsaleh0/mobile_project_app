import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// One thing the app does, with an icon: used on the welcome screen.
class FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const FeatureRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.pinkSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: AppColors.pink),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}
