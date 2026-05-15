import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PageAppBar extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final bool showBack;
  final VoidCallback? onBack;

  const PageAppBar({
    super.key,
    required this.title,
    this.trailing,
    this.showBack = true,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack)
          InkWell(
            onTap: onBack ?? () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(AppRadii.r12),
            child: Container(
              width: AppSpacing.s32,
              height: AppSpacing.s32,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.r10),
                boxShadow: AppShadows.soft,
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16),
            ),
          )
        else
          SizedBox(width: AppSpacing.s32),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.titleSm,
          ),
        ),
        trailing ?? SizedBox(width: AppSpacing.s32),
      ],
    );
  }
}
