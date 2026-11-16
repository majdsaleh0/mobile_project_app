import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/profile_tile.dart';

// The user's profile: who they are, their settings, and their account.
// The name and email are examples until log in works.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Picture, name and email
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.pink, width: 2),
              ),
              child: Icon(Icons.person, size: 56, color: AppColors.pink),
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Majd Saleh',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            'majd@example.com',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 24),

          // Settings
          Text('My settings', style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 8),
          Card(
            color: AppColors.card,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                ProfileTile(
                  icon: Icons.tune,
                  title: 'Tuning frequency',
                  value: '440 Hz',
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.language,
                  title: 'Language',
                  value: 'English',
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Account
          Text('Account', style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 8),
          Card(
            color: AppColors.card,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                ProfileTile(icon: Icons.edit_outlined, title: 'Edit profile'),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(icon: Icons.lock_outline, title: 'Change password'),
              ],
            ),
          ),
          SizedBox(height: 28),

          PrimaryButton(label: 'Log out', icon: Icons.logout),
        ],
      ),
    );
  }
}
