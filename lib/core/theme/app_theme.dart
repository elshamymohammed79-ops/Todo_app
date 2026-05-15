import 'package:flutter/material.dart';
import 'app_scale.dart';

class AppColors {
  static const Color primary = Color(0xff1B8E5F);
  static const Color background = Color(0xffF2F2F2);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xff1F1F1F);
  static const Color textSecondary = Color(0xff7A7A7A);
  static const Color textMuted = Color(0xff9A9A9A);
  static const Color border = Color(0xffE6E6E6);
  static const Color chipGreen = Color(0xffE3F5EA);
  static const Color chipRed = Color(0xffFFE8E8);
  static const Color chipYellow = Color(0xffFFF4D9);
  static const Color chipBlue = Color(0xffE7F0FF);
  static const Color cardGreen = Color(0xffDFF4E8);
  static const Color danger = Color(0xffE74C3C);
}

class AppSpacing {
  static double get s4 => AppScale.r(4);
  static double get s6 => AppScale.r(6);
  static double get s8 => AppScale.r(8);
  static double get s10 => AppScale.r(10);
  static double get s12 => AppScale.r(12);
  static double get s14 => AppScale.r(14);
  static double get s16 => AppScale.r(16);
  static double get s18 => AppScale.r(18);
  static double get s20 => AppScale.r(20);
  static double get s22 => AppScale.r(22);
  static double get s24 => AppScale.r(24);
  static double get s28 => AppScale.r(28);
  static double get s30 => AppScale.r(30);
  static double get s32 => AppScale.r(32);
  static double get s36 => AppScale.r(36);
  static double get s40 => AppScale.r(40);
  static double get s48 => AppScale.r(48);
}

class AppRadii {
  static double get r10 => AppScale.r(10);
  static double get r12 => AppScale.r(12);
  static double get r14 => AppScale.r(14);
  static double get r16 => AppScale.r(16);
  static double get r18 => AppScale.r(18);
  static double get r20 => AppScale.r(20);
  static double get r24 => AppScale.r(24);
  static double get r28 => AppScale.r(28);
}

class AppShadows {
  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];
}

class AppTextStyles {
  static TextStyle get titleLg => TextStyle(
        fontSize: AppScale.sp(24),
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );
  static TextStyle get titleMd => TextStyle(
        fontSize: AppScale.sp(20),
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );
  static TextStyle get titleSm => TextStyle(
        fontSize: AppScale.sp(18),
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );
  static TextStyle get body => TextStyle(
        fontSize: AppScale.sp(14),
        color: AppColors.textPrimary,
      );
  static TextStyle get bodyMuted => TextStyle(
        fontSize: AppScale.sp(13),
        color: AppColors.textSecondary,
      );
  static TextStyle get label => TextStyle(
        fontSize: AppScale.sp(12),
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      );
}

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: false,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    textTheme: TextTheme(
      titleLarge: AppTextStyles.titleLg,
      titleMedium: AppTextStyles.titleMd,
      titleSmall: AppTextStyles.titleSm,
      bodyMedium: AppTextStyles.body,
      bodySmall: AppTextStyles.bodyMuted,
      labelSmall: AppTextStyles.label,
    ),
  );
}
