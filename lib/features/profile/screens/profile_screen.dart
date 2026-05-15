import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/user_app_bar.dart';
import 'update_profile_screen.dart';
import 'change_password_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const UserAppBar(),
              SizedBox(height: AppSpacing.s16),
              OptionTile(
                label: l.profile,
                fallbackIcon: Icons.person,
                onTap: () {
                  Navigator.pushNamed(context, UpdateProfileScreen.routeName);
                },
              ).animate().fadeIn(delay: 100.ms).slideX(begin: 0.1, end: 0),
              SizedBox(height: AppSpacing.s12),
              OptionTile(
                label: l.changePassword,
                fallbackIcon: Icons.lock,
                onTap: () {
                  Navigator.pushNamed(context, ChangePasswordScreen.routeName);
                },
              ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1, end: 0),
              SizedBox(height: AppSpacing.s12),
              OptionTile(
                label: l.settings,
                fallbackIcon: Icons.settings,
                onTap: () {
                  Navigator.pushNamed(context, SettingsScreen.routeName);
                },
              ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1, end: 0),
              SizedBox(height: AppSpacing.s12),
            ],
          ),
        ),
      ),
    );
  }
}
