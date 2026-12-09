import 'package:flutter/material.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';

// The labelled help button: "Tap here to learn how to use it".
// Tapping it opens a small window (a dialog) with the screen's title and
// how to use it: one point per line of message.
class HelpButton extends StatelessWidget {
  final String label;
  final String title;
  final String message;

  const HelpButton({
    super.key,
    required this.label,
    required this.title,
    required this.message,
  });

  void showHelp(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          title: Text(title),
          // A "•" at the start of every line, so each point stands apart.
          content: Text(
            '•  ${message.replaceAll('\n', '\n•  ')}',
            style: TextStyle(height: 1.6),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // closes the dialog
              },
              child: Text(tr(context, 'gotIt')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // GestureDetector makes the button react to a tap.
    return GestureDetector(
      onTap: () {
        showHelp(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.pinkSoft,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.pink, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 16, color: AppColors.pink),
            SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.pink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
