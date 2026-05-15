import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import 'login_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../data/services/todo_api.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const String routeName = '/register';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_loading) return;
    final l = AppLocalizations.of(context);
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final confirm = _confirmController.text.trim();
    if (username.isEmpty || password.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.pleaseFillAllFields)),
      );
      return;
    }
    if (password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.passwordsDoNotMatch)),
      );
      return;
    }
    setState(() => _loading = true);
    try {
      await TodoApi.instance.register(
        username: username,
        password: password,
      );
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        LoginScreen.routeName,
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(
                  AppAssets.flag,
                  height: height * 0.3,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: AppSpacing.s12),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.s16,
                    vertical: AppSpacing.s6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadii.r12),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Text(l.pickImage, style: AppTextStyles.bodyMuted),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.s24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.s24),
              child: Column(
                  children: [
                    AppTextField(
                      hint: l.username,
                      prefixAsset: AppAssets.iconProfile,
                      controller: _usernameController,
                    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.2, end: 0),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      hint: l.password,
                      prefixAsset: AppAssets.iconPassword,
                      suffixAsset: AppAssets.iconUnlock,
                      obscure: true,
                      controller: _passwordController,
                    ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.2, end: 0),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      hint: l.confirmPassword,
                      prefixAsset: AppAssets.iconPassword,
                      suffixAsset: AppAssets.iconUnlock,
                      obscure: true,
                      controller: _confirmController,
                    ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.2, end: 0),
                    SizedBox(height: AppSpacing.s24),
                    AppPrimaryButton(
                      label: _loading ? l.loading : l.register,
                      onPressed: _loading ? null : _register,
                    ).animate().fadeIn(delay: 700.ms).scale(),
                    SizedBox(height: AppSpacing.s16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l.alreadyHaveAccount),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              LoginScreen.routeName,
                            );
                          },
                          child: Text(
                            l.login,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 900.ms),
                  ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
