import 'package:flutter/material.dart';

// The big full-width button at the bottom of a screen.
// Its colours come from elevatedButtonTheme in the app theme.
// onPressed is what the button does, given by the screen that uses it.
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final void Function() onPressed;

  const PrimaryButton({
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
