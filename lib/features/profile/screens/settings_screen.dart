import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_scale.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/page_app_bar.dart';
import '../../../data/services/token_store.dart';
import '../../../data/stores/language_store.dart';
import '../../../data/stores/task_store.dart';
import '../../../data/stores/user_store.dart';
import '../../auth/screens/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  static const String routeName = '/settings';

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isArabic = LanguageStore.instance.isArabic;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageAppBar(title: l.settings),
              SizedBox(height: AppSpacing.s20),
              Row(
                children: [
                  Text(l.language, style: AppTextStyles.body),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      LanguageStore.instance.setLocale('ar');
                    },
                    child: _langChip("AR", selected: isArabic),
                  ),
                  SizedBox(width: AppSpacing.s8),
                  GestureDetector(
                    onTap: () {
                      LanguageStore.instance.setLocale('en');
                    },
                    child: _langChip("EN", selected: !isArabic),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.s28),
              Text(l.account, style: AppTextStyles.body),
              SizedBox(height: AppSpacing.s12),
              SizedBox(
                width: double.infinity,
                height: AppScale.r(50),
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.r14),
                    ),
                  ),
                  onPressed: () async {
                    await TokenStore.clear();
                    TaskStore.instance.clear();
                    UserStore.instance.clear();
                    if (!context.mounted) return;
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      LoginScreen.routeName,
                      (route) => false,
                    );
                  },
                  child: Text(
                    l.logOut,
                    style: TextStyle(
                      fontSize: AppScale.sp(16),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _langChip(String label, {required bool selected}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.r10),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppScale.sp(12),
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }
}
