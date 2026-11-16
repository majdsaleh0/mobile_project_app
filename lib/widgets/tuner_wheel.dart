import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The tuning wheel: two rings, with the note heard and its frequency in
// the middle. The arrow at the top is the needle's place.
class TunerWheel extends StatelessWidget {
  final String noteName;
  final String frequencyText;

  const TunerWheel({
    super.key,
    required this.noteName,
    required this.frequencyText,
  });

  @override
  Widget build(BuildContext context) {
    // Outer ring
    return Container(
      width: 240,
      height: 240,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 2),
      ),
      // Inner ring
      child: Container(
        width: 170,
        height: 170,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.card,
          border: Border.all(color: AppColors.pink, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.arrow_drop_up, size: 40, color: AppColors.pink),
            Text(
              noteName,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              frequencyText,
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
