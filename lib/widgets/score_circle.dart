import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The big circle on the quiz screen: the seconds left while listening,
// then the score. Same look as the tuning wheel's inner ring.
class ScoreCircle extends StatelessWidget {
  final String bigText;
  final String smallText;

  const ScoreCircle({
    super.key,
    required this.bigText,
    required this.smallText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.card,
        border: Border.all(color: AppColors.pink, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            bigText,
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            smallText,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
