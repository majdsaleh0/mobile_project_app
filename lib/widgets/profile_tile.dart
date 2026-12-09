import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

// One row on the profile screen. With a value ("440 Hz") it shows the
// value at the end; without one, an arrow, because it opens something.
// onTap is what happens when the row is pressed.
class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final void Function() onTap;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.value = '',
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.pink),
      title: Text(title, style: Theme.of(context).textTheme.bodyLarge),
      trailing:
          value.isEmpty
              ? Icon(Icons.chevron_right)
              : Text(value, style: Theme.of(context).textTheme.bodyMedium),
      onTap: onTap,
    );
  }
}
