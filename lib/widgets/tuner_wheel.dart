import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The tuning wheel: two rings, with the note heard, its octave and its
// frequency in the middle. The arrow at the top is the needle's place.
//
// The note and its octave are on two lines, so even the longest name
// ("Sol nos bmol" / "Jawab Jawab al-Jawab") fits inside the circle.
class TunerWheel extends StatelessWidget {
  final String noteName;
  final String octaveName;
  final String frequencyText;

  const TunerWheel({
    super.key,
    required this.noteName,
    required this.octaveName,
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
        // Keeps the text away from the round edge.
        padding: EdgeInsets.symmetric(horizontal: 10),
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
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              octaveName,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
            Text(
              frequencyText,
              // Numbers and "Hz" always read left to right, also in Arabic.
              textDirection: TextDirection.ltr,
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
