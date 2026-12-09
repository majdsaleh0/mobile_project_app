import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/profile_tile.dart';
import 'login_screen.dart';
import 'reference_screen.dart';

// The user's profile: who they are, their settings, and their account.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> openReference() async {
    int? chosen = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => ReferenceScreen(currentHz: referenceHz),
      ),
    );
    if (chosen != null && mounted) {
      setState(() {
        referenceHz = chosen;
      });
    }
  }

  // English <-> Arabic. The whole app switches (see main.dart).
  void switchLanguage() {
    appLanguage.value = appLanguage.value == 'en' ? 'ar' : 'en';
  }

  // Opens a screen, then redraws this one: the name, email or password
  // may have changed there.
  Future<void> openAndRefresh(String routeName) async {
    await Navigator.pushNamed(context, routeName);
    if (mounted) {
      setState(() {});
    }
  }

  void logOut() {
    currentUser = null;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'profile'))),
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
            currentUser?.name ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            currentUser?.email ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 24),

          // Settings
          Text(
            tr(context, 'mySettings'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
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
                  title: tr(context, 'tuningFrequency'),
                  value: '$referenceHz Hz',
                  onTap: openReference,
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.language,
                  title: tr(context, 'language'),
                  value: tr(context, 'languageName'),
                  onTap: switchLanguage,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Account
          Text(
            tr(context, 'account'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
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
                  icon: Icons.edit_outlined,
                  title: tr(context, 'editProfile'),
                  onTap: () {
                    openAndRefresh('/editProfile');
                  },
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.lock_outline,
                  title: tr(context, 'changePassword'),
                  onTap: () {
                    openAndRefresh('/changePassword');
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 28),

          PrimaryButton(
            label: tr(context, 'logOut'),
            icon: Icons.logout,
            onPressed: logOut,
          ),
        ],
      ),
    );
  }
}
