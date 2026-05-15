import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/page_app_bar.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});
  static const String routeName = '/change-password';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.s20),
            child: Column(
              children: [
                PageAppBar(title: l.changePassword),
                SizedBox(height: AppSpacing.s16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadii.r16),
                  child: Image.asset(
                    AppAssets.flag,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: AppSpacing.s16),
                AppTextField(hint: l.oldPassword, obscure: true),
                SizedBox(height: AppSpacing.s12),
                AppTextField(hint: l.newPassword, obscure: true),
                SizedBox(height: AppSpacing.s12),
                AppTextField(hint: l.confirmPassword, obscure: true),
                SizedBox(height: AppSpacing.s24),
                AppPrimaryButton(
                  label: l.save,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l.passwordSaved)),
                    );
                    Navigator.maybePop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
