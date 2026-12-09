import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// A labelled box to type in: email, password, name.
//
// It is a TextFormField (from the course), so a Form can check it:
//   controller  reads what the user typed (like the course's myController)
//   validator   returns the error to show under the box, or null if fine
//
// For a password the letters are hidden, and the eye button shows or hides
// them, so the widget is a StatefulWidget: it remembers "hidden".
class AppTextField extends StatefulWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  // Whether the password's letters are hidden.
  bool hidden = true;

  @override
  Widget build(BuildContext context) {
    // A rounded border, in the colour given.
    OutlineInputBorder roundedBorder(Color color, double width) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: widget.isPassword && hidden,
          style: TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(color: AppColors.textMuted),
            prefixIcon: Icon(widget.icon, color: AppColors.textSecondary),
            suffixIcon:
                widget.isPassword
                    ? IconButton(
                      icon: Icon(
                        hidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textMuted,
                      ),
                      onPressed: () {
                        setState(() {
                          hidden = !hidden;
                        });
                      },
                    )
                    : null,
            filled: true,
            fillColor: AppColors.card,
            enabledBorder: roundedBorder(AppColors.border, 1),
            focusedBorder: roundedBorder(AppColors.purple, 1.5),
            // Red when the validator finds a mistake (course: errorBorder).
            errorBorder: roundedBorder(Colors.redAccent, 1),
            focusedErrorBorder: roundedBorder(Colors.redAccent, 1.5),
          ),
        ),
      ],
    );
  }
}
