import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The app's logo: a music note in a pink circle.
class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 110});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.card,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pink, width: 2),
        ),
        child: Icon(Icons.music_note, size: size / 2, color: AppColors.pink),
      ),
    );
  }
}
