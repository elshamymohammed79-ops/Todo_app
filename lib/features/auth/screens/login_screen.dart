import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import 'register_screen.dart';
import '../../home/screens/home_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../data/services/todo_api.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_loading) return;
    final l = AppLocalizations.of(context);
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.pleaseEnterUsernameAndPassword)),
      );
      return;
    }
    setState(() => _loading = true);
    try {
      await TodoApi.instance.login(
        username: username,
        password: password,
      );
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        HomeScreen.routeName,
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                AppAssets.flag,
                width: double.infinity,
                height: height * 0.35,
                fit: BoxFit.cover,
              ),
              SizedBox(height: AppSpacing.s24),
              Text(l.login, style: AppTextStyles.titleLg)
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.3, end: 0),
              SizedBox(height: AppSpacing.s24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s24),
                child: Column(
                  children: [
                    AppTextField(
                      hint: l.username,
                      prefixAsset: AppAssets.iconProfile,
                      controller: _usernameController,
                    ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2, end: 0),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      hint: l.password,
                      prefixAsset: AppAssets.iconPassword,
                      suffixAsset: AppAssets.iconUnlock,
                      obscure: true,
                      controller: _passwordController,
                    ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2, end: 0),
                    SizedBox(height: AppSpacing.s24),
                    AppPrimaryButton(
                      label: _loading ? l.loading : l.login,
                      onPressed: _loading ? null : _login,
                    ).animate().fadeIn(delay: 600.ms).scale(),
                    SizedBox(height: AppSpacing.s16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l.dontHaveAccount),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RegisterScreen.routeName,
                            );
                          },
                          child: Text(
                            l.register,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 800.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
