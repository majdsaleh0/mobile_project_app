import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// One choice of tuning frequency on the reference screen.
// onTap is what happens when the user picks it.
class ReferenceOption extends StatelessWidget {
  final String title;
  final String description;
  final bool isSelected;
  final bool canEdit;
  final void Function() onTap;

  const ReferenceOption({
    super.key,
    required this.title,
    required this.description,
    required this.onTap,
    this.isSelected = false,
    this.canEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected ? AppColors.pinkSoft : AppColors.cardLight,
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: isSelected ? AppColors.pink : AppColors.border),
      ),
      child: ListTile(
        leading: Icon(
          isSelected ? Icons.check_circle : Icons.circle_outlined,
          color: isSelected ? AppColors.pink : AppColors.textMuted,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.pink : AppColors.textPrimary,
          ),
        ),
        subtitle: Text(description),
        trailing: canEdit ? Icon(Icons.edit, size: 18) : null,
        onTap: onTap,
      ),
    );
  }
}
