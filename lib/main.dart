import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_scale.dart';
import 'core/theme/app_theme.dart';
import 'data/stores/language_store.dart';
import 'features/tasks/screens/add_task_screen.dart';
import 'features/tasks/screens/tasks_filter_screen.dart';
import 'features/tasks/screens/tasks_screen.dart';
import 'features/profile/screens/change_password_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/profile/screens/profile_screen.dart';
import 'features/profile/screens/settings_screen.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/profile/screens/update_profile_screen.dart';
import 'features/auth/screens/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LanguageStore.instance.loadSavedLocale();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageStore.instance.locale,
      builder: (context, locale, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Todo App',
          theme: AppTheme.lightTheme,
          locale: locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            AppScale.init(context);
            return Theme(
              data: AppTheme.lightTheme,
              child: child ?? SizedBox.shrink(),
            );
          },
          initialRoute: SplashScreen.routeName,
          routes: {
            SplashScreen.routeName: (_) => const SplashScreen(),
            WelcomeScreen.routeName: (_) => const WelcomeScreen(),
            LoginScreen.routeName: (_) => const LoginScreen(),
            RegisterScreen.routeName: (_) => const RegisterScreen(),
            HomeScreen.routeName: (_) => const HomeScreen(),
            ProfileScreen.routeName: (_) => const ProfileScreen(),
            AddTaskScreen.routeName: (_) => const AddTaskScreen(),
            TasksScreen.routeName: (_) => const TasksScreen(),
            TasksFilterScreen.routeName: (_) => const TasksFilterScreen(),
            UpdateProfileScreen.routeName: (_) => const UpdateProfileScreen(),
            ChangePasswordScreen.routeName: (_) => const ChangePasswordScreen(),
            SettingsScreen.routeName: (_) => const SettingsScreen(),
          },
        );
      },
    );
  }
}
