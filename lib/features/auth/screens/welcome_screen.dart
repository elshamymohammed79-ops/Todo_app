import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_button.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  static const String routeName = '/welcome';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Padding(
        padding: EdgeInsets.all(AppSpacing.s20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.welcome, height: 250)
                .animate()
                .fadeIn(duration: 800.ms)
                .scale(delay: 200.ms),
            SizedBox(height: AppSpacing.s30),
            Text(l.welcomeTitle, style: AppTextStyles.titleMd)
                .animate()
                .fadeIn(delay: 400.ms)
                .slideY(begin: 0.2, end: 0),
            SizedBox(height: AppSpacing.s10),
            Text(
              l.welcomeSubtitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMuted,
            ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
            SizedBox(height: AppSpacing.s40),
            AppPrimaryButton(
              label: l.letsStart,
              onPressed: () {
                Navigator.pushNamed(context, LoginScreen.routeName);
              },
            ).animate().fadeIn(delay: 800.ms).scale(begin: const Offset(0.8, 0.8)),
          ],
        ),
      ),
    );
  }
}
