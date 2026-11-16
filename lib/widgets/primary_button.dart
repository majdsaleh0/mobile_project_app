import 'package:flutter/material.dart';

// The big full-width button at the bottom of a screen.
// Its colours come from elevatedButtonTheme in the app theme.
class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;

  const PrimaryButton({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {},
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
