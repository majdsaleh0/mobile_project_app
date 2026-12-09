import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// The second button of a screen, under the main one: dark with a pink
// border, so the main purple button still stands out.
// It keeps the rounded shape from elevatedButtonTheme in the app theme
// and only changes the colours.
class SecondaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final void Function() onPressed;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.card,
          foregroundColor: AppColors.pink,
          side: BorderSide(color: AppColors.pink),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
