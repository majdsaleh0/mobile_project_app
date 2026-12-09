import 'package:flutter/material.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';

// How far the string is from the note, in cents (-45 to 45).
// The dot's place comes from two Expanded parts of the bar: the sharper
// the string, the bigger the left part, so the dot moves right.
// color: green when in tune, orange when not, grey before any note.
class CentsBar extends StatelessWidget {
  final int cents;
  final String label;
  final Color color;

  const CentsBar({
    super.key,
    required this.cents,
    required this.label,
    this.color = AppColors.inTune,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        children: [
          Row(
            // Always flat on the left and sharp on the right, also in
            // Arabic (which otherwise lays rows out right to left).
            textDirection: TextDirection.ltr,
            children: [
              Expanded(
                flex: 50 + cents,
                child: Container(height: 4, color: AppColors.card),
              ),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              Expanded(
                flex: 50 - cents,
                child: Container(height: 4, color: AppColors.card),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            textDirection: TextDirection.ltr,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tr(context, 'flatSign'),
                style: TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              Text(
                tr(context, 'sharpSign'),
                style: TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
