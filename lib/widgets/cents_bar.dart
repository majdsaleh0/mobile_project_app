import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// How far the string is from the note, in cents (-45 to 45).
// The dot's place comes from two Expanded parts of the bar: the sharper
// the string, the bigger the left part, so the dot moves right.
class CentsBar extends StatelessWidget {
  final int cents;
  final String label;

  const CentsBar({super.key, required this.cents, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 50 + cents,
                child: Container(height: 4, color: AppColors.card),
              ),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.inTune,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                flex: 50 - cents,
                child: Container(height: 4, color: AppColors.card),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Flat ♭',
                style: TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inTune,
                ),
              ),
              Text(
                'Sharp ♯',
                style: TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
