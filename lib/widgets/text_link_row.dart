import 'package:flutter/material.dart';

// A question with a link after it, under the log in and sign up forms:
// "Don't have an account? Sign up". onPressed is what the link does.
class TextLinkRow extends StatelessWidget {
  final String text;
  final String linkText;
  final void Function() onPressed;

  const TextLinkRow({
    super.key,
    required this.text,
    required this.linkText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
        TextButton(
          onPressed: onPressed,
          child: Text(linkText, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
