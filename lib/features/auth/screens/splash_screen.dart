import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/services/token_store.dart';
import '../../home/screens/home_screen.dart';
import 'welcome_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = '/';

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () async {
      if (!mounted) return;
      final token = await TokenStore.getAccessToken();
      if (!mounted) return;
      Navigator.pushReplacementNamed(
        context,
        token == null ? WelcomeScreen.routeName : HomeScreen.routeName,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Center(
        child: Image.asset(
          AppAssets.logo,
          height: height * 0.45,
          fit: BoxFit.contain,
        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
         .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1), duration: 2000.ms, curve: Curves.easeInOut),
      ),
    );
  }
}
